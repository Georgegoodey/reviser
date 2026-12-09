import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { Async, Badge, Button, Card, CheckboxTree, DataTable, Field, Note, Page, Row, Select, Stack, Tabs, type CheckGroup, type Column, type Option } from "@/components";
import { plural, type Difficulty, type QuizSummary, type Topic, type TopicRef } from "@/lib";
import { useQuizHistory, useStartQuiz, useTopics } from "./hooks";
import "./quiz.css";

type Tab = "take" | "history";
const COUNTS: Option<string>[] = ["5", "10", "20", "30"].map((n) => ({ value: n, label: `${n} questions` }));
const DIFFICULTIES: Option<Difficulty | "any">[] = [
  { value: "any", label: "Any difficulty" },
  { value: "easy", label: "Easy" },
  { value: "medium", label: "Medium" },
  { value: "hard", label: "Hard" },
];

export function QuizPage() {
  const [tab, setTab] = useState<Tab>("take");
  const history = useQuizHistory();
  return (
    <Page title="Quiz" subtitle="Multiple choice questions on Python, Docker, .NET, agents, MCP and AI practice, each with a source you can check.">
      <Tabs
        label="Quiz sections"
        value={tab}
        onChange={setTab}
        items={[{ value: "take", label: "Take a quiz" }, { value: "history", label: "History", count: history.data?.length }]}
      />
      {tab === "take" ? <StartQuiz /> : <History />}
    </Page>
  );
}

/** Topics under their category headings, in the order the API lists them. The heading already says "Python", so a title's own "Python: " prefix is dropped. */
function groupTopics(topics: Topic[]): CheckGroup<string>[] {
  const groups = new Map<string, CheckGroup<string>>();
  for (const t of topics) {
    const group = groups.get(t.category) ?? { label: t.category, options: [] };
    const prefix = `${t.category}: `;
    const title = t.title.startsWith(prefix) ? t.title.slice(prefix.length) : t.title;
    group.options.push({ value: t.slug, label: title.charAt(0).toUpperCase() + title.slice(1), detail: String(t.total) });
    groups.set(t.category, group);
  }
  return [...groups.values()];
}

function StartQuiz() {
  const navigate = useNavigate();
  const topics = useTopics();
  const start = useStartQuiz();
  const [selected, setSelected] = useState<string[]>([]);      // none selected means every topic
  const [difficulty, setDifficulty] = useState<Difficulty | "any">("any");
  const [count, setCount] = useState("10");

  const all = topics.data ?? [];
  const groups = groupTopics(all);
  const available = selected.length ? all.filter((t) => selected.includes(t.slug)) : all;
  const summary = selected.length
    ? `${plural(selected.length, "topic")} selected, ${plural(available.reduce((n, t) => n + t.total, 0), "question")}`
    : `No topics selected: questions come from all ${all.length} topics (${available.reduce((n, t) => n + t.total, 0)} questions)`;

  return (
    <Async loading={topics.isLoading} error={topics.error}>
      <Card padding="lg">
        <Stack gap={4}>
          <Stack gap={2}>
            <CheckboxTree label="Topics" showLabel value={selected} groups={groups} onChange={setSelected} />
            <p className="field-note" aria-live="polite">{summary}</p>
          </Stack>
          <Row wrap>
            <Field label="Difficulty">{(p) => <Select {...p} value={difficulty} options={DIFFICULTIES} onChange={setDifficulty} />}</Field>
            <Field label="Length">{(p) => <Select {...p} value={count} options={COUNTS} onChange={setCount} />}</Field>
          </Row>
          <Row>
            <Button
              variant="primary"
              size="lg"
              loading={start.isPending}
              onClick={() =>
                start.mutate(
                  { topics: selected, difficulty: difficulty === "any" ? undefined : difficulty, count: Number(count) },
                  { onSuccess: (quiz) => navigate(`/quiz/${quiz.id}`) },
                )
              }
            >
              Start quiz
            </Button>
          </Row>
          {start.error && <Note tone="danger">{start.error.message}</Note>}
        </Stack>
      </Card>
    </Async>
  );
}

/** The topics of one quiz: all of them when there are many, the first two and a count when there are more than that. */
function TopicsCell({ topics }: { topics: TopicRef[] }) {
  if (topics.length === 0) return <>All topics</>;
  const titles = topics.map((t) => t.title);
  if (titles.length <= 2) return <>{titles.join(", ")}</>;
  return <span title={titles.join("\n")}>{titles.slice(0, 2).join(", ")} +{titles.length - 2} more</span>;
}

function History() {
  const navigate = useNavigate();
  const history = useQuizHistory();
  const columns: Column<QuizSummary>[] = [
    { key: "when", header: "Started", width: "180px", render: (q) => new Date(q.started_at).toLocaleString() },
    { key: "topics", header: "Topics", render: (q) => <TopicsCell topics={q.topics} /> },
    { key: "difficulty", header: "Difficulty", width: "110px", render: (q) => q.difficulty ?? "any" },
    {
      key: "score",
      header: "Score",
      width: "140px",
      render: (q) =>
        q.finished_at ? <Badge tone={q.correct / q.total >= 0.7 ? "ok" : "warn"}>{q.correct} / {q.total}</Badge> : <Badge tone="info">{plural(q.total - q.answered, "question")} left</Badge>,
    },
  ];
  return (
    <Async loading={history.isLoading} error={history.error}>
      <DataTable
        columns={columns}
        rows={history.data ?? []}
        rowKey={(q) => q.id}
        onRowClick={(q) => navigate(`/quiz/${q.id}`)}
        emptyTitle="No quizzes yet"
        emptyDescription="Take one and it will appear here."
      />
    </Async>
  );
}
