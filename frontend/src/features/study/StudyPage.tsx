import { Link, useParams } from "react-router-dom";
import { Async, Empty, Page } from "@/components";
import { useStudyQueue } from "./hooks";
import { StudySession } from "./StudySession";

/** /study studies everything due; /study/:slug studies one deck. */
export function StudyPage() {
  const { slug } = useParams();
  const queue = useStudyQueue(slug);
  const back = slug ? `/decks/${slug}` : "/";

  return (
    <Page title="Study" subtitle={slug ? undefined : "Everything that is due."} narrow>
      <Async loading={queue.isLoading} error={queue.error}>
        {queue.data && queue.data.length > 0 ? (
          <StudySession cards={queue.data} backTo={back} />
        ) : (
          <Empty title="Nothing due" description="You are all caught up." action={<Link to={back}>Back</Link>} />
        )}
      </Async>
    </Page>
  );
}
