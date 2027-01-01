import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { Async, Badge, Button, Card, CardHeader, Empty, Grid, Page, ProgressBar, Row, Section, Stack, StatStrip } from "@/components";
import { useStats } from "@/hooks";
import { plural, type Deck } from "@/lib";
import { NewDeckModal } from "./NewDeckModal";
import { useDecks } from "./hooks";

/** Everything about flashcards: what is due, and the decks they come from. */
export function StudyPage() {
  const navigate = useNavigate();
  const decks = useDecks();
  const stats = useStats();
  const [creating, setCreating] = useState(false);
  const s = stats.data;
  const mine = decks.data?.filter((d) => !d.topic) ?? [];
  const fromLearn = decks.data?.filter((d) => d.topic) ?? [];
  const mastered = new Map(s?.decks.map((d) => [d.slug, d.mature]));
  const open = (slug: string) => navigate(`/study/decks/${slug}`);

  return (
    <Page
      title="Study"
      actions={<Button variant="primary" size="lg" disabled={!s?.due_now} onClick={() => navigate("/study/session")}>Study all due</Button>}
    >
      <Async loading={stats.isLoading} error={stats.error}>
        {s && (
          <StatStrip
            stats={[
              { label: "Due now", value: s.due_now },
              { label: "New flashcards", value: s.new_cards },
              { label: "Reviewed today", value: s.reviewed_today },
              { label: "Day streak", value: s.streak_days },
            ]}
          />
        )}
      </Async>
      <Section title="My decks" actions={<Button size="sm" onClick={() => setCreating(true)}>New deck</Button>}>
        <Async loading={decks.isLoading} error={decks.error}>
          {mine.length === 0 ? (
            <Empty title="No decks yet" action={<Button variant="primary" onClick={() => setCreating(true)}>New deck</Button>} />
          ) : (
            <Grid minColumn={300}>
              {mine.map((d) => (
                <DeckCard key={d.slug} deck={d} mastered={mastered.get(d.slug) ?? 0} onOpen={() => open(d.slug)} />
              ))}
            </Grid>
          )}
        </Async>
      </Section>
      {fromLearn.length > 0 && (
        <Section title="From Learn">
          <Grid minColumn={300}>
            {fromLearn.map((d) => (
              <DeckCard key={d.slug} deck={d} mastered={mastered.get(d.slug) ?? 0} onOpen={() => open(d.slug)} />
            ))}
          </Grid>
        </Section>
      )}
      <NewDeckModal open={creating} onClose={() => setCreating(false)} onCreated={open} />
    </Page>
  );
}

function DeckCard({ deck: d, mastered, onOpen }: { deck: Deck; mastered: number; onOpen: () => void }) {
  return (
    <Card interactive role="link" tabIndex={0} onClick={onOpen} onKeyDown={(e) => e.key === "Enter" && onOpen()}>
      <CardHeader title={d.title} />
      <Stack gap={3}>
        <Row wrap gap={2}>
          <Badge tone={d.due > 0 ? "accent" : "ok"}>{d.due} due</Badge>
          {d.topic && d.new > 0 && <Badge>{d.new} new</Badge>}
          <Badge>{plural(d.total, "flashcard")}</Badge>
          {d.source_project && <Badge tone="info">{d.source_project}</Badge>}
        </Row>
        <ProgressBar value={mastered} max={d.total} label={`${d.title}: mastered`} showCaption />
      </Stack>
    </Card>
  );
}
