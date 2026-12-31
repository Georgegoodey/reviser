import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { Async, Button, Card, CheckboxTree, Field, Note, Row, Select, Stack, type CheckGroup, type Option } from "@/components";
import { plural, topicLabel, type Difficulty, type Topic } from "@/lib";
import { useStartQuiz, useTopics } from "./hooks";

const COUNTS: Option<string>[] = ["5", "10", "20", "30"].map((n) => ({ value: n, label: `${n} questions` }));
const DIFFICULTIES: Option<Difficulty | "any">[] = [
  { value: "any", label: "Any difficulty" },
  { value: "easy", label: "Easy" },
  { value: "medium", label: "Medium" },
  { value: "hard", label: "Hard" },
];

/** Topics under their headings, nested as deep as each topic's path, in the order the API lists them. */
function topicTree(topics: Topic[]): CheckGroup<string>[] {
  const root: CheckGroup<string> = { label: "", children: [] };
  for (const topic of topics) {
    let parent = root;
    for (const heading of topic.path) {
      let group = parent.children.find((n): n is CheckGroup<string> => "children" in n && n.label === heading);
      if (!group) parent.children.push((group = { label: heading, children: [] }));
      parent = group;
    }
    parent.children.push({ value: topic.slug, label: topicLabel(topic), detail: String(topic.total) });
  }
  return root.children as CheckGroup<string>[];      // every topic has at least one heading, so only groups sit at the top
}

/** Pick topics, difficulty and length, and start. */
export function StartTest() {
  const navigate = useNavigate();
  const topics = useTopics();
  const start = useStartQuiz();
  const [selected, setSelected] = useState<string[]>([]);      // none selected means every topic
  const [difficulty, setDifficulty] = useState<Difficulty | "any">("any");
  const [count, setCount] = useState("10");

  const all = topics.data ?? [];
  const available = selected.length ? all.filter((t) => selected.includes(t.slug)) : all;
  const questions = plural(available.reduce((n, t) => n + (difficulty === "any" ? t.total : t[difficulty]), 0), "question");
  const summary = `${plural(available.length, "topic")}, ${questions}`;

  return (
    <Async loading={topics.isLoading} error={topics.error}>
      <Card padding="lg">
        <Stack gap={4}>
          <h2>Start a test</h2>
          <Row wrap align="flex-end">
            <Field label="Difficulty">{(p) => <Select {...p} value={difficulty} options={DIFFICULTIES} onChange={setDifficulty} />}</Field>
            <Field label="Length">{(p) => <Select {...p} value={count} options={COUNTS} onChange={setCount} />}</Field>
            <Button
              variant="primary"
              size="lg"
              loading={start.isPending}
              onClick={() =>
                start.mutate(
                  { topics: selected, difficulty: difficulty === "any" ? undefined : difficulty, count: Number(count) },
                  { onSuccess: (quiz) => navigate(`/test/${quiz.id}`) },
                )
              }
            >
              Start test
            </Button>
          </Row>
          <p className="field-note" aria-live="polite">{summary}</p>
          {start.error && <Note tone="danger">{start.error.message}</Note>}
          <CheckboxTree label="Topics" showLabel collapsible value={selected} nodes={topicTree(all)} onChange={setSelected} />
        </Stack>
      </Card>
    </Async>
  );
}
