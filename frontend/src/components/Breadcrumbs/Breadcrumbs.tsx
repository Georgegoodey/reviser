import { Link } from "react-router-dom";
import "./breadcrumbs.css";

export interface Crumb {
  label: string;
  /** Where it leads. Leave it out for the page you are on. */
  to?: string;
}

/** The way back up from a page, outermost first. It stays under the header while the page scrolls. */
export function Breadcrumbs({ items }: { items: Crumb[] }) {
  return (
    <nav aria-label="Breadcrumb" className="breadcrumbs">
      <ol>
        {items.map(({ label, to }, i) => (
          <li key={i}>{to ? <Link to={to}>{label}</Link> : <span aria-current="page">{label}</span>}</li>
        ))}
      </ol>
    </nav>
  );
}
