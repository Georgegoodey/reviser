# Insights

Route `/insights`. Code: `frontend/src/features/insights/`, API `GET /api/stats/failures`, service `backend/app/services/analytics.py`.

The page shows which topics, difficulty levels and questions are answered wrongly, from every quiz answer ever given. Nothing extra is stored: a wrong answer is a `quiz_answers` row whose picked choice has `is_correct = false`, so the numbers are always built from the history.

## What it shows

| Item | Meaning |
|---|---|
| Headline numbers | Answers, wrong answers, the weakest topic (needs 5 answers in the topic) and how many topics have been tried |
| Failure rate by topic | A bar per answered topic: the share of its answers that were wrong, with `wrong/answered` at the end of each bar. Worst first. Click a bar to filter the questions table to that topic |
| By difficulty | The same rate for easy, medium and hard questions across all topics |
| Topic by difficulty | A heatmap: topics down the side, difficulty across. Green means every answer was right, and the redder a cell the more were wrong. Each cell also prints the percentage and the count, so colour is never the only signal |
| Most-missed questions | Questions answered wrongly at least once, most wrong answers first. Each shows the wrong choice picked most often and a link to its source. A dropdown filters by topic |
| Not tried yet | Topics with no answers, listed under the table |

## Few answers

A failure rate over one or two answers says very little: one wrong answer is 100%. Topics with fewer than 5 answers (`MIN_ANSWERS` in `chartTheme.ts`) are drawn as lighter bars, listed after the topics with enough answers, and left out of the "weakest topic" figure. The tooltip says "Few answers so far".

## API

`GET /api/stats/failures` returns:

- `answered`, `wrong`: totals.
- `topics`: every topic (including untried ones) with `answered`, `wrong`, `failure_percent` (null before any answer) and `by_difficulty`, which always has `easy`, `medium` and `hard`, each with `answered` and `wrong`.
- `questions`: questions with at least one wrong answer, most wrong first (then highest failure rate), up to 500. Each has `answered`, `wrong`, `failure_percent`, `most_picked_wrong` and `most_picked_wrong_times`, plus the topic, difficulty, wording and source.

The service runs three grouped queries (per topic and difficulty, per question, and the most-picked wrong choice for the returned questions), so the cost does not grow with the number of answers. Tests are in `backend/tests/test_failures.py`.

## Charts

Charts use [Recharts](https://recharts.org). Their colours are theme tokens (`var(--danger)`, `var(--text-muted)` and so on, in `chartTheme.ts`), so they follow the light and dark themes without extra code. Recharts has no heatmap, so that one is a plain table coloured with `color-mix()` from the tokens. Each chart has an `aria-label` that states its main result.

The `failures` query key sits under `stats`, so answering a question refreshes the page's data too.
