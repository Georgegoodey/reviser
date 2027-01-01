import { useNavigate } from "react-router-dom";
import { Badge, DataTable, type Column } from "@/components";
import { plural, type QuizSummary } from "@/lib";

/** The topics of one test: up to two by name, then a count of the rest. A test of one section of the notes names the section too. */
function TopicsCell({ topics, section }: QuizSummary) {
  if (section) return <>{topics[0]?.title}: {section.title}</>;
  if (topics.length === 0) return <>All topics</>;
  const titles = topics.map((t) => t.title);
  if (titles.length <= 2) return <>{titles.join(", ")}</>;
  return <span title={titles.join("\n")}>{titles.slice(0, 2).join(", ")} +{titles.length - 2} more</span>;
}

const columns: Column<QuizSummary>[] = [
  { key: "when", header: "Started", width: "180px", render: (q) => new Date(q.started_at).toLocaleString() },
  { key: "topics", header: "Topics", render: (q) => <TopicsCell {...q} /> },
  { key: "difficulty", header: "Difficulty", width: "110px", render: (q) => q.difficulty ?? "any" },
  {
    key: "score",
    header: "Score",
    width: "140px",
    render: (q) =>
      q.finished_at ? <Badge score={(100 * q.correct) / q.total}>{q.correct} / {q.total}</Badge> : <Badge tone="info">{plural(q.total - q.answered, "question")} left</Badge>,
  },
];

/** Past tests, newest first. A row opens the test, to review it or carry on. */
export function TestTable({ tests }: { tests: QuizSummary[] }) {
  const navigate = useNavigate();
  return (
    <DataTable
      columns={columns}
      rows={tests}
      rowKey={(q) => q.id}
      onRowClick={(q) => navigate(q.section ? `/learn/${q.section.topic}/test/${q.id}` : `/test/${q.id}`)}
      emptyTitle="No tests yet"
    />
  );
}
