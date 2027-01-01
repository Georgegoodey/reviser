# Components

Generic UI building blocks in `frontend/src/components/`. They know nothing about decks, cards or the API, so any screen can use them. Import from the barrel:

```tsx
import { Page, Section, Card, Button, Badge } from "@/components";
```

## The set

| Group | Components | Doc |
|---|---|---|
| Layout | `Page`, `Breadcrumbs`, `Section`, `Stack`, `Row`, `Grid`, `Spacer`, `Card`, `CardHeader` | [layout](layout.md) |
| Actions and input | `Button`, `ConfirmButton`, `IconToggle`, `Field`, `TextInput`, `Textarea`, `Select`, `Segmented`, `Checkbox`, `Tabs` | [forms](forms.md) |
| Display | `Badge`, `StatStrip`, `DataTable`, `Code`, `RichText`, `Markdown`, `Kbd`, `Empty` | [display](display.md) |
| Feedback and overlays | `Note`, `Spinner`, `ProgressBar`, `Async`, `Modal`, `Disclosure` | [feedback](feedback.md) |

Hooks and helpers that go with them are in [hooks-and-lib](hooks-and-lib.md).

## Conventions

- **One folder per component group**: `Name.tsx`, `name.css`, `index.ts`. The root `components/index.ts` re-exports everything public.
- **Styling uses tokens only** (`var(--accent)`, `var(--space-3)`, and so on, from `styles/tokens.css`). Never write a raw colour in a component, so light and dark themes work everywhere. Class names are prefixed by component (`.btn-primary`, `.card-header`) to avoid clashes, since the CSS is global.
- **Props mirror the HTML element**: components that wrap an element accept its normal attributes (`className`, `onClick`, `aria-*`) and pass them on.
- **Controlled by the parent**: inputs, tabs, segmented controls and modals hold no state of their own. They take `value` and `onChange`, or `open` and `onClose`.
- **Accessible by default**: real `<button>`, `<label>`, `<dialog>` and `<details>` elements; ARIA only where HTML has no equivalent (`role="tablist"`, `role="progressbar"`). Errors use `role="alert"`.
- **No feature knowledge**: if a component needs to know what a "card" or "deck" is, it belongs in `features/<name>/` instead.

## Adding a component

1. Create `components/<Name>/` with `Name.tsx`, `name.css` and `index.ts`.
2. Take colours and spacing from tokens, and write generic prop names (`tone`, `size`, `variant`).
3. Export it from `components/index.ts`.
4. Add a section to the matching doc here: what it is for, a props table, and a short example.
5. Check both themes (the Dark button in the header) and keyboard use.
