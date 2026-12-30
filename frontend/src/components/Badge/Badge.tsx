import type { HTMLAttributes } from "react";
import { cx, scoreColor } from "@/lib";
import "./badge.css";

export type Tone = "neutral" | "accent" | "ok" | "warn" | "danger" | "info";

interface Props extends HTMLAttributes<HTMLSpanElement> {
  tone?: Tone;
  /** A percentage: colours the badge on the score scale instead of by tone. */
  score?: number;
}

/** A small label for a status, count or tag. */
export function Badge({ tone = "neutral", score, className, style, ...rest }: Props) {
  const scored = score !== undefined;
  return <span className={cx("badge", scored ? "badge-score" : `badge-${tone}`, className)} style={scored ? { background: scoreColor(score), ...style } : style} {...rest} />;
}
