import { useNavigate, useSearchParams } from "react-router-dom";
import { Async, Badge, Card, Empty, Page, Section, Stack } from "@/components";
import { useTopics } from "@/features/quiz/hooks";
import { headingUrl, isUnder, plural, type Topic } from "@/lib";
import "./learn.css";

/** The topics that have notes, by heading: all of them, or those under the heading that the address names. */
export function LearnPage() {
  const topics = useTopics();
  const [params] = useSearchParams();
  const withNotes = (topics.data ?? []).filter((t) => t.sections > 0);
  const asked = params.getAll("in");
  const path = withNotes.some((t) => isUnder(t, asked)) ? asked : [];      // an old address may name a heading that has moved
  const shown = withNotes.filter((t) => isUnder(t, path));
  const headings = [...new Set(shown.map((t) => t.path[path.length]))];      // undefined for topics directly under this one
  const crumbs = path.map((_, i) => ({ label: ["Learn", ...path][i], to: headingUrl("/learn", path.slice(0, i)) }));

  return (
    <Page title={path[path.length - 1] ?? "Learn"} crumbs={path.length ? crumbs : undefined}>
      <Async loading={topics.isLoading} error={topics.error}>
        {withNotes.length === 0 && <Empty title="No notes yet" />}
        {headings.map((heading) => {
          const cards = <Stack gap={3}>{shown.filter((t) => t.path[path.length] === heading).map((t) => <TopicCard key={t.slug} topic={t} />)}</Stack>;
          return heading ? <Section key={heading} title={heading}>{cards}</Section> : <div key="">{cards}</div>;
        })}
      </Async>
    </Page>
  );
}

function TopicCard({ topic }: { topic: Topic }) {
  const navigate = useNavigate();
  const open = () => navigate(`/learn/${topic.slug}`);
  return (
    <Card interactive role="link" tabIndex={0} onClick={open} onKeyDown={(e) => e.key === "Enter" && open()}>
      <div className="learn-line">
        <div>
          <h3>{topic.title}</h3>
          <p>{plural(topic.sections, "section")}</p>
        </div>
        <Badge tone={topic.sections_tested ? "accent" : "neutral"}>
          {topic.sections_tested ? `${topic.sections_tested} of ${topic.sections} tested` : "Not tested"}
        </Badge>
      </div>
    </Card>
  );
}
