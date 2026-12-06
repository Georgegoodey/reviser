import type { ReactNode } from "react";
import "./empty.css";

interface Props {
  title: string;
  description?: ReactNode;
  /** A call to action, usually a Button. */
  action?: ReactNode;
}

/** What to show when a list or page has nothing in it yet. */
export function Empty({ title, description, action }: Props) {
  return (
    <div className="empty">
      <h3>{title}</h3>
      {description && <p>{description}</p>}
      {action}
    </div>
  );
}
