import { Link, useSearchParams } from "react-router-dom";
import { Async, Breadcrumbs, Button, Card, Empty, Page, Row, Section, StatStrip } from "@/components";
import { useFailures } from "@/hooks";
import { accuracy, groupsUnder, headingUrl, isUnder, total, weakest, type TopicGroup } from "@/lib";
import { GroupChart } from "./GroupChart";
import { GroupTable } from "./GroupTable";
import { MissedQuestions } from "./MissedQuestions";
import "./insights.css";

const weakestStat = (label: string, group?: TopicGroup) => ({
  label,
  value: group ? `${accuracy(group)}%` : "-",
  hint: group?.name,
});

/** What you get right and wrong, one level of headings at a time. The level and the picked topic are in the address, so Back works. */
export function InsightsPage() {
  const report = useFailures();
  const [params, setParams] = useSearchParams();
  const data = report.data;
  const all = data?.topics ?? [];

  const asked = params.getAll("in");
  const path = all.some((t) => isUnder(t, asked)) ? asked : [];      // an old address may name a heading that has moved
  const topics = all.filter((t) => isUnder(t, path));
  const groups = groupsUnder(all, path);
  const overall = total(path.length ? `All of ${path[path.length - 1]}` : "Everything", topics);
  const picked = topics.find((t) => t.slug === params.get("topic"));

  const go = (next: string[], topic?: string) => setParams([...next.map((name) => ["in", name] as [string, string]), ...(topic ? [["topic", topic] as [string, string]] : [])]);
  const pick = (g: TopicGroup) => (g.slug ? go(path, g.slug === picked?.slug ? undefined : g.slug) : go([...path, g.name]));

  const inView = new Set(topics.map((t) => t.slug));
  const questions = (data?.questions ?? []).filter((q) => (picked ? q.topic_slug === picked.slug : inView.has(q.topic_slug)));
  const headings = groups.filter((g) => !g.slug);

  return (
    <Page title="Insights">
      <Async loading={report.isLoading} error={report.error}>
        {data && data.answered === 0 && (
          <Card><Empty title="No test answers yet" action={<Link to="/">Take a test</Link>} /></Card>
        )}
        {data && data.answered > 0 && (
          <>
            <Breadcrumbs items={["All subjects", ...path].map((label, i) => ({ label, to: i < path.length ? headingUrl("/insights", path.slice(0, i)) : undefined }))} />
            {overall.answered === 0 ? (
              <Card><Empty title={`No answers in ${path[path.length - 1]} yet`} action={<Link to="/">Take a test</Link>} /></Card>
            ) : (
              <>
                <StatStrip
                  stats={[
                    { label: "Accuracy", value: `${accuracy(overall)}%`, hint: `${overall.answered - overall.wrong}/${overall.answered}` },
                    ...(headings.length > 1 ? [weakestStat("Weakest subject", weakest(headings)[0])] : []),
                    weakestStat("Weakest topic", weakest(topics.map((t) => total(t.title, [t])))[0]),
                    { label: "Topics tried", value: `${overall.tried} of ${overall.topics}` },
                  ]}
                />

                <Section title="Accuracy">
                  <Card padding="lg">
                    <GroupChart groups={groups} average={accuracy(overall) ?? 0} selected={picked?.slug} onPick={pick} />
                  </Card>
                </Section>

                <Section title={headings.length ? "Difficulty and coverage" : "Difficulty"}>
                  <Card padding="lg">
                    <GroupTable groups={groups} overall={overall} selected={picked?.slug} onPick={pick} />
                  </Card>
                </Section>
              </>
            )}

            {overall.answered > 0 && (
              <Section
                title="Most-missed questions"
                actions={picked && (
                  <Row gap={2}>
                    <span className="missed-filter">{picked.title}</span>
                    <Button size="sm" variant="ghost" onClick={() => go(path)}>Show all</Button>
                  </Row>
                )}
              >
                <MissedQuestions key={`${path.join("/")} ${picked?.slug}`} questions={questions} />
              </Section>
            )}
          </>
        )}
      </Async>
    </Page>
  );
}
