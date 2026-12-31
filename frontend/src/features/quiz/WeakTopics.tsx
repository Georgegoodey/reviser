import { Link, useNavigate } from "react-router-dom";
import { Button, Card, CardHeader, Note, Stack } from "@/components";
import { accuracy, type TopicFailures } from "@/lib";
import { useStartQuiz } from "./hooks";

const LENGTH = 10;

/** The topics with the lowest accuracy, each with a button that starts a test on it. */
export function WeakTopics({ topics }: { topics: TopicFailures[] }) {
  const navigate = useNavigate();
  const start = useStartQuiz();
  return (
    <Card padding="lg">
      <CardHeader title="Your weakest topics" subtitle={<Link to="/insights">See all in Insights</Link>} />
      <Stack gap={3}>
        {topics.map((t) => (
          <div key={t.slug} className="weak-topic">
            <div>
              <strong>{t.title}</strong>
              <p>{accuracy(t)}%</p>
            </div>
            <Button
              size="sm"
              disabled={start.isPending}
              aria-label={`Test me on ${t.title}`}
              onClick={() => start.mutate({ topics: [t.slug], count: LENGTH }, { onSuccess: (quiz) => navigate(`/test/${quiz.id}`) })}
            >
              Test me
            </Button>
          </div>
        ))}
        {start.error && <Note tone="danger">{start.error.message}</Note>}
      </Stack>
    </Card>
  );
}
