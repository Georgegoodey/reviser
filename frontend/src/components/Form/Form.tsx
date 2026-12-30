import { useId, useState, type InputHTMLAttributes, type ReactNode, type SelectHTMLAttributes, type TextareaHTMLAttributes } from "react";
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
  /** Smaller text on the right. */
  detail?: string;
}

/** A heading with options, or further headings, under it. */
export interface CheckGroup<T extends string> {
  label: string;
  children: CheckNode<T>[];
}

export type CheckNode<T extends string> = CheckOption<T> | CheckGroup<T>;

interface CheckboxTreeProps<T extends string> {
  value: T[];
  nodes: CheckNode<T>[];
  onChange: (value: T[]) => void;
  /** Names the list for screen readers; also shown as the legend when `showLabel` is set. */
  label: string;
  showLabel?: boolean;
  /** Headings start closed and open with a click, for a long list. */
  collapsible?: boolean;
}

const optionsUnder = <T extends string>(node: CheckNode<T>): T[] => ("children" in node ? node.children.flatMap(optionsUnder) : [node.value]);

interface CheckBranchProps<T extends string> {
  group: CheckGroup<T>;
  chosen: Set<T>;
  /** Ticks or clears all the given options. */
  onSet: (values: T[], on: boolean) => void;
  collapsible?: boolean;
}

/** One heading and what is under it. Its own box shows a dash when only some are ticked. */
function CheckBranch<T extends string>({ group, chosen, onSet, collapsible }: CheckBranchProps<T>) {
  const [open, setOpen] = useState(!collapsible);
  const id = useId();
  const all = optionsUnder(group);
  const count = all.filter((v) => chosen.has(v)).length;
  return (
    <div className="checktree-group">
      <div className="checktree-row checktree-heading">
        {collapsible && (
          <button type="button" className="checktree-toggle" aria-expanded={open} aria-controls={id} aria-label={`${open ? "Hide" : "Show"} ${group.label}`} onClick={() => setOpen(!open)}>
            <span aria-hidden className={cx("checktree-arrow", open && "is-open")} />
          </button>
        )}
        <label className="checktree-label">
          <input
            type="checkbox"
            aria-label={collapsible ? group.label : undefined}
            checked={count === all.length}
            onChange={() => onSet(all, count < all.length)}
            ref={(el) => {
              if (el) el.indeterminate = count > 0 && count < all.length;
            }}
          />
          {!collapsible && group.label}
        </label>
        {/* on a folding heading the name opens the list, so a topic can be found without ticking everything */}
        {collapsible && (
          <button type="button" className="checktree-name" aria-hidden tabIndex={-1} onClick={() => setOpen(!open)}>{group.label}</button>
        )}
        <span className="checktree-count">{count ? `${count} of ${all.length}` : all.length}</span>
      </div>
      <div className="checktree-children" id={id} hidden={!open}>
        {group.children.map((node) =>
          "children" in node ? (
            <CheckBranch key={node.label} group={node} chosen={chosen} onSet={onSet} collapsible={collapsible} />
          ) : (
            <CheckLeaf key={node.value} option={node} checked={chosen.has(node.value)} onSet={onSet} />
          ),
        )}
      </div>
    </div>
  );
}

function CheckLeaf<T extends string>({ option, checked, onSet }: { option: CheckOption<T>; checked: boolean; onSet: CheckBranchProps<T>["onSet"] }) {
  return (
    <label className="checktree-row">
      <input type="checkbox" checked={checked} onChange={() => onSet([option.value], !checked)} />
      {option.label}
      {option.detail && <span className="checktree-count">{option.detail}</span>}
    </label>
  );
}

/**
 * Several independent choices under indented headings, nested as deep as needed. Ticking a heading ticks or clears
 * everything under it. The value keeps the options' order, so it is stable whatever the click order.
 */
export function CheckboxTree<T extends string>({ value, nodes, onChange, label, showLabel, collapsible }: CheckboxTreeProps<T>) {
  const chosen = new Set(value);
  const order = nodes.flatMap(optionsUnder);
  const set = (values: T[], on: boolean) => {
    const next = new Set(chosen);
    values.forEach((v) => (on ? next.add(v) : next.delete(v)));
    onChange(order.filter((v) => next.has(v)));
  };
  return (
    <fieldset className="checktree">
      <legend className={cx(!showLabel && "sr-only")}>{label}</legend>
      <div className="checktree-actions">
        <button type="button" className="link-button" onClick={() => set(order, true)} disabled={chosen.size === order.length}>
          Select all
        </button>
        <button type="button" className="link-button" onClick={() => set(order, false)} disabled={chosen.size === 0}>
          Clear
        </button>
      </div>
      <div className="checktree-list">
        {nodes.map((node) =>
          "children" in node ? (
            <CheckBranch key={node.label} group={node} chosen={chosen} onSet={set} collapsible={collapsible} />
          ) : (
            <CheckLeaf key={node.value} option={node} checked={chosen.has(node.value)} onSet={set} />
          ),
        )}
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
