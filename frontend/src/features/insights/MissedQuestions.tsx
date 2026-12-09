import { Badge, DataTable, Empty, type Column, type Tone } from "@/components";
import type { Difficulty, QuestionFailure } from "@/lib";

const TONE: Record<Difficulty, Tone> = { easy: "ok", medium: "warn", hard: "danger" };

function host(url: string): string {
  try {
    return new URL(url).hostname;
  } catch {
    return url;
  }
}

const columns: Column<QuestionFailure>[] = [
  { key: "front", header: "Question", render: (q) => <span className="missed-front" title={q.front}>{q.front}</span> },
  { key: "topic", header: "Topic", width: "200px", render: (q) => q.topic_title },
  { key: "difficulty", header: "Level", width: "90px", render: (q) => <Badge tone={TONE[q.difficulty]}>{q.difficulty}</Badge> },
  {
    key: "missed",
    header: "Missed",
    width: "110px",
    render: (q) => <Badge tone={q.failure_percent >= 50 ? "danger" : "warn"}>{q.wrong} of {q.answered}</Badge>,
  },
  {
    key: "mistake",
    header: "Usual wrong answer",
    render: (q) => (q.most_picked_wrong ? <span className="missed-front" title={q.most_picked_wrong}>{q.most_picked_wrong}</span> : "-"),
  },
  {
    key: "source",
    header: "Source",
    width: "150px",
    render: (q) => <a href={q.source} target="_blank" rel="noreferrer">{host(q.source)}</a>,
  },
];

/** The questions answered wrongly most often, with the wrong answer people (you) pick and the page that settles it. */
export function MissedQuestions({ questions }: { questions: QuestionFailure[] }) {
  if (questions.length === 0) return <Empty title="No missed questions here" description="Every answer so far has been right." />;
  return <DataTable columns={columns} rows={questions} rowKey={(q) => q.question_id} />;
}
