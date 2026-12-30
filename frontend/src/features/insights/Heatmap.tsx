import { topicLabel, type DifficultyTally, type TopicFailures } from "@/lib";
import { DIFFICULTIES, rankTopics } from "./chartTheme";

/** A cell's background: green when every answer was right, otherwise redder the more were wrong (capped, so the text stays readable). */
function cellStyle(t: DifficultyTally) {
  if (t.answered === 0) return undefined;
  if (t.wrong === 0) return { background: "var(--ok-soft)" };
  const share = Math.max(12, Math.round((t.wrong / t.answered) * 50));
  return { background: `color-mix(in srgb, var(--danger) ${share}%, var(--surface-2))` };
}

function Cell({ tally }: { tally: DifficultyTally }) {
  if (tally.answered === 0) return <td className="heat-cell heat-none" aria-label="Not answered yet">-</td>;
  const rate = Math.round((100 * tally.wrong) / tally.answered);
  return (
    <td className="heat-cell" style={cellStyle(tally)} title={`${tally.wrong} wrong of ${tally.answered}`}>
      <strong>{rate}%</strong>
      <span>{tally.wrong}/{tally.answered}</span>
    </td>
  );
}

/** Topics down the side, easy / medium / hard across the top: shows whether a whole topic is weak or only its hard questions. */
export function Heatmap({ topics }: { topics: TopicFailures[] }) {
  const rows = rankTopics(topics);
  return (
    <div className="heat-wrap">
      <table className="heat">
        <thead>
          <tr>
            <th scope="col">Topic</th>
            {DIFFICULTIES.map((d) => <th key={d} scope="col">{d[0].toUpperCase() + d.slice(1)}</th>)}
          </tr>
        </thead>
        <tbody>
          {rows.map((t) => (
            <tr key={t.slug}>
              <th scope="row" title={t.title}>{topicLabel(t.title, t.category)}</th>
              {DIFFICULTIES.map((d) => <Cell key={d} tally={t.by_difficulty[d]} />)}
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
