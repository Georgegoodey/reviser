# Insights

Route `/insights`. Code: `frontend/src/features/insights/`, API `GET /api/stats/failures`, service `backend/app/services/analytics.py`.

The page shows how many answers were right for each subject, topic and difficulty level, and which questions are answered wrongly, from every test answer ever given. Nothing extra is stored: a wrong answer is a `quiz_answers` row whose picked choice has `is_correct = false`, so the numbers are always built from the history.

## What it shows

The page shows one level of headings at a time. It opens on all subjects; click one to see what is inside it, down to single topics. The breadcrumbs at the top go back up. The level and the picked topic are in the address (`?in=Programming&in=Python&topic=...`), so Back and bookmarks work.

| Item | Meaning |
|---|---|
| Headline numbers | For this level: the accuracy (the share of answers that were right), the weakest subject (when there are several), the weakest topic, and how many topics have been tried |
| Accuracy | A bar for each heading or topic at this level, weakest first, with the percentage and `right/answered` beside it. The dashed line is the accuracy of the whole level. Click a heading to open it, or a topic to list only its questions |
| Difficulty and coverage | The same rows with easy, medium and hard apart, how many topics have been tried, and a total row. Cells use the score colours below. Each cell also prints the percentage and the count, so colour is never the only signal. Untried rows come last |
| Most-missed questions | Questions at this level answered wrongly at least once, most wrong answers first, with how often they were answered right, the wrong choice picked most often and a link to the source. The first 10, then "Show all" |

A heading's accuracy is its right answers over all its answers, so a topic answered often counts for more than one tried once. A heading that holds a single topic is shown as that topic. The grouping is done in the browser by `groupsUnder` in `frontend/src/lib/topics.ts`.

## Score colours

Every colour that stands for a score comes from `scoreColor(percent)` in `frontend/src/lib/scoreColor.ts`: red at 40% and below, amber at 65%, green at 90% and above, and a smooth blend between. Bars, table cells and the score badges here and on the Test pages all use it. The shades are the `--score-*` tokens.

## Few answers

An accuracy over one or two answers says very little: one wrong answer is 0%. Headings and topics with fewer than 5 answers (`MIN_ANSWERS` in the same file) are listed after the rest and left out of the "weakest" figures. The tooltip says "Fewer than 5 answers".

## API

The API counts wrong answers. The page turns them into accuracy with `accuracy` in `frontend/src/lib/topics.ts`.

`GET /api/stats/failures` returns:

- `answered`, `wrong`: totals.
- `topics`: every topic (including untried ones) with `answered`, `wrong`, `failure_percent` (null before any answer) and `by_difficulty`, which always has `easy`, `medium` and `hard`, each with `answered` and `wrong`.
- `questions`: questions with at least one wrong answer, most wrong first (then highest failure rate), up to 500. Each has `answered`, `wrong`, `failure_percent`, `most_picked_wrong` and `most_picked_wrong_times`, plus the topic, difficulty, wording and source.

The service runs three grouped queries (per topic and difficulty, per question, and the most-picked wrong choice for the returned questions), so the cost does not grow with the number of answers. Tests are in `backend/tests/test_failures.py`.

## Charts

Charts use [Recharts](https://recharts.org). Their colours are theme tokens (`var(--text)`, `var(--text-muted)` and so on, in `chartTheme.ts`, and `scoreColor` for the bars), so they follow the light and dark themes without extra code. Recharts has no heatmap, so that one is a plain table coloured with `color-mix()` from the tokens. Each chart has an `aria-label` that states its main result.

The `failures` query key sits under `stats`, so answering a question refreshes the page's data too.
