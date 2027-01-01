import ReactMarkdown, { type Components } from "react-markdown";
import rehypeKatex from "rehype-katex";
import remarkGfm from "remark-gfm";
import remarkMath from "remark-math";
import { cx } from "@/lib";
import "katex/dist/katex.min.css";
import "./markdown.css";

interface Props {
  text: string;
  /** Pages that `[1]`, `[2]` in the text refer to. Each reference becomes a link. */
  sources?: { number: number; url: string }[];
  className?: string;
}

const components: Components = {
  a: ({ href, children }) => {
    const isReference = typeof children === "string" && /^\d+$/.test(children);
    return (
      <a href={href} {...(href?.startsWith("https://") && { target: "_blank", rel: "noreferrer" })} className={cx(isReference && "md-reference")} aria-label={isReference ? `Source ${children}` : undefined}>
        {isReference ? `[${children}]` : children}
      </a>
    );
  },
  table: ({ children }) => <div className="md-table"><table>{children}</table></div>,
};

/**
 * Text with headings, lists, tables, code and formulas (`$x$`, or `$$` on lines of their own). HTML in the text is shown, not run.
 * Large, so it is not in the `components` index: import it only from pages that are loaded on demand, or with `lazy`.
 */
export function Markdown({ text, sources = [], className }: Props) {
  const references = sources.map((s) => `[${s.number}]: <${s.url}>`).join("\n");
  return (
    <div className={cx("md", className)}>
      <ReactMarkdown remarkPlugins={[remarkGfm, remarkMath]} rehypePlugins={[rehypeKatex]} components={components}>
        {`${text}\n\n${references}`}
      </ReactMarkdown>
    </div>
  );
}
