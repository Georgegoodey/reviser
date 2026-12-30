import { useState } from "react";
import { Button, Field, Modal, Note, Textarea, TextInput } from "@/components";
import { useCreateDeck } from "./hooks";

interface Props {
  open: boolean;
  onClose: () => void;
  onCreated: (slug: string) => void;
}

export function NewDeckModal({ open, onClose, onCreated }: Props) {
  const [title, setTitle] = useState("");
  const [description, setDescription] = useState("");
  const create = useCreateDeck();

  const close = () => {
    setTitle("");
    setDescription("");
    create.reset();
    onClose();
  };

  return (
    <Modal
      open={open}
      onClose={close}
      title="New deck"
      footer={
        <>
          <Button variant="ghost" onClick={close}>Cancel</Button>
          <Button
            variant="primary"
            loading={create.isPending}
            disabled={!title.trim()}
            onClick={() => create.mutate({ title: title.trim(), description }, { onSuccess: (deck) => { close(); onCreated(deck.slug); } })}
          >
            Create deck
          </Button>
        </>
      }
    >
      <Field label="Title">{(p) => <TextInput {...p} value={title} onChange={(e) => setTitle(e.target.value)} autoFocus />}</Field>
      <Field label="Description" hint="Optional">{(p) => <Textarea {...p} value={description} onChange={(e) => setDescription(e.target.value)} />}</Field>
      {create.error && <Note tone="danger">{create.error.message}</Note>}
    </Modal>
  );
}
