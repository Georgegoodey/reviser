import { lazy, Suspense } from "react";
import { RichText } from "@/components";
import type { Flashcard } from "@/lib";

// Formulas need a large library, so it is only fetched when a card has one.
const Markdown = lazy(() => import("@/components/Markdown").then((m) => ({ default: m.Markdown })));

/** One side of a flashcard. Cards that come from notes can hold formulas; in any other card a `$` is just a dollar sign. */
export function CardText({ card, side }: { card: Flashcard; side: "front" | "back" | "explanation" }) {
  const text = card[side];
  if (!card.section || !text.includes("$")) return <RichText text={text} />;
  return <Suspense fallback={text}><Markdown text={text} /></Suspense>;
}
