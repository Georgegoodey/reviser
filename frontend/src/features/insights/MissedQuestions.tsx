import { useState } from "react";
import { Badge, Button, DataTable, Empty, RichText, type Column, type Tone } from "@/components";
import type { Difficulty, QuestionFailure } from "@/lib";

/** How many to list before "Show all". */
const FIRST = 10;

const TONE: Record<Difficulty, Tone> = { easy: "ok", medium: "warn", hard: "danger" };

function host(url: string): string {
  try {
    return new URL(url).hostname;
  } catch {
    return url;
  }
}

const columns: Column<QuestionFailure>[] = [
  {
    key: "front",
    header: "Question",
    render: (q) => (
      <>
        <div className="missed-text" title={q.front}><RichText text={q.front} /></div>
        <div className="missed-meta">
          <Badge tone={TONE[q.difficulty]}>{q.difficulty}</Badge>
          <span>{q.topic_title}</span>
          <a href={q.source} target="_blank" rel="noreferrer">{host(q.source)}</a>
        </div>
      </>
    ),
  },
  {
    key: "mistake",
    header: "Usual wrong answer",
    width: "34%",
    render: (q) => (q.most_picked_wrong ? <div className="missed-text" title={q.most_picked_wrong}><RichText text={q.most_picked_wrong} /></div> : "-"),
  },
  {
    key: "right",
    header: "Score",
    width: "90px",
    render: (q) => <Badge score={100 - q.failure_percent}>{q.answered - q.wrong}/{q.answered}</Badge>,
  },
];

/** The questions answered wrongly most often, with the wrong answer people (you) pick and the page that settles it. */
export function MissedQuestions({ questions }: { questions: QuestionFailure[] }) {
  const [all, setAll] = useState(false);
  if (questions.length === 0) return <Empty title="No missed questions" />;
  return (
    <>
      <DataTable columns={columns} rows={all ? questions : questions.slice(0, FIRST)} rowKey={(q) => q.question_id} />
      {!all && questions.length > FIRST && <Button className="missed-more" onClick={() => setAll(true)}>Show all {questions.length}</Button>}
    </>
  );
}
