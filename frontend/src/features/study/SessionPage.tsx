import { Link, useParams } from "react-router-dom";
import { Async, Empty, Page } from "@/components";
import { useStudyQueue } from "./hooks";
import { StudySession } from "./StudySession";

/** A sitting: everything due, or one deck when the address names it. */
export function SessionPage() {
  const { slug } = useParams();
  const queue = useStudyQueue(slug);
  const back = slug ? `/study/decks/${slug}` : "/study";

  return (
    <Page title="Study" narrow>
      <Async loading={queue.isLoading} error={queue.error}>
        {queue.data && queue.data.length > 0 ? (
          <StudySession cards={queue.data} end={<Link to={back}>Back</Link>} />
        ) : (
          <Empty title="Nothing due" action={<Link to={back}>Back</Link>} />
        )}
      </Async>
    </Page>
  );
}
