import { Bar, BarChart, CartesianGrid, Cell, ResponsiveContainer, Tooltip, XAxis, YAxis } from "recharts";
import { plural, type TopicFailures } from "@/lib";
import { axisTick, color, DIFFICULTIES, MIN_ANSWERS } from "./chartTheme";
import { ChartTip } from "./ChartTip";

interface Row {
  name: string;
  rate: number;
  answered: number;
  wrong: number;
}

/** Failure rate for easy, medium and hard questions across the chosen topics: do the hard ones really fail more? */
export function DifficultyChart({ topics }: { topics: TopicFailures[] }) {
  const rows: Row[] = DIFFICULTIES.map((d) => {
    const answered = topics.reduce((n, t) => n + t.by_difficulty[d].answered, 0);
    const wrong = topics.reduce((n, t) => n + t.by_difficulty[d].wrong, 0);
    return { name: d[0].toUpperCase() + d.slice(1), answered, wrong, rate: answered ? Math.round((100 * wrong) / answered) : 0 };
  });

  return (
    <div role="img" aria-label={`Failure rate by difficulty: ${rows.map((r) => `${r.name} ${r.rate}%`).join(", ")}.`}>
      <ResponsiveContainer width="100%" height={250}>
        <BarChart data={rows} margin={{ top: 12, right: 12, bottom: 4, left: 0 }}>
          <CartesianGrid vertical={false} stroke={color.grid} strokeOpacity={0.3} strokeDasharray="4 4" />
          <XAxis dataKey="name" tick={{ ...axisTick, fill: color.text }} stroke={color.grid} />
          <YAxis domain={[0, 100]} ticks={[0, 25, 50, 75, 100]} tickFormatter={(v: number) => `${v}%`} tick={axisTick} stroke={color.grid} width={44} />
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
          <Bar dataKey="rate" radius={[4, 4, 0, 0]} label={{ position: "top", fill: color.muted, fontSize: 12, formatter: (v: unknown) => `${v}%` }}>
            {rows.map((r) => (
              <Cell key={r.name} fill={color.wrong} fillOpacity={r.answered < MIN_ANSWERS ? 0.4 : 1} />
            ))}
          </Bar>
        </BarChart>
      </ResponsiveContainer>
    </div>
  );
}
