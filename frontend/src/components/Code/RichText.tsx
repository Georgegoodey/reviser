import { Fragment } from "react";
import { Code } from "./Code";

/** Plain text in which `backtick spans` are shown as inline code. Nothing else is interpreted, so it is safe for any text. */
export function RichText({ text }: { text: string }) {
  const parts = text.split(/`([^`]+)`/);
  // split with one capture group alternates: text, code, text, code, ...
  return (
    <>
      {parts.map((part, i) => (
        <Fragment key={i}>{i % 2 === 1 ? <Code>{part}</Code> : part}</Fragment>
      ))}
    </>
  );
}
