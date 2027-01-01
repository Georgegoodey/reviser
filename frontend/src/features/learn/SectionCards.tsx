import { useState } from "react";
import { Async, Button, Card, Stack } from "@/components";
import { StudySession } from "@/features/study/StudySession";
import { useStudyQueue } from "@/features/study/hooks";
import { formatDue, plural, type NoteSection } from "@/lib";

/** A section's flashcards, gone through in the page. They are the same cards as in Study, with the same schedule. */
export function SectionCards({ deck, section }: { deck: string; section: NoteSection }) {
  const [open, setOpen] = useState(false);
  const { total, new: fresh, due, next_due_at } = section.cards;

  const state = [
    plural(total, "card"),
    fresh > 0 && (fresh === total ? "all new" : `${fresh} new`),
    due > 0 && `${due} due`,
    !fresh && !due && next_due_at && `next one due ${formatDue(next_due_at)}`,
  ].filter(Boolean).join(", ");

  return (
    <Card padding="lg">
      <Stack gap={4}>
        <div className="learn-line">
          <div>
            <h3>Flashcards</h3>
            <p>{state}</p>
          </div>
          {!open && fresh + due > 0 && <Button variant="primary" onClick={() => setOpen(true)}>Go through them</Button>}
        </div>
        {open && <Session deck={deck} section={section.key} onClose={() => setOpen(false)} />}
      </Stack>
    </Card>
  );
}

function Session({ deck, section, onClose }: { deck: string; section: string; onClose: () => void }) {
  const queue = useStudyQueue(deck, section);
  return (
    <Async loading={queue.isLoading} error={queue.error}>
      {queue.data && <StudySession cards={queue.data} linkToNotes={false} end={<Button onClick={onClose}>Close</Button>} />}
    </Async>
  );
}
