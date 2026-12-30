# Hooks and helpers

Code: `frontend/src/hooks/`, `frontend/src/lib/`.

## Hooks (`@/hooks`)

| Hook | Does |
|---|---|
| `useStoredState(key, fallback, isValid)` | `useState` that survives reloads in localStorage. The saved string is used only if the `isValid` type guard accepts it; otherwise `fallback()` is used. The guard also narrows the type |
| `useStats()`, `useFailures()` | The headline numbers and the failure report, shared by Test, Study and Insights so they load once |
| `useTheme()` | Returns `{ theme, toggle }`. The choice is remembered, starts from the system setting, and is applied as `data-theme` on `<html>` |
| `useHotkeys(map, enabled?)` | Runs handlers for keys, for example `{ " ": reveal, "1": again }`. Ignored while typing in a field or holding Ctrl, Alt or Cmd. The map can change every render |
| `useDebounced(value, delay?)` | The value after it has stopped changing for `delay` ms (default 250). Use for search boxes |
| `useMediaQuery(query)` | Whether a CSS media query matches, live. `MOBILE_QUERY` is `(max-width: 720px)` |

## Helpers (`@/lib`)

| Name | Does |
|---|---|
| `request<T>(url, init?)` | The one fetch wrapper. A non-2xx response throws an `Error` whose message is the server's `detail` (or the status text). A 204 returns `undefined` |
| `jsonInit(method, body?)` | A `RequestInit` for a JSON request |
| `cx(...)` | Joins class names, skipping falsy values: `cx("a", on && "b")` |
| `formatDue(iso)` | "due now", "later today", "tomorrow", "in 5 days", or a date |
| `plural(n, one, many?)` | `plural(2, "card")` gives "2 cards" |
| `topicLabel(topic)` | A topic title without its innermost heading as a prefix, capitalised: for places that already show the heading |
| `groupsUnder(topics, path)`, `total(name, topics)` | The headings and topics directly under a path, each with its totals, and the totals of any topics |
| `isUnder(topic, path)` | Whether a topic sits under the headings in `path` |
| `accuracy(tally)` | The percentage answered right, or null before any answer |
| `scoreColor(percent)` | The colour of a score: red at 40% and below, amber at 65%, green at 90% and above, blended between. The only place scores get a colour |
| `weakestFirst(items)`, `weakest(items)` | Topics or groups with the lowest accuracy first, and those answered often enough to act on |
| `storage.get / set` | localStorage that never throws (private mode, quota) |
| `types.ts` | The API's shapes: `Card`, `Deck`, `Stats`, `Grade` and so on. Keep in step with `backend/app/schemas.py` |

## Theme tokens (`styles/tokens.css`)

Colours (`--bg`, `--surface`, `--surface-2`, `--border`, `--text`, `--text-muted`, `--accent`, `--ok`, `--warn`, `--danger`, `--info`, each with a `-soft` variant where useful), spacing (`--space-1` to `--space-6`), border width (`--bw`, 2px: every outline in the app uses it, so one value thickens or thins them all), radius and fonts. There is a block for `[data-theme="light"]` ("Paper and espresso": near-white paper, dark-brown ink and borders, an espresso accent) and one for `[data-theme="dark"]` ("Espresso": coffee-brown greys, a light-brown border and a cream accent); components use the names only. To restyle the app, change the values here.
