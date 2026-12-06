import type { ButtonHTMLAttributes } from "react";
import { cx } from "@/lib";
import "./button.css";

export interface ButtonProps extends ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: "primary" | "secondary" | "ghost" | "danger";
  size?: "sm" | "md" | "lg";
  /** Disables the button and shows a spinner. */
  loading?: boolean;
  /** Stretch to the width of the container. */
  block?: boolean;
}

export function Button({ variant = "secondary", size = "md", loading, block, className, disabled, children, type = "button", ...rest }: ButtonProps) {
  return (
    <button
      type={type}
      className={cx("btn", `btn-${variant}`, `btn-${size}`, block && "btn-block", loading && "btn-loading", className)}
      disabled={disabled || loading}
      aria-busy={loading || undefined}
      {...rest}
    >
      {loading && <span className="btn-spin" aria-hidden />}
      {children}
    </button>
  );
}
