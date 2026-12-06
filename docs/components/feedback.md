# Feedback and overlays

Code: `components/Note/`, `components/Feedback/`, `components/Modal/`, `components/Disclosure/`.

## `Note`

An inline message. `tone`: `info` (default), `ok`, `warn`, `danger`; optional `title`. A `danger` note has `role="alert"` so screen readers announce it when it appears.

```tsx
{save.error && <Note tone="danger">{save.error.message}</Note>}
```

## `Spinner`

A spinning ring with a screen-reader label (default "Loading").

## `ProgressBar`

| Prop | Notes |
|---|---|
| `value`, `max` | The bar is `value / max`, capped at 100% |
| `label` | Required: names the bar for screen readers |
| `showCaption` | Also shows "value of max" beside the bar |

## `Async`

Shows a `Spinner` while `loading`, an error message if `error`, and its children once data is there. It saves repeating the three-way check on every query.

```tsx
const decks = useDecks();
<Async loading={decks.isLoading} error={decks.error}>{decks.data && <List items={decks.data} />}</Async>
```

## `Modal`

A dialog built on the browser's `<dialog>` element, which provides focus trapping, the Escape key and the backdrop.

| Prop | Notes |
|---|---|
| `open` | Controlled by the parent |
| `onClose` | Called on Escape, a backdrop click, or the dialog closing |
| `title` | Heading and accessible name |
| `footer` | Buttons along the bottom |

The body renders only while open, so a form inside starts empty each time. Reset your own state in `onClose` if you need it cleared (the add card and new deck modals do).

```tsx
<Modal open={open} onClose={() => setOpen(false)} title="New deck" footer={<Button variant="primary">Create</Button>}>
  <Field label="Title">{(p) => <TextInput {...p} />}</Field>
</Modal>
```

## `Disclosure`

Content the reader can open and close, on the native `<details>` element. `summary` is the always-visible line; `defaultOpen` opens it initially.
