import { useMemo, useState } from "react";
import { Link, useNavigate, useParams } from "react-router-dom";
import { Async, Badge, Button, ConfirmButton, DataTable, Note, Page, RichText, Row, Segmented, Stack, TextInput, type Column } from "@/components";
import { useDebounced } from "@/hooks";
import { formatDue, type Flashcard } from "@/lib";
import { AddFlashcardModal } from "./AddFlashcardModal";
import { useDecks, useDeleteDeck, useDeleteFlashcard, useFlashcards } from "./hooks";

type Filter = "all" | "due" | "new";
const FILTERS = [
  { value: "all" as const, label: "All" },
  { value: "due" as const, label: "Due" },
  { value: "new" as const, label: "New" },
];

export function DeckPage() {
  const { slug = "" } = useParams();
  const navigate = useNavigate();
  const decks = useDecks();
  const cards = useFlashcards(slug);
  const deleteCard = useDeleteFlashcard();
  const deleteDeck = useDeleteDeck();
  const [adding, setAdding] = useState(false);
  const [search, setSearch] = useState("");
  const [filter, setFilter] = useState<Filter>("all");
  const query = useDebounced(search.trim().toLowerCase());

  const deck = decks.data?.find((d) => d.slug === slug);
  const visible = useMemo(() => {
    const now = new Date();
    return (cards.data ?? []).filter(
      (c) =>
        (!query || c.front.toLowerCase().includes(query) || c.back.toLowerCase().includes(query) || c.tags.some((t) => t.includes(query))) &&
        (filter === "all" || (filter === "due" ? new Date(c.due_at) <= now : c.last_reviewed_at === null)),
    );
  }, [cards.data, query, filter]);

  const columns: Column<Flashcard>[] = [
    { key: "front", header: "Question", render: (c) => <RichText text={c.front} /> },
    {
      key: "difficulty",
      header: "Difficulty",
      width: "110px",
      render: (c) => <Badge tone={c.difficulty === "easy" ? "ok" : c.difficulty === "hard" ? "danger" : "warn"}>{c.difficulty}</Badge>,
    },
    { key: "due", header: "Next review", width: "140px", render: (c) => (c.last_reviewed_at ? formatDue(c.due_at) : <Badge tone="accent">New</Badge>) },
    {
      key: "actions",
      header: "",
      width: "90px",
      align: "right",
      render: (c) =>
        c.managed ? (
          c.source ? <a href={c.source} target="_blank" rel="noreferrer">source</a> : <Badge title="From a content file">from file</Badge>
        ) : (
          <ConfirmButton size="sm" onConfirm={() => deleteCard.mutate(c.id)}>Delete</ConfirmButton>
        ),
    },
  ];

  return (
    <Page
      title={deck?.title ?? slug}
      subtitle={deck?.description || (deck?.source_project ? `Questions from ${deck.source_project}` : undefined)}
      actions={
        <>
          <Button onClick={() => setAdding(true)}>Add flashcard</Button>
          <Button variant="primary" disabled={!deck?.due} onClick={() => navigate(`/study/${slug}`)}>
            Study {deck?.due ? `(${deck.due})` : ""}
          </Button>
        </>
      }
    >
      <Stack gap={3}>
        <Row wrap justify="space-between">
          <Segmented label="Show" value={filter} options={FILTERS} onChange={setFilter} />
          <div style={{ width: 260, maxWidth: "100%" }}>
            <TextInput type="search" placeholder="Search flashcards" aria-label="Search flashcards" value={search} onChange={(e) => setSearch(e.target.value)} />
          </div>
        </Row>
        <Async loading={cards.isLoading} error={cards.error}>
          <DataTable columns={columns} rows={visible} rowKey={(c) => c.id} emptyTitle={query || filter !== "all" ? "No flashcards match" : "No flashcards yet"} emptyDescription="Add a flashcard to get started." />
        </Async>
        {(deleteCard.error ?? deleteDeck.error) && <Note tone="danger">{(deleteCard.error ?? deleteDeck.error)?.message}</Note>}
      </Stack>

      <Row justify="space-between" wrap>
        <Link to="/decks">Back to decks</Link>
        {deck && !deck.managed && (
          <ConfirmButton onConfirm={() => deleteDeck.mutate(slug, { onSuccess: () => navigate("/decks") })} confirmLabel="Delete deck and its flashcards?">
            Delete deck
          </ConfirmButton>
        )}
      </Row>
      <AddFlashcardModal slug={slug} open={adding} onClose={() => setAdding(false)} />
    </Page>
  );
}
