# Actions and input

Code: `components/Button/`, `components/IconToggle/`, `components/Form/`, `components/Tabs/`.

## `Button`

| Prop | Type | Notes |
|---|---|---|
| `variant` | `primary` `secondary` `ghost` `danger` | Default `secondary`. Use one `primary` per screen area |
| `size` | `sm` `md` `lg` | Default `md` |
| `loading` | boolean | Disables the button and shows a spinner; sets `aria-busy` |
| `block` | boolean | Full width |

Everything else is a normal `<button>` attribute. `type` defaults to `button`, so a button inside a `<form>` does not submit by accident.

## `ConfirmButton`

A button that needs two clicks, for destructive actions. The first click turns it into a red button reading `confirmLabel` (default "Sure?"); the second calls `onConfirm`. It disarms itself after `timeout` ms (default 3000).

```tsx
<ConfirmButton onConfirm={() => remove(id)}>Delete</ConfirmButton>
```

## `IconToggle`

A 44 pixel icon button that stays selected until it is pressed again. Icons come from `@phosphor-icons/react`: 24 pixels, `duotone`. `label` is both the tooltip (`title`) and the name for screen readers. A mouse click does not take the focus, so the page's keyboard shortcuts still work after it.

```tsx
<IconToggle icon={<PencilLineIcon size={24} weight="duotone" aria-hidden />} label="Bad wording" pressed={on} onToggle={toggle} />
```

## `Field`

Wires a label, a control and hint or error text together (matching `id`, `aria-describedby`, `aria-invalid`). It uses a render function so the control receives those attributes:

```tsx
<Field label="Title" hint="Shown on the deck" error={problem}>
  {(p) => <TextInput {...p} value={title} onChange={(e) => setTitle(e.target.value)} />}
</Field>
```

| Prop | Notes |
|---|---|
| `label` | Required |
| `hint` | Muted help text |
| `error` | Replaces the hint, shown in red, marks the control invalid |

## Controls

| Component | Value | Notes |
|---|---|---|
| `TextInput` | string | A styled `<input>`; any input attributes |
| `Textarea` | string | A styled `<textarea>`, 3 rows, resizable vertically |
| `Select<T>` | `value: T`, `options: {value, label}[]`, `onChange(value)` | `onChange` gets the value, not the event |
| `Segmented<T>` | `value`, `options`, `onChange`, `label` | A few choices all visible at once; `label` names the group for screen readers |
| `Checkbox` | native `checked` / `onChange` | `label` is the text beside it |
| `CheckboxTree<T>` | `value: T[]`, `nodes`, `onChange(value[])`, `label`, `showLabel?`, `collapsible?` | A multi-select under indented headings, with *Select all* and *Clear*. A node is an option `{value, label, detail?}` or a heading `{label, children}`, nested as deep as needed. A heading's box ticks or clears everything under it and shows a dash when only some are ticked. With `collapsible`, top-level headings start closed. The value keeps the options' order. `label` is the list's legend (visually hidden unless `showLabel`) |

## `Tabs`

Picks a value; you render the content yourself.

```tsx
<Tabs label="Deck views" value={tab} onChange={setTab} items={[{ value: "cards", label: "Cards", count: 42 }, { value: "stats", label: "Stats" }]} />
{tab === "cards" ? <Cards /> : <Stats />}
```

Left and Right arrow keys move between tabs (the selected tab is the only one in the tab order).
