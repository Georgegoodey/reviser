# Reviser docs

Write a doc for every major feature or component you add, in the matching folder, and link it here.

## Start here

- [Architecture](architecture.md): the layers, the data model and the main decisions
- [Development](development.md): run, test and extend the project
- [Best practices](best-practices.md): where the code follows good practice, and where it does not yet

## Features (`docs/features/`)

| Doc | What it covers |
|---|---|
| [Dashboard](features/dashboard.md) | The Today page: counts, streak, quiz numbers, deck progress |
| [Decks](features/decks.md) | Listing, creating and browsing decks and flashcards |
| [Study](features/study.md) | The flashcard session: reveal, grade, keyboard shortcuts |
| [Quiz](features/quiz.md) | Multiple choice: topics, taking a quiz, results, history |
| [Insights](features/insights.md) | Which topics, difficulties and questions are answered wrongly, as charts |
| [Spaced repetition](features/spaced-repetition.md) | How a flashcard's next review time is worked out |
| [Question bank](features/question-bank.md) | The SQL question rows, the flashcard files, and how sources are checked |

## Components (`docs/components/`)

| Doc | Components |
|---|---|
| [Overview](components/README.md) | How components are organised, the full list, and conventions |
| [Layout](components/layout.md) | `Page`, `Section`, `Stack`, `Row`, `Grid`, `Spacer`, `Card`, `CardHeader` |
| [Forms and actions](components/forms.md) | `Button`, `ConfirmButton`, `Field`, `TextInput`, `Textarea`, `Select`, `Segmented`, `Checkbox`, `Tabs` |
| [Display](components/display.md) | `Badge`, `StatStrip`, `DataTable`, `Code`, `RichText`, `Kbd`, `Empty` |
| [Feedback and overlays](components/feedback.md) | `Note`, `Spinner`, `ProgressBar`, `Async`, `Modal`, `Disclosure` |
| [Hooks and helpers](components/hooks-and-lib.md) | `useStoredState`, `useTheme`, `useHotkeys`, `useDebounced`, `useMediaQuery`, `request`, `cx` |
