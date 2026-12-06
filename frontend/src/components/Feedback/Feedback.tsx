import type { ReactNode } from "react";
import "./feedback.css";

/** A spinning indicator. `label` is read by screen readers. */
export function Spinner({ label = "Loading" }: { label?: string }) {
  return (
    <span className="spinner" role="status">
      <span className="spinner-ring" aria-hidden />
      <span className="sr-only">{label}</span>
    </span>
  );
}

interface ProgressProps {
  value: number;
  max: number;
  /** Text for screen readers and the optional caption. */
  label: string;
  showCaption?: boolean;
}

/** A bar showing how far through something you are. */
export function ProgressBar({ value, max, label, showCaption }: ProgressProps) {
  const pct = max > 0 ? Math.min(100, Math.round((value / max) * 100)) : 0;
  return (
    <div className="progress">
      <div className="progress-track" role="progressbar" aria-label={label} aria-valuemin={0} aria-valuemax={max} aria-valuenow={value}>
        <div className="progress-fill" style={{ width: `${pct}%` }} />
      </div>
      {showCaption && (
        <span className="progress-caption">
          {value} of {max}
        </span>
      )}
    </div>
  );
}

/** Shows a spinner while `loading`, an error note if `error`, and the children otherwise. */
export function Async({ loading, error, children }: { loading: boolean; error: Error | null; children: ReactNode }) {
  if (loading) return <Spinner />;
  if (error) return <div className="async-error" role="alert">{error.message}</div>;
  return <>{children}</>;
}
