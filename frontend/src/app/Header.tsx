import { Link, useLocation } from "react-router-dom";
import { Button } from "@/components";
import { useTheme } from "@/hooks";
import { cx } from "@/lib";
import "./app.css";

const NAV = [
  { to: "/", label: "Test", section: "/test" },
  { to: "/learn", label: "Learn", section: "/learn" },
  { to: "/study", label: "Study", section: "/study" },
  { to: "/insights", label: "Insights", section: "/insights" },
];

export function Header() {
  const { theme, toggle } = useTheme();
  const { pathname } = useLocation();
  const isIn = (n: (typeof NAV)[number]) => pathname === n.to || pathname.startsWith(`${n.section}/`);     // `/test/5` belongs to Test, at `/`
  return (
    <header className="header">
      <Link to="/" className="brand">Reviser</Link>
      <nav className="nav" aria-label="Main">
        {NAV.map((n) => (
          <Link key={n.to} to={n.to} className={cx("nav-link", isIn(n) && "is-active")} aria-current={isIn(n) ? "page" : undefined}>
            {n.label}
          </Link>
        ))}
      </nav>
      <div className="header-spacer" />
      <Button variant="ghost" size="sm" onClick={toggle} aria-label={`Switch to ${theme === "dark" ? "light" : "dark"} theme`}>
        {theme === "dark" ? "Light" : "Dark"}
      </Button>
    </header>
  );
}
