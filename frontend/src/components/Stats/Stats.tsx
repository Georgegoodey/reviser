import type { ReactNode } from "react";
import "./stats.css";

export interface Stat {
  label: string;
  value: ReactNode;
  /** Small text under the value. */
  hint?: string;
}

/** A row of headline numbers. */
export function StatStrip({ stats }: { stats: Stat[] }) {
  return (
    <dl className="stat-strip">
      {stats.map((s) => (
        <div key={s.label} className="stat">
          <dt>{s.label}</dt>
          <dd>{s.value}</dd>
          {s.hint && <p>{s.hint}</p>}
        </div>
      ))}
    </dl>
  );
}
