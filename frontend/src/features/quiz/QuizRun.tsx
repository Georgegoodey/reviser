import { useState, type ReactNode } from "react";
import { Badge, Button, Card, Note, ProgressBar, RichText, Row, Stack, StatStrip } from "@/components";
import { useHotkeys, type HotkeyMap } from "@/hooks";
import { cx, type Quiz, type QuizQuestion } from "@/lib";
import { useAnswer } from "./hooks";
import { QuestionFeedback } from "./QuestionFeedback";
import { SourceLink } from "./SourceLink";
import "../study/study.css";
import "./quiz.css";

const TONE = { easy: "ok", medium: "warn", hard: "danger" } as const;

interface Props {
  quiz: Quiz;
  /** On the results: shown under the score. */
  afterScore?: ReactNode;
  /** On the results: shown with each wrong answer. */
  wrongNote?: ReactNode;
  /** On the results: shown after the last question. */
  atEnd?: ReactNode;
}

/** A test: one question at a time, then the results. Used by Test, and by Learn for the tests of its notes. */
export function QuizRun({ quiz, ...results }: Props) {
  const answer = useAnswer(quiz.id);
  // the first unanswered question; when every question is answered the quiz is over and the results show
  const next = quiz.questions.find((q) => !q.answer);
  const [shown, setShown] = useState<number | null>(null);    // a question kept on screen after answering, until "Next"
  const current = quiz.questions.find((q) => q.question_id === shown) ?? next;
  const pending = answer.isPending;

  const pick = (q: QuizQuestion, choiceId: number) => {
    if (q.answer || pending) return;
    setShown(q.question_id);
    answer.mutate({ questionId: q.question_id, choiceId });
  };

  const keys: HotkeyMap = {};
  if (current && !current.answer) current.choices.forEach((c, i) => (keys[String(i + 1)] = () => pick(current, c.id)));
  if (current?.answer) keys["Enter"] = () => setShown(null);
  useHotkeys(keys, !!current);

  if (!current) return <Results quiz={quiz} {...results} />;

  return (
    <Stack gap={4}>
      <ProgressBar value={quiz.answered} max={quiz.total} label="Test progress" showCaption />
      <Card padding="lg" className="face">
        <Stack gap={4}>
          <div className="face-meta">
            <Badge tone={TONE[current.difficulty]}>{current.difficulty}</Badge>
            {current.tags.slice(0, 3).map((t) => <Badge key={t}>{t}</Badge>)}
          </div>
          <p className="face-question"><RichText text={current.front} /></p>
          <ol className="face-choices">
            {current.choices.map((c, i) => {
              const a = current.answer;
              return (
                <li key={c.id}>
                  <button
                    type="button"
                    disabled={!!a || pending}
                    className={cx("face-choice", a && c.id === a.correct_choice_id && "is-correct", a && c.id === a.choice_id && !a.is_correct && "is-wrong")}
                    onClick={() => pick(current, c.id)}
                  >
                    <kbd>{i + 1}</kbd>
                    <span><RichText text={c.text} /></span>
                  </button>
                </li>
              );
            })}
          </ol>
          {current.answer && (
            <div className="quiz-answer" aria-live="polite">
              <Badge tone={current.answer.is_correct ? "ok" : "danger"}>{current.answer.is_correct ? "Correct" : "Wrong"}</Badge>
              <p className="face-explanation"><RichText text={current.answer.explanation} /></p>
              <SourceLink url={current.answer.source} />
            </div>
          )}
          {current.answer && <QuestionFeedback key={current.question_id} questionId={current.question_id} flags={current.answer.feedback} />}
        </Stack>
      </Card>
      {answer.error && <Note tone="danger">{answer.error.message}</Note>}
      {current.answer && (
        <Row justify="center">
          <Button variant="primary" size="lg" onClick={() => setShown(null)}>
            {quiz.answered === quiz.total ? "See results" : "Next question"}
          </Button>
        </Row>
      )}
    </Stack>
  );
}

/** The finished test: the score, then every question with what was picked, why, and where to check it. */
function Results({ quiz, afterScore, wrongNote, atEnd }: Props) {
  const percent = quiz.total ? Math.round((100 * quiz.correct) / quiz.total) : 0;
  return (
    <Stack gap={5}>
      <StatStrip stats={[{ label: "Score", value: `${quiz.correct} / ${quiz.total}` }, { label: "Accuracy", value: `${percent}%` }]} />
      {afterScore}
      {quiz.questions.map((q) => (
        <Card key={q.question_id}>
          <Stack gap={3}>
            <Row justify="space-between">
              <Badge tone={q.answer?.is_correct ? "ok" : "danger"}>{q.answer?.is_correct ? "Correct" : q.answer ? "Wrong" : "Not answered"}</Badge>
              <Badge tone={TONE[q.difficulty]}>{q.difficulty}</Badge>
            </Row>
            <p className="face-question"><RichText text={q.front} /></p>
            <ul className="face-choices">
              {q.choices.map((c) => (
                <li key={c.id} className={cx("face-choice", q.answer && c.id === q.answer.correct_choice_id && "is-correct", q.answer && c.id === q.answer.choice_id && !q.answer.is_correct && "is-wrong")}>
                  <span><RichText text={c.text} /></span>
                </li>
              ))}
            </ul>
            {q.answer && (
              <>
                <p className="face-explanation"><RichText text={q.answer.explanation} /></p>
                <SourceLink url={q.answer.source} />
                {!q.answer.is_correct && wrongNote}
                <QuestionFeedback questionId={q.question_id} flags={q.answer.feedback} />
              </>
            )}
          </Stack>
        </Card>
      ))}
      {atEnd}
    </Stack>
  );
}
