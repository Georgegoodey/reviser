import { CaretDoubleDownIcon, CaretDoubleUpIcon, PencilLineIcon, ProhibitIcon } from "@phosphor-icons/react";
import { IconToggle, Note, Row } from "@/components";
import type { FeedbackKind } from "@/lib";
import { useFeedback } from "./hooks";

const FLAGS = [
  { kind: "too_hard", label: "Too hard", Icon: CaretDoubleDownIcon },
  { kind: "too_easy", label: "Too easy", Icon: CaretDoubleUpIcon },
  { kind: "irrelevant", label: "Seems irrelevant", Icon: ProhibitIcon },
  { kind: "bad_wording", label: "Bad wording", Icon: PencilLineIcon },
] as const;

/** Flags what is wrong with a question. The flags belong to the question, so they show again in later tests. */
export function QuestionFeedback({ questionId, flags }: { questionId: number; flags: FeedbackKind[] }) {
  const save = useFeedback(questionId);
  return (
    <>
      <div role="group" aria-label="Feedback on this question">
        <Row gap={2}>
          {FLAGS.map(({ kind, label, Icon }) => {
            const on = flags.includes(kind);
            return (
              <IconToggle
                key={kind}
                icon={<Icon size={24} weight="duotone" aria-hidden />}
                label={label}
                pressed={on}
                // one save at a time, so replies cannot arrive out of order
                onToggle={() => !save.isPending && save.mutate({ kind, on: !on })}
              />
            );
          })}
        </Row>
      </div>
      {save.error && <Note tone="danger">{save.error.message}</Note>}
    </>
  );
}
