import type { ReactNode } from "react";
import { cx } from "@/lib";
import "./note.css";

interface Props {
  tone?: "info" | "ok" | "warn" | "danger";
  title?: string;
  children: ReactNode;
}

/** An inline message: information, success, a warning or an error. Errors are announced to screen readers. */
export function Note({ tone = "info", title, children }: Props) {
  return (
    <div className={cx("note", `note-${tone}`)} role={tone === "danger" ? "alert" : "note"}>
      {title && <strong>{title}</strong>}
      <div>{children}</div>
    </div>
  );
}
