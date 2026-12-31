import type { ReactNode } from "react";
import "./icon-toggle.css";

export interface IconToggleProps {
  /** A 24 pixel icon. */
  icon: ReactNode;
  /** What it means: the tooltip, and the name a screen reader says. */
  label: string;
  pressed: boolean;
  onToggle: () => void;
}

/** An icon button that stays selected until it is pressed again. */
export function IconToggle({ icon, label, pressed, onToggle }: IconToggleProps) {
  return (
    <button
      type="button"
      className="icon-toggle"
      title={label}
      aria-label={label}
      aria-pressed={pressed}
      // A mouse click does not take the focus, so the page's Enter shortcut still works after it. Tab still reaches the button.
      onMouseDown={(e) => e.preventDefault()}
      onClick={onToggle}
    >
      {icon}
    </button>
  );
}
