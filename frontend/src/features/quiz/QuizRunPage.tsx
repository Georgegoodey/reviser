import { Link, useParams } from "react-router-dom";
import { Async, Page } from "@/components";
import { useQuiz } from "./hooks";
import { QuizRun } from "./QuizRun";

export function QuizRunPage() {
  const id = Number(useParams().id);
  const quiz = useQuiz(id);
  return (
    <Page title="Test" narrow>
      <Async loading={quiz.isLoading} error={quiz.error}>
        {quiz.data && <QuizRun quiz={quiz.data} atEnd={<Link to="/">Start another test</Link>} />}
      </Async>
    </Page>
  );
}
