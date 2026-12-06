import { useEffect, useRef } from "react";

export type HotkeyMap = Record<string, () => void>;

/**
 * Run a handler when a key is pressed, for example `{ " ": reveal, "1": again }`. Keys are matched on `event.key`.
 * Ignored while typing in a field or when a modifier is held. Pass `enabled: false` to switch them all off.
 */
export function useHotkeys(map: HotkeyMap, enabled = true): void {
  const ref = useRef(map);
  ref.current = map;
  useEffect(() => {
    if (!enabled) return;
    const onKey = (e: KeyboardEvent) => {
      if (e.ctrlKey || e.metaKey || e.altKey) return;
      const el = e.target as HTMLElement | null;
      if (el && (el.tagName === "INPUT" || el.tagName === "TEXTAREA" || el.tagName === "SELECT" || el.isContentEditable)) return;
      if (document.querySelector("dialog[open]")) return;      // a modal is open: its keys are not ours
      // Space and Enter already activate a focused button or link; handling them here too would act twice.
      if ((e.key === " " || e.key === "Enter") && el?.closest("button, a, summary, [role=tab]")) return;
      const handler = ref.current[e.key];
      if (handler) {
        e.preventDefault();
        handler();
      }
    };
    window.addEventListener("keydown", onKey);
    return () => window.removeEventListener("keydown", onKey);
  }, [enabled]);
}
