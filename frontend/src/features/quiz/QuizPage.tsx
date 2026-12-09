import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { Async, Badge, Button, Card, DataTable, Field, Note, Page, Row, Select, Stack, Tabs, type Column, type Option } from "@/components";
import { plural, type Difficulty, type QuizSummary } from "@/lib";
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

function StartQuiz() {
  const navigate = useNavigate();
  const topics = useTopics();
  const start = useStartQuiz();
  const [topic, setTopic] = useState("all");
  const [difficulty, setDifficulty] = useState<Difficulty | "any">("any");
  const [count, setCount] = useState("10");

  const options: Option<string>[] = [
    { value: "all", label: `All topics (${topics.data?.reduce((n, t) => n + t.total, 0) ?? 0} questions)` },
    ...(topics.data ?? []).map((t) => ({ value: t.slug, label: `${t.title} (${t.total})` })),
  ];
  const chosen = topics.data?.find((t) => t.slug === topic);

  return (
    <Async loading={topics.isLoading} error={topics.error}>
      <Card padding="lg">
        <Stack gap={4}>
          <Field label="Topic" hint={chosen?.description}>{(p) => <Select {...p} value={topic} options={options} onChange={setTopic} />}</Field>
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
                  { topic: topic === "all" ? undefined : topic, difficulty: difficulty === "any" ? undefined : difficulty, count: Number(count) },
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

function History() {
  const navigate = useNavigate();
  const history = useQuizHistory();
  const columns: Column<QuizSummary>[] = [
    { key: "when", header: "Started", width: "180px", render: (q) => new Date(q.started_at).toLocaleString() },
    { key: "topic", header: "Topic", render: (q) => q.topic_title ?? "All topics" },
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
