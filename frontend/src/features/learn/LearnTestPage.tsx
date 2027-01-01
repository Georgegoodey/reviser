import { Link, useNavigate, useParams } from "react-router-dom";
import { Async, Button, Page, Row } from "@/components";
import { QuizRun } from "@/features/quiz/QuizRun";
import { useQuiz } from "@/features/quiz/hooks";

/** A test started from the notes, and its results, with the way back to what it tested. */
export function LearnTestPage() {
  const { slug = "", id } = useParams();
  const navigate = useNavigate();
  const quiz = useQuiz(Number(id));
  const section = quiz.data?.section;
  const title = section?.title ?? quiz.data?.topics[0]?.title ?? "";
  const topic = section?.topic ?? quiz.data?.topics[0]?.slug ?? slug;
  const notes = `/learn/${topic}${section ? `#${section.key}` : ""}`;
  const crumbs = [
    { label: "Learn", to: "/learn" },
    ...quiz.data?.topics.slice(0, 1).map((t) => ({ label: t.title, to: `/learn/${topic}` })) ?? [],
    ...(section ? [{ label: section.title, to: notes }] : []),
  ];

  return (
    <Page title={title ? `Test: ${title}` : "Test"} crumbs={crumbs} narrow>
      <Async loading={quiz.isLoading} error={quiz.error}>
        {quiz.data && (
          <QuizRun
            quiz={quiz.data}
            afterScore={<Row><Button variant="primary" onClick={() => navigate(notes)}>Back to {title}</Button></Row>}
            wrongNote={section && <p className="face-source">Explained in <Link to={notes}>{section.title}</Link></p>}
          />
        )}
      </Async>
    </Page>
  );
}
