import type { ReactNode } from "react";
import "./disclosure.css";

interface Props {
  summary: ReactNode;
  children: ReactNode;
  defaultOpen?: boolean;
}

/** Content the reader can open and close, on the native <details> element. */
export function Disclosure({ summary, children, defaultOpen }: Props) {
  return (
    <details className="disclosure" open={defaultOpen}>
      <summary>{summary}</summary>
      <div className="disclosure-body">{children}</div>
    </details>
  );
}
