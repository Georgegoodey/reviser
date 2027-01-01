import { useMemo, useState } from "react";
import { Link, useNavigate, useParams } from "react-router-dom";
import { Async, Badge, Button, ConfirmButton, DataTable, Note, Page, Row, Segmented, Stack, TextInput, type Column } from "@/components";
import { useDebounced } from "@/hooks";
import { formatDue, type Flashcard } from "@/lib";
import { AddFlashcardModal } from "./AddFlashcardModal";
import { CardText } from "./CardText";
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
  // a new card is already due, except in a deck from the notes, where it waits to be started from here
  const ready = deck ? deck.due + (deck.topic ? deck.new : 0) : 0;
  const visible = useMemo(() => {
    const now = new Date();
    return (cards.data ?? []).filter(
      (c) =>
        (!query || c.front.toLowerCase().includes(query) || c.back.toLowerCase().includes(query) || c.tags.some((t) => t.includes(query))) &&
        (filter === "all" || (filter === "due" ? c.due_at !== null && new Date(c.due_at) <= now : c.last_reviewed_at === null)),
    );
  }, [cards.data, query, filter]);

  const columns: Column<Flashcard>[] = [
    { key: "front", header: "Question", render: (c) => <CardText card={c} side="front" /> },
    deck?.topic
      ? {
          key: "section",
          header: "Section",
          width: "220px",
          render: (c) => c.section && <Link to={`/learn/${c.section.topic}#${c.section.key}`}>{c.section.title}</Link>,
        }
      : {
          key: "difficulty",
          header: "Difficulty",
          width: "110px",
          render: (c) => <Badge tone={c.difficulty === "easy" ? "ok" : c.difficulty === "hard" ? "danger" : "warn"}>{c.difficulty}</Badge>,
        },
    { key: "due", header: "Next review", width: "140px", render: (c) => (c.last_reviewed_at && c.due_at ? formatDue(c.due_at) : <Badge tone="accent">New</Badge>) },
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
      crumbs={[{ label: "Study", to: "/study" }]}
      title={deck?.title ?? slug}
      subtitle={deck?.description || undefined}
      actions={
        <>
          {deck?.topic && <Button onClick={() => navigate(`/learn/${deck.topic}`)}>Read the notes</Button>}
          {!deck?.topic && <Button onClick={() => setAdding(true)}>Add flashcard</Button>}
          <Button variant="primary" disabled={!ready} onClick={() => navigate(`/study/session/${slug}`)}>
            Study {ready ? `(${ready})` : ""}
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
          <DataTable columns={columns} rows={visible} rowKey={(c) => c.id} emptyTitle={query || filter !== "all" ? "No flashcards match" : "No flashcards yet"} />
        </Async>
        {(deleteCard.error ?? deleteDeck.error) && <Note tone="danger">{(deleteCard.error ?? deleteDeck.error)?.message}</Note>}
      </Stack>

      {deck && !deck.managed && (
        <Row justify="flex-end">
          <ConfirmButton onConfirm={() => deleteDeck.mutate(slug, { onSuccess: () => navigate("/study") })} confirmLabel="Delete deck and its flashcards?">
            Delete deck
          </ConfirmButton>
        </Row>
      )}
      <AddFlashcardModal slug={slug} open={adding} onClose={() => setAdding(false)} />
    </Page>
  );
}
