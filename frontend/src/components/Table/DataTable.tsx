import type { ReactNode } from "react";
import { cx } from "@/lib";
import { Empty } from "../Empty";
import "./table.css";

export interface Column<T> {
  key: string;
  header: string;
  /** What to show in the cell. */
  render: (row: T) => ReactNode;
  align?: "left" | "right" | "center";
  /** CSS width, such as "120px". */
  width?: string;
}

interface Props<T> {
  columns: Column<T>[];
  rows: T[];
  rowKey: (row: T) => string | number;
  onRowClick?: (row: T) => void;
  /** Shown instead of the table when there are no rows. */
  emptyTitle?: string;
  emptyDescription?: ReactNode;
}

/** A generic table. Describe the columns once and pass any list of rows. */
export function DataTable<T>({ columns, rows, rowKey, onRowClick, emptyTitle = "Nothing here yet", emptyDescription }: Props<T>) {
  if (rows.length === 0) return <Empty title={emptyTitle} description={emptyDescription} />;
  return (
    <div className="table-wrap">
      <table className="table">
        <thead>
          <tr>
            {columns.map((c) => (
              <th key={c.key} style={{ width: c.width, textAlign: c.align }}>
                {c.header}
              </th>
            ))}
          </tr>
        </thead>
        <tbody>
          {rows.map((row) => (
            <tr
              key={rowKey(row)}
              className={cx(onRowClick && "table-row-click")}
              onClick={onRowClick && (() => onRowClick(row))}
              tabIndex={onRowClick ? 0 : undefined}
              onKeyDown={onRowClick && ((e) => e.key === "Enter" && e.target === e.currentTarget && onRowClick(row))}
            >
              {columns.map((c) => (
                <td key={c.key} style={{ textAlign: c.align }}>
                  {c.render(row)}
                </td>
              ))}
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
