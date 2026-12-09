import type { ReactNode } from "react";

interface Props<T> {
  active?: boolean;
  /** Recharts passes the hovered bar's row as `payload[0].payload`. */
  payload?: readonly { payload?: unknown }[];
  render: (row: T) => ReactNode;
}

/** The box shown when hovering a bar. */
export function ChartTip<T>({ active, payload, render }: Props<T>) {
  const row = payload?.[0]?.payload as T | undefined;
  if (!active || row === undefined) return null;
  return <div className="chart-tip">{render(row)}</div>;
}
