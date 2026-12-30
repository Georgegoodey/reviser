import { NavLink } from "react-router-dom";
import { Button } from "@/components";
import { useTheme } from "@/hooks";
import "./app.css";

const NAV = [
  { to: "/", label: "Today", end: true },
  { to: "/decks", label: "Decks", end: false },
  { to: "/study", label: "Study", end: false },
  { to: "/quiz", label: "Quiz", end: false },
  { to: "/insights", label: "Insights", end: false },
];

export function Header() {
  const { theme, toggle } = useTheme();
  return (
    <header className="header">
      <NavLink to="/" className="brand">Reviser</NavLink>
      <nav className="nav" aria-label="Main">
        {NAV.map((n) => (
          <NavLink key={n.to} to={n.to} end={n.end} className={({ isActive }) => (isActive ? "nav-link is-active" : "nav-link")}>
            {n.label}
          </NavLink>
        ))}
      </nav>
      <div className="header-spacer" />
      <Button variant="ghost" size="sm" onClick={toggle} aria-label={`Switch to ${theme === "dark" ? "light" : "dark"} theme`}>
        {theme === "dark" ? "Light" : "Dark"}
      </Button>
    </header>
  );
}
