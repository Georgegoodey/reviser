import type { HTMLAttributes } from "react";
import { cx } from "@/lib";
import "./badge.css";

export type Tone = "neutral" | "accent" | "ok" | "warn" | "danger" | "info";

interface Props extends HTMLAttributes<HTMLSpanElement> {
  tone?: Tone;
}

/** A small label for a status, count or tag. */
export function Badge({ tone = "neutral", className, ...rest }: Props) {
  return <span className={cx("badge", `badge-${tone}`, className)} {...rest} />;
}
