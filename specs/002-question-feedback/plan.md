# Implementation plan: Question feedback

Implements [spec.md](spec.md). Work order is in [tasks.md](tasks.md). The project principles in [001's plan](../001-test-topics/plan.md) still apply.

## Starting point

- Branch `gg-feedback` starts from `gg-test-topics`, which is not merged yet. Merge that one first.
- The answer shows in two places, both in `frontend/src/features/quiz/QuizRunPage.tsx`: `Runner` (during a test) and `Results` (after it).
- There is no icon library. Tooltips elsewhere in the app are plain `title` attributes.
- Newest migration: `0027`.

## Decisions

| Decision | Choice | Why, and what was rejected |
| --- | --- | --- |
| What a flag belongs to | The question | It describes the question, so it should not be asked again in each test. Storing it per answer would need rules for merging several opinions |
| Storage | A list on the question's row | One query loads a question with its flags, and one user with four flags needs no more. A separate table was rejected: it would add dates, notes and several users, which nobody has asked for |
| API | Set or remove one flag at a time | Two quick clicks on different icons cannot overwrite each other, as they could if the whole set were sent |
| Icons | `@phosphor-icons/react`, duotone | MIT licence, supports React 18 and 19, and only the icons used are bundled. Hand-copied SVGs would avoid the dependency but have to be maintained |
| Tooltip | The `title` attribute | Already used in the app, and needs no code or layout space. It does not show on touch or keyboard focus, which is accepted |
| Seeing the feedback | A script and a skill, no page in the app | Changing a question means writing a migration, so the list is needed there |
| Number keys | None for feedback | 1 to 4 already pick an answer, so a late key press could flag a question by mistake |

## Data

Migration `0028_question_feedback` adds one column to `mc_questions`:

```sql
feedback text[] not null default '{}'
  check (feedback <@ array['too_hard', 'too_easy', 'irrelevant', 'bad_wording'])
  check (not feedback @> array['too_hard', 'too_easy'])
```

Downgrade drops the column. Nothing else changes.

## API

| Endpoint | Does |
| --- | --- |
| `PUT /api/questions/{id}/feedback/{kind}` | Sets the flag. Setting `too_hard` removes `too_easy`, and the reverse, in one update. Repeating it changes nothing. Returns the question's flags; 404 for an unknown question, 422 for an unknown kind |
| `DELETE /api/questions/{id}/feedback/{kind}` | Removes the flag, if set. Returns the question's flags |

`AnswerDetail` gains `feedback`, a list of the question's flags. It is sent only once the question is answered, like the rest of that object.

New files: `backend/app/api/feedback.py`, `backend/app/services/feedback.py`.

## Frontend

- **`components/IconToggle/`** (generic): an icon button that stays selected. Props: `icon`, `label`, `pressed`, `onToggle`. The label is both the `title` and the `aria-label`. 44 pixel button, 24 pixel icon, outlined. Selected: filled with the accent colour, and `aria-pressed`.
- **`features/quiz/QuestionFeedback.tsx`**: the row of four. Used by `Runner` and `Results`, below `SourceLink`.
- **Saving**: a button changes once the save succeeds, and an error shows if it fails. One save runs at a time per question. Every cached test that contains the question is updated, since tests are cached without expiry.
- **Enter key**: `useHotkeys` ignores Enter while a button has focus, so a mouse click on an icon would stop Enter from opening the next question and make it undo the flag instead. `IconToggle` therefore does not take focus on a mouse click. Keyboard focus is unaffected.

## Icons

All from [Phosphor](https://phosphoricons.com), duotone.

| Label | Icon |
| --- | --- |
| Too hard | `CaretDoubleDownIcon` |
| Too easy | `CaretDoubleUpIcon` |
| Seems irrelevant | `ProhibitIcon` |
| Bad wording | `PencilLineIcon` |

## Skill

`skills/question-feedback/`: plain Markdown for a person or any coding assistant, like `add-questions`. `scripts/list_flagged.py` prints the flagged questions and changes nothing. The skill then covers judging each flag, agreeing the changes, the migration, and feeding repeated faults back into `add-questions`.

## Checks

- **Backend** (`backend/tests/test_feedback.py`): set, repeat, remove, swap hard and easy, combine with the others, unknown question and kind, the database refusing both hard and easy, flags hidden before answering, flags carried into a later test, scores unchanged.
- **Migration**: up, down and up on a copy of the database, `alembic check`, and existing tables identical before and after.
- **Frontend**: type-check and production build.
- **In the browser**, both themes and a 375 pixel wide screen: every acceptance scenario, with mouse, keyboard and touch. Use a separate database, so that no test answers or flags land in the real history.

## Risks

| Risk | Handling |
| --- | --- |
| "Seems irrelevant" has no icon that everyone would recognise | The tooltip carries the meaning |
| The row distracts from the explanation | One row below the source link, no labels and no prompt to use it |
| Flags go stale once a question is fixed | FR-006: the fixing migration removes them |
