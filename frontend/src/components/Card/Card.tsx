import type { HTMLAttributes, ReactNode } from "react";
import { cx } from "@/lib";
import "./card.css";

interface CardProps extends HTMLAttributes<HTMLDivElement> {
  /** Inner spacing. */
  padding?: "none" | "sm" | "md" | "lg";
  /** Hover and focus styling, for a card that is clickable. */
  interactive?: boolean;
}

/** A raised surface that groups related content. */
export function Card({ padding = "md", interactive, className, ...rest }: CardProps) {
  return <div className={cx("card", `card-pad-${padding}`, interactive && "card-interactive", className)} {...rest} />;
}

interface CardHeaderProps {
  title: ReactNode;
  subtitle?: ReactNode;
  /** Buttons or badges aligned to the right. */
  actions?: ReactNode;
}

export function CardHeader({ title, subtitle, actions }: CardHeaderProps) {
  return (
    <div className="card-header">
      <div className="card-header-text">
        <h3>{title}</h3>
        {subtitle && <p className="card-subtitle">{subtitle}</p>}
      </div>
      {actions && <div className="card-actions">{actions}</div>}
    </div>
  );
}
