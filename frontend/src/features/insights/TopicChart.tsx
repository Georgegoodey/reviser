import { Bar, BarChart, CartesianGrid, Cell, LabelList, ResponsiveContainer, Tooltip, XAxis, YAxis } from "recharts";
import { plural, topicLabel, type TopicFailures } from "@/lib";
import { axisTick, color, MIN_ANSWERS, rankTopics } from "./chartTheme";
import { ChartTip } from "./ChartTip";

interface Row {
  slug: string;
  name: string;
  rate: number;
  draw: number;
  answered: number;
  wrong: number;
}

const ROW_HEIGHT = 36;

/** One bar per topic that has been answered: the share of answers that were wrong, worst first (topics with few answers come after the rest). Clicking a bar picks that topic. */
export function TopicChart({ topics, selected, onPick }: { topics: TopicFailures[]; selected: string; onPick: (slug: string) => void }) {
  const rows: Row[] = rankTopics(topics).map((t) => ({
    slug: t.slug,
    name: topicLabel(t.title, t.category),
    rate: t.failure_percent ?? 0,
    draw: Math.max(t.failure_percent ?? 0, 1.5),      // a topic with no wrong answers still gets a stub, so its label shows
    answered: t.answered,
    wrong: t.wrong,
  }));

  return (
    <div role="img" aria-label={`Failure rate by topic. Worst: ${rows.slice(0, 3).map((r) => `${r.name} ${r.rate}%`).join(", ")}.`}>
      <ResponsiveContainer width="100%" height={rows.length * ROW_HEIGHT + 36}>
        <BarChart data={rows} layout="vertical" margin={{ top: 4, right: 64, bottom: 4, left: 8 }} barCategoryGap={6}>
          <CartesianGrid horizontal={false} stroke={color.grid} strokeOpacity={0.3} strokeDasharray="4 4" />
          <XAxis type="number" domain={[0, 100]} ticks={[0, 25, 50, 75, 100]} tickFormatter={(v: number) => `${v}%`} tick={axisTick} stroke={color.grid} />
          <YAxis type="category" dataKey="name" width={250} tick={{ ...axisTick, fill: color.text }} stroke={color.grid} interval={0} />
          <Tooltip
            cursor={{ fill: "var(--accent-soft)", opacity: 0.5 }}
            content={(p) => (
              <ChartTip<Row>
                {...p}
                render={(r) => (
                  <>
                    <strong>{r.name}</strong>
                    <span>{r.rate}% wrong: {r.wrong} of {plural(r.answered, "answer")}</span>
                    {r.answered < MIN_ANSWERS && <span className="chart-tip-warn">Few answers so far</span>}
                  </>
                )}
              />
            )}
          />
          <Bar dataKey="draw" radius={[0, 4, 4, 0]} cursor="pointer" onClick={(row) => onPick((row as unknown as Row).slug)}>
            {rows.map((r) => (
              <Cell
                key={r.slug}
                fill={color.wrong}
                fillOpacity={r.answered < MIN_ANSWERS ? 0.4 : 1}
                stroke={r.slug === selected ? color.text : "none"}
                strokeWidth={2}
              />
            ))}
            <LabelList dataKey="wrong" content={(p) => <BarEnd {...p} rows={rows} />} />
          </Bar>
        </BarChart>
      </ResponsiveContainer>
    </div>
  );
}

/** "5/10" at the end of a bar: wrong answers over all answers, so the sample size is always visible. */
function BarEnd({ x, y, width, height, index, rows }: { x?: number | string; y?: number | string; width?: number | string; height?: number | string; index?: number; rows: Row[] }) {
  const r = rows[index ?? 0];
  if (!r) return null;
  return (
    <text x={Number(x) + Number(width) + 6} y={Number(y) + Number(height) / 2} dominantBaseline="central" fill={color.muted} fontSize={12}>
      {r.wrong}/{r.answered}
    </text>
  );
}
