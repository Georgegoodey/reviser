# Layout components

Code: `components/Layout/`, `components/Breadcrumbs/`, `components/Card/`.

## `Page`

The standard page: a title row and then the content. Pages should be one `Page` wrapped around `Section`s or other blocks.

| Prop | Type | Notes |
|---|---|---|
| `crumbs` | `{ label, to? }[]` | The pages above this one, shown as `Breadcrumbs` |
| `title` | node | Becomes the `<h1>` |
| `subtitle` | node | Muted text under the title |
| `actions` | node | Buttons on the right of the title row |
| `narrow` | boolean | 720px wide instead of 1100px; use for a single task such as studying |

```tsx
<Page title="Decks" actions={<Button variant="primary">New deck</Button>}>
  ...
</Page>
```

## `Breadcrumbs`

The way back up from a page: every page above it, outermost first, each a link. It stays under the header while the page scrolls. `Page` shows it from its `crumbs`; use it directly only in a page with its own layout.

| Prop | Notes |
|---|---|
| `items` | `{ label, to? }[]`. Leave `to` out for the page you are on, if it is listed at all |

```tsx
<Page title="Past tests" crumbs={[{ label: "Test", to: "/" }]}>
```

A page's way back up goes here, not in a "Back to" link of its own.

## `Section`

A titled block inside a page (`<h2>` plus content). `title`, optional `actions`.

## `Stack`, `Row`, `Grid`

Flex and grid helpers, so spacing comes from tokens instead of ad hoc margins.

| Component | Does | Props |
|---|---|---|
| `Stack` | Vertical column | `gap` (1 to 6, maps to `--space-N`, default 4), `align` |
| `Row` | Horizontal row | `gap` (default 3), `align` (default center), `justify`, `wrap` |
| `Grid` | Responsive equal columns | `minColumn` (px, default 260), `gap` |

`Grid` uses `repeat(auto-fill, minmax(min(<minColumn>px, 100%), 1fr))`, so it wraps without media queries and never overflows a narrow screen.

`Spacer` fills the free space inside a `Row` and pushes what follows to the end.

```tsx
<Row justify="space-between" wrap>
  <Segmented ... />
  <TextInput ... />
</Row>
```

## `Card` and `CardHeader`

A raised surface.

| Prop | Type | Notes |
|---|---|---|
| `padding` | `none` `sm` `md` `lg` | Default `md` |
| `interactive` | boolean | Adds hover and a pointer cursor. Pair with an `onClick`; if the card is the only thing clickable, also give it keyboard access |

`CardHeader` takes `title`, `subtitle` and `actions` and lays them out inside a card.

```tsx
<Card interactive onClick={open}>
  <CardHeader title={deck.title} subtitle={deck.description} />
  <Badge>{deck.total} cards</Badge>
</Card>
```
