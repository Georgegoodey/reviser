import { useState } from "react";
import { Bar, BarChart, CartesianGrid, Cell, LabelList, ReferenceLine, ResponsiveContainer, Tooltip, XAxis, YAxis } from "recharts";
import { accuracy, MIN_ANSWERS, scoreColor, weakestFirst, type TopicGroup } from "@/lib";
import { axisTick, color } from "./chartTheme";
import { ChartTip } from "./ChartTip";

type Row = TopicGroup & { rate: number; draw: number };

const ROW_HEIGHT = 40;
/** Below this chart width, in pixels, names wrap sooner and the counts are left to the tooltip and the table. */
const NARROW = 420;

interface Props {
  groups: TopicGroup[];
  /** The accuracy of everything listed, drawn as a line to compare with. */
  average: number;
  /** The slug of the picked topic, if any. */
  selected?: string;
  onPick: (group: TopicGroup) => void;
}

/** One bar per heading or topic: the share of answers that were right, weakest first. Clicking a bar opens it. */
export function GroupChart({ groups, average, selected, onPick }: Props) {
  const [narrow, setNarrow] = useState(false);
  const rows: Row[] = weakestFirst(groups).map((g) => {
    const rate = accuracy(g) ?? 0;
    return { ...g, rate, draw: Math.max(rate, 1.5) };      // a group with no right answers still gets a stub, so its label shows
  });

  return (
    <div role="img" aria-label={`Accuracy, weakest first: ${rows.map((r) => `${r.name} ${r.rate}%`).join(", ")}.`}>
      <ResponsiveContainer width="100%" height={rows.length * ROW_HEIGHT + 56} onResize={(width) => setNarrow(width < NARROW)}>
        <BarChart data={rows} layout="vertical" margin={{ top: 24, right: narrow ? 44 : 88, bottom: 4, left: 0 }} barCategoryGap={7}>
          <CartesianGrid horizontal={false} stroke={color.grid} strokeOpacity={0.3} strokeDasharray="4 4" />
          <XAxis type="number" domain={[0, 100]} ticks={narrow ? [0, 50, 100] : [0, 25, 50, 75, 100]} tickFormatter={(v: number) => `${v}%`} tick={axisTick} stroke={color.grid} />
          <YAxis type="category" dataKey="name" width="auto" tick={{ ...axisTick, fill: color.text, fontSize: 13, width: narrow ? 104 : 190 }} stroke={color.grid} interval={0} />
          <Tooltip
            cursor={{ fill: "var(--accent-soft)", opacity: 0.5 }}
            content={(p) => (
              <ChartTip<Row>
                {...p}
                render={(r) => (
                  <>
                    <strong>{r.name}</strong>
                    <span>{r.rate}% ({r.answered - r.wrong}/{r.answered})</span>
                    {!r.slug && <span>Topics tried: {r.tried} of {r.topics}</span>}
                    {r.answered < MIN_ANSWERS && <span className="chart-tip-warn">Fewer than {MIN_ANSWERS} answers</span>}
                  </>
                )}
              />
            )}
          />
          {rows.length > 1 && <ReferenceLine x={average} stroke={color.text} strokeWidth={2} strokeDasharray="3 4" label={{ value: `Overall ${average}%`, position: "top", fill: color.muted, fontSize: 12 }} />}
          <Bar dataKey="draw" radius={[0, 4, 4, 0]} cursor="pointer" onClick={(row) => onPick(row as unknown as Row)}>
            {rows.map((r) => (
              <Cell
                key={r.name}
                fill={scoreColor(r.rate)}
                stroke={r.slug && r.slug === selected ? color.text : "none"}
                strokeWidth={2}
              />
            ))}
            <LabelList dataKey="rate" content={(p) => <BarEnd {...p} rows={rows} counts={!narrow} />} />
          </Bar>
        </BarChart>
      </ResponsiveContainer>
    </div>
  );
}

/** "44% (7/16)" to the right of the plot: the accuracy, and the right answers over all answers. All in one column, so the bars and the overall line never run into them. */
function BarEnd({ x, y, width, height, index, rows, counts }: { x?: number | string; y?: number | string; width?: number | string; height?: number | string; index?: number; rows: Row[]; counts: boolean }) {
  const r = rows[index ?? 0];
  if (!r) return null;
  const end = Number(x) + (Number(width) * 100) / r.draw;      // where a bar of 100% would stop
  return (
    <text x={end + 10} y={Number(y) + Number(height) / 2} dominantBaseline="central" fill={color.muted} fontSize={12}>
      <tspan fill={color.text} fontWeight={600}>{r.rate}%</tspan>{counts && ` (${r.answered - r.wrong}/${r.answered})`}
    </text>
  );
}
