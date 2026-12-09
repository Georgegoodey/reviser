import { useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { Link } from "react-router-dom";
import { Async, Button, Card, Empty, Field, Grid, Note, Page, Row, Section, Select, StatStrip } from "@/components";
import { keys, plural, topicLabel } from "@/lib";
import { insightsApi } from "./api";
import { MIN_ANSWERS } from "./chartTheme";
import { DifficultyChart } from "./DifficultyChart";
import { Heatmap } from "./Heatmap";
import { MissedQuestions } from "./MissedQuestions";
import { TopicChart } from "./TopicChart";
import "./insights.css";

const ALL = "all";

export function InsightsPage() {
  const report = useQuery({ queryKey: keys.failures, queryFn: insightsApi.failures });
  const [topic, setTopic] = useState(ALL);
  const data = report.data;

  const tried = data?.topics.filter((t) => t.answered > 0) ?? [];
  const untried = data?.topics.filter((t) => t.answered === 0) ?? [];
  const worst = [...tried].filter((t) => t.answered >= MIN_ANSWERS).sort((a, b) => (b.failure_percent ?? 0) - (a.failure_percent ?? 0))[0];
  const questions = (data?.questions ?? []).filter((q) => topic === ALL || q.topic_slug === topic);
  const topicOptions = [
    { value: ALL, label: "All topics" },
    ...tried.map((t) => ({ value: t.slug, label: topicLabel(t.title, t.category) })),
  ];

  return (
    <Page title="Insights" subtitle="Which topics and questions you get wrong, from every quiz answer so far.">
      <Async loading={report.isLoading} error={report.error}>
        {data && data.answered === 0 && (
          <Card><Empty title="No quiz answers yet" description="Answer a few questions and the failures show up here." action={<Link to="/quiz">Take a quiz</Link>} /></Card>
        )}
        {data && data.answered > 0 && (
          <>
            <StatStrip
              stats={[
                { label: "Answers", value: data.answered },
                { label: "Wrong", value: data.wrong, hint: `${Math.round((100 * data.wrong) / data.answered)}% of answers` },
                { label: "Weakest topic", value: worst ? `${worst.failure_percent}%` : "-", hint: worst ? `${topicLabel(worst.title, worst.category)}, ${plural(worst.answered, "answer")}` : `needs ${MIN_ANSWERS} answers in a topic` },
                { label: "Topics tried", value: `${tried.length} of ${data.topics.length}` },
              ]}
            />

            <Section title="Failure rate by topic">
              <Card padding="lg">
                <TopicChart topics={data.topics} selected={topic} onPick={(slug) => setTopic((cur) => (cur === slug ? ALL : slug))} />
                <p className="chart-note">
                  The share of answers that were wrong, with wrong/answered at the end of each bar. Lighter bars, listed last, have fewer than {MIN_ANSWERS} answers, so read them as a hint.
                  Click a bar to list that topic's questions below.
                </p>
              </Card>
            </Section>

            <Grid minColumn={420} gap={5}>
              <Section title="By difficulty">
                <Card padding="lg"><DifficultyChart topics={data.topics} /></Card>
              </Section>
              <Section title="Topic by difficulty">
                <Card padding="lg">
                  <Heatmap topics={data.topics} />
                  <p className="chart-note">Green: all right. The redder the cell, the more were wrong.</p>
                </Card>
              </Section>
            </Grid>

            <Section
              title="Most-missed questions"
              actions={
                <Row gap={2}>
                  {topic !== ALL && <Button size="sm" variant="ghost" onClick={() => setTopic(ALL)}>Clear filter</Button>}
                  <Field label="Topic">{(p) => <Select {...p} value={topic} options={topicOptions} onChange={setTopic} />}</Field>
                </Row>
              }
            >
              <MissedQuestions questions={questions} />
            </Section>

            {untried.length > 0 && (
              <Note>
                Not tried yet: {untried.map((t) => topicLabel(t.title, t.category)).join(", ")}.
              </Note>
            )}
          </>
        )}
      </Async>
    </Page>
  );
}
