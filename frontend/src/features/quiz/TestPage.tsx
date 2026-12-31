import { Link } from "react-router-dom";
import { Page, Section, StatStrip } from "@/components";
import { useFailures, useStats } from "@/hooks";
import { cx, plural, weakest } from "@/lib";
import { useQuizHistory } from "./hooks";
import { StartTest } from "./StartTest";
import { TestTable } from "./TestTable";
import { WeakTopics } from "./WeakTopics";
import "./quiz.css";

const RECENT = 5;
const WEAKEST = 3;

/** The home page: start a test, see what is weak, pick up where you left off. The history parts appear once there is history. */
export function TestPage() {
  const stats = useStats().data;
  const failures = useFailures().data;
  const history = useQuizHistory().data ?? [];
  const weak = weakest(failures?.topics ?? []).slice(0, WEAKEST);

  return (
    <Page title="Test">
      <div className={cx("test-home", weak.length > 0 && "has-side")}>
        <StartTest />
        {weak.length > 0 && <WeakTopics topics={weak} />}
      </div>

      {history.length > 0 && (
        <Section title="Recent tests" actions={<Link to="/test/history">All past tests</Link>}>
          {stats && (
            <StatStrip
              stats={[
                { label: "Tests finished", value: stats.quizzes_taken },
                { label: "Questions answered", value: stats.questions_answered },
                { label: "Accuracy", value: stats.quiz_accuracy_percent === null ? "-" : `${stats.quiz_accuracy_percent}%` },
              ]}
            />
          )}
          <TestTable tests={history.slice(0, RECENT)} />
        </Section>
      )}

      {!!stats?.due_now && (
        <p className="flashcard-line">
          {plural(stats.due_now, "flashcard")} due. <Link to="/study">Go to Study</Link>
        </p>
      )}
    </Page>
  );
}
