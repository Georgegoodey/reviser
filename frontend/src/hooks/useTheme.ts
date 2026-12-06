import { useEffect } from "react";
import { useStoredState } from "./useStoredState";

export type Theme = "light" | "dark";
const isTheme = (v: string): v is Theme => v === "light" || v === "dark";
const systemTheme = (): Theme => (window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light");

/** The current theme and a toggle. The choice is remembered and applied as data-theme on <html>. */
export function useTheme() {
  const [theme, setTheme] = useStoredState<Theme>("reviser.theme", systemTheme, isTheme);
  useEffect(() => {
    document.documentElement.dataset.theme = theme;
  }, [theme]);
  return { theme, toggle: () => setTheme(theme === "dark" ? "light" : "dark") };
}
