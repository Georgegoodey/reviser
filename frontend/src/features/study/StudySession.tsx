import { useRef, useState, type ReactNode } from "react";
import { Button, Empty, Kbd, Note, ProgressBar, Row, Stack, StatStrip } from "@/components";
import { useHotkeys, type HotkeyMap } from "@/hooks";
import type { Flashcard, Grade } from "@/lib";
import { CardFace } from "./CardFace";
import { GRADE_KEYS, GradeButtons } from "./GradeButtons";
import { useReviewFlashcard } from "./hooks";
import "./study.css";

interface Props {
  cards: Flashcard[];
  /** Shown when the last card is done: the way back. */
  end: ReactNode;
  /** Whether a card from the notes links to its section. */
  linkToNotes?: boolean;
}

/**
 * Works through a fixed list of cards. A card answered "Again" goes to the back of the list so it comes round again in this
 * session; any other answer finishes it. The server holds the real schedule; this only decides the order within one sitting.
 */
export function StudySession({ cards, end, linkToNotes }: Props) {
  const [queue, setQueue] = useState(cards);
  const [revealed, setRevealed] = useState(false);
  const [finished, setFinished] = useState(0);
  const [lapses, setLapses] = useState(0);
  const review = useReviewFlashcard();
  const grading = useRef(false);      // a second key press before the first answer returns must not grade twice

  const current = queue[0];

  const reveal = () => setRevealed(true);
  const grade = (g: Grade) => {
    if (!current || !revealed || grading.current) return;
    grading.current = true;
    review.mutate(
      { id: current.id, grade: g },
      {
        onSuccess: (res) => {
          setQueue((q) => (g === "again" ? [...q.slice(1), res.flashcard] : q.slice(1)));
          if (g === "again") setLapses((n) => n + 1);
          else setFinished((n) => n + 1);
          setRevealed(false);
        },
        onSettled: () => {
          grading.current = false;
        },
      },
    );
  };

  const keys: HotkeyMap = { " ": () => !revealed && reveal(), Enter: () => !revealed && reveal() };
  if (revealed) for (const [k, g] of Object.entries(GRADE_KEYS)) keys[k] = () => grade(g);
  useHotkeys(keys, !!current);

  if (!current) {
    return (
      <Stack gap={5}>
        <Empty title="Session complete" action={end} />
        <StatStrip stats={[{ label: "Flashcards finished", value: finished }, { label: "Repeated", value: lapses }]} />
      </Stack>
    );
  }

  return (
    <Stack gap={4}>
      <ProgressBar value={finished} max={cards.length} label="Session progress" showCaption />
      <CardFace key={current.id} card={current} revealed={revealed} linkToNotes={linkToNotes} />
      {revealed ? (
        <GradeButtons onGrade={grade} disabled={review.isPending} />
      ) : (
        <Row justify="center">
          <Button variant="primary" size="lg" onClick={reveal}>Show answer</Button>
          <span><Kbd>Space</Kbd> to reveal</span>
        </Row>
      )}
      {review.error && <Note tone="danger">{review.error.message}</Note>}
    </Stack>
  );
}
