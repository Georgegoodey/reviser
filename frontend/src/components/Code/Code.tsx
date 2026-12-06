import type { HTMLAttributes } from "react";
import { cx } from "@/lib";
import "./code.css";

/** Inline code, or a scrollable block with `block`. */
export function Code({ block, className, ...rest }: HTMLAttributes<HTMLElement> & { block?: boolean }) {
  return block ? <pre className={cx("code-block", className)}><code {...rest} /></pre> : <code className={cx("code-inline", className)} {...rest} />;
}

/** A keyboard key, for shortcut hints. */
export function Kbd(props: HTMLAttributes<HTMLElement>) {
  return <kbd className="kbd" {...props} />;
}
