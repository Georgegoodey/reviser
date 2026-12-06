import { Badge, Card, RichText, Stack } from "@/components";
import type { Flashcard } from "@/lib";
import { SourceLink } from "@/features/quiz/SourceLink";

interface Props {
  card: Flashcard;
  revealed: boolean;
}

const TONE = { easy: "ok", medium: "warn", hard: "danger" } as const;

/** One flashcard: the question, then (once revealed) the answer, the explanation and where to check it. */
export function CardFace({ card, revealed }: Props) {
  return (
    <Card padding="lg" className="face">
      <Stack gap={4}>
        <div className="face-meta">
          <Badge tone={TONE[card.difficulty]}>{card.difficulty}</Badge>
          {card.tags.slice(0, 3).map((t) => <Badge key={t}>{t}</Badge>)}
        </div>
        <p className="face-question"><RichText text={card.front} /></p>
        {revealed && (
          <div className="face-answer" aria-live="polite">
            <p className="face-back"><RichText text={card.back} /></p>
            {card.explanation && <p className="face-explanation"><RichText text={card.explanation} /></p>}
            {card.source && <SourceLink url={card.source} />}
          </div>
        )}
      </Stack>
    </Card>
  );
}
