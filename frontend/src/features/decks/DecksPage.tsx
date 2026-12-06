import { useState } from "react";
import { useNavigate } from "react-router-dom";
import { Async, Badge, Button, Card, CardHeader, Empty, Grid, Page, Row } from "@/components";
import { NewDeckModal } from "./NewDeckModal";
import { useDecks } from "./hooks";

export function DecksPage() {
  const navigate = useNavigate();
  const decks = useDecks();
  const [creating, setCreating] = useState(false);

  return (
    <Page title="Decks" subtitle="Everything you are revising." actions={<Button variant="primary" onClick={() => setCreating(true)}>New deck</Button>}>
      <Async loading={decks.isLoading} error={decks.error}>
        {decks.data?.length === 0 ? (
          <Empty title="No decks yet" description="Create a deck, then add flashcards to it." action={<Button variant="primary" onClick={() => setCreating(true)}>New deck</Button>} />
        ) : (
          <Grid minColumn={300}>
            {decks.data?.map((d) => (
              <Card key={d.slug} interactive role="link" tabIndex={0} onClick={() => navigate(`/decks/${d.slug}`)} onKeyDown={(e) => e.key === "Enter" && navigate(`/decks/${d.slug}`)}>
                <CardHeader title={d.title} subtitle={d.description || undefined} />
                <Row wrap gap={2}>
                  {d.due > 0 ? <Badge tone="accent">{d.due} due</Badge> : <Badge tone="ok">All caught up</Badge>}
                  <Badge>{d.total} flashcards</Badge>
                  {d.source_project && <Badge tone="info">{d.source_project}</Badge>}
                </Row>
              </Card>
            ))}
          </Grid>
        )}
      </Async>
      <NewDeckModal open={creating} onClose={() => setCreating(false)} onCreated={(slug) => navigate(`/decks/${slug}`)} />
    </Page>
  );
}
