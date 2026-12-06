import { useState } from "react";
import { Button, Field, Modal, Note, Segmented, Textarea, TextInput } from "@/components";
import type { Difficulty, NewFlashcard } from "@/lib";
import { useAddFlashcard } from "./hooks";

interface Props {
  slug: string;
  open: boolean;
  onClose: () => void;
}

const DIFFICULTIES = [
  { value: "easy" as const, label: "Easy" },
  { value: "medium" as const, label: "Medium" },
  { value: "hard" as const, label: "Hard" },
];

export function AddFlashcardModal({ slug, open, onClose }: Props) {
  const [front, setFront] = useState("");
  const [back, setBack] = useState("");
  const [explanation, setExplanation] = useState("");
  const [source, setSource] = useState("");
  const [difficulty, setDifficulty] = useState<Difficulty>("medium");
  const add = useAddFlashcard(slug);

  const sourceBad = source.trim() !== "" && !/^https:\/\/\S+$/.test(source.trim());
  const valid = front.trim() && back.trim() && !sourceBad;

  const close = () => {
    setFront(""); setBack(""); setExplanation(""); setSource(""); setDifficulty("medium");
    add.reset();
    onClose();
  };

  const submit = () => {
    const card: NewFlashcard = { front: front.trim(), back: back.trim(), explanation, difficulty };
    if (source.trim()) card.source = source.trim();
    add.mutate(card, { onSuccess: close });
  };

  return (
    <Modal
      open={open}
      onClose={close}
      title="Add a flashcard"
      footer={
        <>
          <Button variant="ghost" onClick={close}>Cancel</Button>
          <Button variant="primary" loading={add.isPending} disabled={!valid} onClick={submit}>Add flashcard</Button>
        </>
      }
    >
      <Field label="Question">{(p) => <Textarea {...p} value={front} onChange={(e) => setFront(e.target.value)} />}</Field>
      <Field label="Answer">{(p) => <Textarea {...p} value={back} onChange={(e) => setBack(e.target.value)} />}</Field>
      <Field label="Explanation" hint="Optional. Shown after the answer.">
        {(p) => <Textarea {...p} value={explanation} onChange={(e) => setExplanation(e.target.value)} />}
      </Field>
      <Field label="Source" hint="Optional. A https link where the answer can be checked." error={sourceBad ? "Use a link that starts with https://" : null}>
        {(p) => <TextInput {...p} type="url" value={source} onChange={(e) => setSource(e.target.value)} />}
      </Field>
      <Segmented label="Difficulty" value={difficulty} options={DIFFICULTIES} onChange={setDifficulty} />
      {add.error && <Note tone="danger">{add.error.message}</Note>}
    </Modal>
  );
}
