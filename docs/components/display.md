# Display components

Code: `components/Badge/`, `components/Stats/`, `components/Table/`, `components/Code/`, `components/Markdown/`, `components/Empty/`.

## `Badge`

A small pill for a status, count or tag. `tone`: `neutral` (default), `accent`, `ok`, `warn`, `danger`, `info`. For a score, pass the percentage as `score` instead and it takes its colour from `scoreColor`. Colour is never the only signal, so keep a word in the badge.

```tsx
<Badge tone="ok">All caught up</Badge>
```

## `StatStrip`

A row of headline numbers that wraps on small screens. Rendered as a description list.

```tsx
<StatStrip stats={[{ label: "Due now", value: 12 }, { label: "Day streak", value: 5, hint: "keep it going" }]} />
```

Each stat: `label`, `value` (any node), optional `hint`.

## `DataTable<T>`

A generic table: describe the columns once, pass any list of rows.

| Prop | Notes |
|---|---|
| `columns` | `{ key, header, render(row), align?, width? }[]` |
| `rows` | The data |
| `rowKey(row)` | A stable key, such as the id |
| `onRowClick(row)` | Makes rows clickable and focusable (Enter activates) |
| `emptyTitle`, `emptyDescription` | Shown through `Empty` when there are no rows |

```tsx
const columns: Column<Deck>[] = [
  { key: "title", header: "Deck", render: (d) => d.title },
  { key: "due", header: "Due", align: "right", width: "70px", render: (d) => d.due },
];
<DataTable columns={columns} rows={decks} rowKey={(d) => d.slug} onRowClick={open} />
```

If a cell contains its own button or link inside a clickable row, call `e.stopPropagation()` in its handler so the row does not also fire.

There is no sorting or paging yet; add them here when a list needs them rather than in a feature.

## `Code`, `RichText` and `Kbd`

`Code` is inline code; `<Code block>` is a scrollable block. `Kbd` shows a key, for shortcut hints: `Press <Kbd>Space</Kbd>`.

`RichText` takes a plain string and shows any `` `backtick spans` `` as inline code. Nothing else is interpreted (no HTML, no markdown), so it is safe for any text, including text from content files and users. Question and answer text goes through it.

```tsx
<RichText text="Why does `create_app` take settings?" />
```

## `Markdown`

Text with headings, lists, tables, code and formulas (`$x$` in a line, `$$` on lines of their own). HTML in the text is shown as text, never run.

| Prop | Notes |
|---|---|
| `text` | The Markdown |
| `sources` | Optional `{ number, url }[]`. A `[1]` in the text becomes a link to source 1 |

It is large, so it is not in the `components` index. Import it from `@/components/Markdown`, and only in a page that is loaded on demand or with `lazy`.

## `Empty`

What to show when there is nothing yet: `title`, optional `description`, optional `action` (a button or link). Use it so an empty list tells the user what to do next.
