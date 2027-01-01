import { Link } from "react-router-dom";
import { Badge, Card, Stack } from "@/components";
import type { Flashcard } from "@/lib";
import { SourceLink } from "@/features/quiz/SourceLink";
import { CardText } from "./CardText";

interface Props {
  card: Flashcard;
  revealed: boolean;
  /** Whether a card from the notes links to its section. Off in the notes themselves. */
  linkToNotes?: boolean;
}

const TONE = { easy: "ok", medium: "warn", hard: "danger" } as const;

/** One flashcard: the question, then (once revealed) the answer, the explanation and where to check it. */
export function CardFace({ card, revealed, linkToNotes = true }: Props) {
  return (
    <Card padding="lg" className="face">
      <Stack gap={4}>
        {!card.section && (      // cards from the notes have no difficulty or tags of their own
          <div className="face-meta">
            <Badge tone={TONE[card.difficulty]}>{card.difficulty}</Badge>
            {card.tags.slice(0, 3).map((t) => <Badge key={t}>{t}</Badge>)}
          </div>
        )}
        <div className="face-question"><CardText card={card} side="front" /></div>
        {revealed && (
          <div className="face-answer" aria-live="polite">
            <div className="face-back"><CardText card={card} side="back" /></div>
            {card.explanation && <div className="face-explanation"><CardText card={card} side="explanation" /></div>}
            {card.source && <SourceLink url={card.source} />}
            {card.section && linkToNotes && (
              <p className="face-source">Explained in <Link to={`/learn/${card.section.topic}#${card.section.key}`}>{card.section.title}</Link></p>
            )}
          </div>
        )}
      </Stack>
    </Card>
  );
}
