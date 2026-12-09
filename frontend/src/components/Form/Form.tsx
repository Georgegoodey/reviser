import { useId, type InputHTMLAttributes, type ReactNode, type SelectHTMLAttributes, type TextareaHTMLAttributes } from "react";
import { cx } from "@/lib";
import "./form.css";

interface FieldProps {
  label: string;
  hint?: ReactNode;
  error?: string | null;
  /** Render the control; it receives the id and aria attributes to put on the input. */
  children: (control: { id: string; "aria-describedby"?: string; "aria-invalid"?: true }) => ReactNode;
}

/** A label, a control and optional hint or error text, wired together for screen readers. */
export function Field({ label, hint, error, children }: FieldProps) {
  const id = useId();
  const noteId = `${id}-note`;
  const note = error || hint;
  return (
    <div className="field">
      <label htmlFor={id}>{label}</label>
      {children({ id, "aria-describedby": note ? noteId : undefined, "aria-invalid": error ? true : undefined })}
      {note && (
        <p id={noteId} className={cx("field-note", error && "field-error")}>
          {note}
        </p>
      )}
    </div>
  );
}

export function TextInput({ className, ...rest }: InputHTMLAttributes<HTMLInputElement>) {
  return <input className={cx("control", className)} {...rest} />;
}

export function Textarea({ className, rows = 3, ...rest }: TextareaHTMLAttributes<HTMLTextAreaElement>) {
  return <textarea className={cx("control", className)} rows={rows} {...rest} />;
}

export interface Option<T extends string> {
  value: T;
  label: string;
}

interface SelectProps<T extends string> extends Omit<SelectHTMLAttributes<HTMLSelectElement>, "onChange" | "value"> {
  value: T;
  options: Option<T>[];
  onChange: (value: T) => void;
}

export function Select<T extends string>({ value, options, onChange, className, ...rest }: SelectProps<T>) {
  return (
    <select className={cx("control", className)} value={value} onChange={(e) => onChange(e.target.value as T)} {...rest}>
      {options.map((o) => (
        <option key={o.value} value={o.value}>
          {o.label}
        </option>
      ))}
    </select>
  );
}

interface SegmentedProps<T extends string> {
  value: T;
  options: Option<T>[];
  onChange: (value: T) => void;
  label: string;
}

/** A row of mutually exclusive choices that all stay visible. */
export function Segmented<T extends string>({ value, options, onChange, label }: SegmentedProps<T>) {
  return (
    <div className="segmented" role="radiogroup" aria-label={label}>
      {options.map((o) => (
        <button
          key={o.value}
          type="button"
          role="radio"
          aria-checked={o.value === value}
          className={cx("segmented-item", o.value === value && "segmented-on")}
          onClick={() => onChange(o.value)}
        >
          {o.label}
        </button>
      ))}
    </div>
  );
}

export interface CheckOption<T extends string> extends Option<T> {
  /** Smaller text under the label. */
  detail?: string;
}

export interface CheckGroup<T extends string> {
  label: string;
  options: CheckOption<T>[];
}

interface CheckboxTreeProps<T extends string> {
  value: T[];
  groups: CheckGroup<T>[];
  onChange: (value: T[]) => void;
  /** Names the list for screen readers; also shown as the legend when `showLabel` is set. */
  label: string;
  showLabel?: boolean;
}

/** A checkbox beside a heading; `partial` shows the dash for "some of the group". */
function GroupCheckbox({ checked, partial, onChange }: { checked: boolean; partial: boolean; onChange: () => void }) {
  return (
    <input
      type="checkbox"
      checked={checked}
      onChange={onChange}
      ref={(el) => {
        if (el) el.indeterminate = partial;
      }}
    />
  );
}

/**
 * Several independent choices in indented groups. Ticking a group's box ticks or clears everything under it, and shows a
 * dash when only some are ticked. The value keeps the options' order, so it is stable whatever the click order.
 */
export function CheckboxTree<T extends string>({ value, groups, onChange, label, showLabel }: CheckboxTreeProps<T>) {
  const chosen = new Set(value);
  const order = groups.flatMap((g) => g.options.map((o) => o.value));
  const emit = (next: Set<T>) => onChange(order.filter((v) => next.has(v)));
  const toggle = (v: T) => {
    const next = new Set(chosen);
    if (!next.delete(v)) next.add(v);
    emit(next);
  };
  const toggleGroup = (g: CheckGroup<T>) => {
    const next = new Set(chosen);
    const allOn = g.options.every((o) => next.has(o.value));
    g.options.forEach((o) => (allOn ? next.delete(o.value) : next.add(o.value)));
    emit(next);
  };
  return (
    <fieldset className="checktree">
      <legend className={cx(!showLabel && "sr-only")}>{label}</legend>
      <div className="checktree-actions">
        <button type="button" className="link-button" onClick={() => emit(new Set(order))} disabled={chosen.size === order.length}>
          Select all
        </button>
        <button type="button" className="link-button" onClick={() => emit(new Set())} disabled={chosen.size === 0}>
          Clear
        </button>
      </div>
      <div className="checktree-columns">
        {groups.map((g) => {
          const count = g.options.filter((o) => chosen.has(o.value)).length;
          return (
            <div key={g.label} className="checktree-group">
              <label className="checktree-row checktree-heading">
                <GroupCheckbox checked={count === g.options.length} partial={count > 0 && count < g.options.length} onChange={() => toggleGroup(g)} />
                {g.label}
                <span className="checktree-count">{count ? `${count} of ${g.options.length}` : g.options.length}</span>
              </label>
              <div className="checktree-children">
                {g.options.map((o) => (
                  <label key={o.value} className="checktree-row">
                    <input type="checkbox" checked={chosen.has(o.value)} onChange={() => toggle(o.value)} />
                    {o.label}
                    {o.detail && <span className="checktree-count">{o.detail}</span>}
                  </label>
                ))}
              </div>
            </div>
          );
        })}
      </div>
    </fieldset>
  );
}

interface CheckboxProps extends Omit<InputHTMLAttributes<HTMLInputElement>, "type"> {
  label: ReactNode;
}

export function Checkbox({ label, className, ...rest }: CheckboxProps) {
  return (
    <label className={cx("checkbox", className)}>
      <input type="checkbox" {...rest} />
      <span>{label}</span>
    </label>
  );
}
