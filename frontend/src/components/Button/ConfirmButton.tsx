import { useEffect, useState } from "react";
import { Button, type ButtonProps } from "./Button";

interface Props extends Omit<ButtonProps, "onClick"> {
  onConfirm: () => void;
  /** Text shown after the first click. */
  confirmLabel?: string;
  /** Milliseconds before it goes back to normal. */
  timeout?: number;
}

/** A button that needs two clicks, for destructive actions. The first click arms it; the second runs `onConfirm`. */
export function ConfirmButton({ onConfirm, confirmLabel = "Sure?", timeout = 3000, children, variant = "ghost", ...rest }: Props) {
  const [armed, setArmed] = useState(false);
  useEffect(() => {
    if (!armed) return;
    const id = window.setTimeout(() => setArmed(false), timeout);
    return () => window.clearTimeout(id);
  }, [armed, timeout]);

  return (
    <Button
      {...rest}
      variant={armed ? "danger" : variant}
      onClick={() => {
        if (armed) {
          setArmed(false);
          onConfirm();
        } else setArmed(true);
      }}
    >
      {armed ? confirmLabel : children}
    </Button>
  );
}
