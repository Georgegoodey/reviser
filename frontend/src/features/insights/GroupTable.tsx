import { accuracy, cx, DIFFICULTIES, scoreColor, weakestFirst, type DifficultyTally, type TopicGroup } from "@/lib";

function Cell({ tally }: { tally: DifficultyTally }) {
  if (tally.answered === 0) return <td className="heat-cell heat-none" aria-label="Not answered yet">-</td>;
  return (
    <td className="heat-cell" style={{ background: scoreColor(accuracy(tally) ?? 0) }}>
      <strong>{accuracy(tally)}%</strong>
      <span>{tally.answered - tally.wrong}/{tally.answered}</span>
    </td>
  );
}

/** How many of a group's topics have been tried, as a bar and a count. */
function Coverage({ group }: { group: TopicGroup }) {
  return (
    <td className="coverage">
      <span>{group.tried} of {group.topics}</span>
      <span className="coverage-track" aria-hidden><span style={{ width: `${(100 * group.tried) / group.topics}%` }} /></span>
    </td>
  );
}

interface Props {
  groups: TopicGroup[];
  /** The totals of everything listed, shown as the last row. */
  overall: TopicGroup;
  selected?: string;
  onPick: (group: TopicGroup) => void;
}

/** Headings or topics down the side, easy / medium / hard across: shows whether all of it is weak or only the hard questions, and how much has been tried. */
export function GroupTable({ groups, overall, selected, onPick }: Props) {
  const rows = [...weakestFirst(groups), ...groups.filter((g) => g.answered === 0)];
  const showCoverage = groups.some((g) => !g.slug);
  return (
    <div className="heat-wrap">
      <table className="heat">
        <thead>
          <tr>
            <th scope="col">{showCoverage ? "Subject" : "Topic"}</th>
            {DIFFICULTIES.map((d) => <th key={d} scope="col">{d[0].toUpperCase() + d.slice(1)}</th>)}
            {showCoverage && <th scope="col">Topics tried</th>}
          </tr>
        </thead>
        <tbody>
          {rows.map((g) => (
            <tr key={g.slug ?? g.name} className={cx(g.slug !== undefined && g.slug === selected && "heat-selected")}>
              <th scope="row">
                {g.answered > 0 || !g.slug
                  ? <button type="button" className="heat-name" aria-pressed={g.slug ? g.slug === selected : undefined} onClick={() => onPick(g)}>{g.name}{!g.slug && <span aria-hidden>{" \u203a"}</span>}</button>
                  : <span className="heat-untried">{g.name}</span>}
              </th>
              {DIFFICULTIES.map((d) => <Cell key={d} tally={g.by_difficulty[d]} />)}
              {showCoverage && <Coverage group={g} />}
            </tr>
          ))}
        </tbody>
        <tfoot>
          <tr>
            <th scope="row">{overall.name}</th>
            {DIFFICULTIES.map((d) => <Cell key={d} tally={overall.by_difficulty[d]} />)}
            {showCoverage && <Coverage group={overall} />}
          </tr>
        </tfoot>
      </table>
    </div>
  );
}
