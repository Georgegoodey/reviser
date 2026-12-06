import { useEffect, useRef, type ReactNode } from "react";
import "./modal.css";

interface Props {
  open: boolean;
  onClose: () => void;
  title: string;
  children: ReactNode;
  /** Buttons along the bottom, usually Cancel and a primary action. */
  footer?: ReactNode;
}

/** A dialog built on the native <dialog> element, so focus trapping, Escape and the backdrop come from the browser. */
export function Modal({ open, onClose, title, children, footer }: Props) {
  const ref = useRef<HTMLDialogElement>(null);
  const openRef = useRef(open);
  openRef.current = open;

  useEffect(() => {
    const dialog = ref.current;
    if (!dialog) return;
    if (open && !dialog.open) dialog.showModal();
    if (!open && dialog.open) dialog.close();
  }, [open]);

  return (
    <dialog
      ref={ref}
      className="modal"
      aria-label={title}
      // the dialog also fires `close` when we close it ourselves after `open` turns false; only a user close counts
      onClose={() => openRef.current && onClose()}
      onClick={(e) => {
        if (e.target === ref.current) onClose(); // a click on the backdrop
      }}
    >
      {open && (
        <div className="modal-body">
          <h2>{title}</h2>
          <div className="modal-content">{children}</div>
          {footer && <div className="modal-footer">{footer}</div>}
        </div>
      )}
    </dialog>
  );
}
