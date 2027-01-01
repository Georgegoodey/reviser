import type { CSSProperties, HTMLAttributes, ReactNode } from "react";
import { cx } from "@/lib";
import { Breadcrumbs, type Crumb } from "../Breadcrumbs";
import "./layout.css";

type Gap = 1 | 2 | 3 | 4 | 5 | 6;
const gapVar = (gap: Gap) => `var(--space-${gap})`;

interface StackProps extends HTMLAttributes<HTMLDivElement> {
  gap?: Gap;
  align?: CSSProperties["alignItems"];
}

/** Children in a vertical column with even spacing. */
export function Stack({ gap = 4, align, style, className, ...rest }: StackProps) {
  return <div className={cx("stack", className)} style={{ gap: gapVar(gap), alignItems: align, ...style }} {...rest} />;
}

interface RowProps extends HTMLAttributes<HTMLDivElement> {
  gap?: Gap;
  align?: CSSProperties["alignItems"];
  justify?: CSSProperties["justifyContent"];
  wrap?: boolean;
}

/** Children in a horizontal row with even spacing. */
export function Row({ gap = 3, align = "center", justify, wrap, style, className, ...rest }: RowProps) {
  return (
    <div
      className={cx("row", className)}
      style={{ gap: gapVar(gap), alignItems: align, justifyContent: justify, flexWrap: wrap ? "wrap" : undefined, ...style }}
      {...rest}
    />
  );
}

interface GridProps extends HTMLAttributes<HTMLDivElement> {
  /** Smallest width of a column; columns are added as space allows. */
  minColumn?: number;
  gap?: Gap;
}

/** A responsive grid of equal columns. */
export function Grid({ minColumn = 260, gap = 4, style, className, ...rest }: GridProps) {
  return (
    <div
      className={cx("grid", className)}
      style={{ gridTemplateColumns: `repeat(auto-fill, minmax(min(${minColumn}px, 100%), 1fr))`, gap: gapVar(gap), ...style }}
      {...rest}
    />
  );
}

/** Takes up the remaining space in a Row, pushing what follows to the end. */
export function Spacer() {
  return <div className="spacer" aria-hidden />;
}

interface PageProps {
  /** The pages above this one, outermost first. */
  crumbs?: Crumb[];
  title: ReactNode;
  subtitle?: ReactNode;
  /** Buttons shown beside the title. */
  actions?: ReactNode;
  /** Keep the content narrow, for reading or a single task. */
  narrow?: boolean;
  children: ReactNode;
}

/** The standard page: a title row and then the content. */
export function Page({ crumbs, title, subtitle, actions, narrow, children }: PageProps) {
  return (
    <div className={cx("page", narrow && "page-narrow")}>
      {crumbs && <Breadcrumbs items={crumbs} />}
      <header className="page-header">
        <div>
          <h1>{title}</h1>
          {subtitle && <p className="page-subtitle">{subtitle}</p>}
        </div>
        {actions && <div className="page-actions">{actions}</div>}
      </header>
      {children}
    </div>
  );
}

interface SectionProps {
  title: ReactNode;
  actions?: ReactNode;
  children: ReactNode;
}

/** A titled block inside a page. */
export function Section({ title, actions, children }: SectionProps) {
  return (
    <section className="section">
      <div className="section-head">
        <h2>{title}</h2>
        {actions}
      </div>
      {children}
    </section>
  );
}
