import type { KeyboardEvent, ReactNode } from "react";
import { cx } from "@/lib";
import "./tabs.css";

export interface TabItem<T extends string> {
  value: T;
  label: ReactNode;
  /** Shown as a small badge after the label. */
  count?: number;
}

interface Props<T extends string> {
  items: TabItem<T>[];
  value: T;
  onChange: (value: T) => void;
  label: string;
}

/** A tab strip. It only picks the value; the caller renders whatever goes with the chosen tab. Arrow keys move between tabs. */
export function Tabs<T extends string>({ items, value, onChange, label }: Props<T>) {
  const move = (e: KeyboardEvent, index: number) => {
    const step = e.key === "ArrowRight" ? 1 : e.key === "ArrowLeft" ? -1 : 0;
    if (!step) return;
    e.preventDefault();
    onChange(items[(index + step + items.length) % items.length].value);
  };
  return (
    <div className="tabs" role="tablist" aria-label={label}>
      {items.map((t, i) => (
        <button
          key={t.value}
          type="button"
          role="tab"
          aria-selected={t.value === value}
          tabIndex={t.value === value ? 0 : -1}
          className={cx("tab", t.value === value && "tab-on")}
          onClick={() => onChange(t.value)}
          onKeyDown={(e) => move(e, i)}
        >
          {t.label}
          {t.count !== undefined && <span className="tab-count">{t.count}</span>}
        </button>
      ))}
    </div>
  );
}
