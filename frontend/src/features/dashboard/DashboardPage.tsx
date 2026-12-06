import { useQuery } from "@tanstack/react-query";
import { Link, useNavigate } from "react-router-dom";
import { Async, Button, Card, DataTable, Empty, Page, ProgressBar, Section, StatStrip, type Column } from "@/components";
import { keys, plural, type DeckStats } from "@/lib";
import { statsApi } from "./api";

export function DashboardPage() {
  const navigate = useNavigate();
  const stats = useQuery({ queryKey: keys.stats, queryFn: statsApi.get });
  const s = stats.data;

  const columns: Column<DeckStats>[] = [
    { key: "deck", header: "Deck", render: (d) => <Link to={`/decks/${d.slug}`} onClick={(e) => e.stopPropagation()}>{d.title}</Link> },
    { key: "progress", header: "Mastered", width: "220px", render: (d) => <ProgressBar value={d.mature} max={d.total} label={`${d.title}: mastered`} showCaption /> },
    { key: "due", header: "Due", width: "70px", align: "right", render: (d) => d.due },
    {
      key: "study",
      header: "",
      width: "90px",
      align: "right",
      render: (d) => (
        <Button size="sm" variant="primary" disabled={d.due === 0} onClick={(e) => { e.stopPropagation(); navigate(`/study/${d.slug}`); }}>
          Study
        </Button>
      ),
    },
  ];

  return (
    <Page
      title="Today"
      subtitle={s ? (s.due_now ? `${plural(s.due_now, "flashcard")} waiting for you.` : "Nothing due. Nice work.") : undefined}
      actions={<Button variant="primary" size="lg" disabled={!s?.due_now} onClick={() => navigate("/study")}>Study all due</Button>}
    >
      <Async loading={stats.isLoading} error={stats.error}>
        {s && (
          <>
            <StatStrip
              stats={[
                { label: "Due now", value: s.due_now },
                { label: "New flashcards", value: s.new_cards, hint: "never studied" },
                { label: "Reviewed today", value: s.reviewed_today },
                { label: "Day streak", value: s.streak_days, hint: s.streak_days ? "keep it going" : "study to start one" },
              ]}
            />
            <Section title="Quizzes" actions={<Button size="sm" onClick={() => navigate("/quiz")}>Take a quiz</Button>}>
              <StatStrip
                stats={[
                  { label: "Quizzes finished", value: s.quizzes_taken },
                  { label: "Questions answered", value: s.questions_answered },
                  { label: "Accuracy", value: s.quiz_accuracy_percent === null ? "-" : `${s.quiz_accuracy_percent}%` },
                ]}
              />
            </Section>
            <Section title="Decks">
              {s.decks.length === 0 ? (
                <Card><Empty title="No decks yet" description="Create one on the Decks page." /></Card>
              ) : (
                <DataTable columns={columns} rows={s.decks} rowKey={(d) => d.slug} onRowClick={(d) => navigate(`/decks/${d.slug}`)} />
              )}
            </Section>
          </>
        )}
      </Async>
    </Page>
  );
}
