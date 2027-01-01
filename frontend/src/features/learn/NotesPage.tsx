import { SidebarSimpleIcon } from "@phosphor-icons/react";
import { useEffect, useRef } from "react";
import { Link, useLocation, useNavigationType, useParams } from "react-router-dom";
import { Async, Badge, Breadcrumbs, Button, Card, Note, Stack } from "@/components";
import { Markdown } from "@/components/Markdown";
import { useStoredState } from "@/hooks";
import { cx, headingUrl, plural, type Notes, type NoteSection } from "@/lib";
import { SectionCards } from "./SectionCards";
import { useNotes, useStartLearnTest } from "./hooks";
import "./learn.css";

export function NotesPage() {
  const { slug = "" } = useParams();
  const notes = useNotes(slug);
  return <Async loading={notes.isLoading} error={notes.error}>{notes.data && <Reader notes={notes.data} />}</Async>;
}

/** One section at a time, named by the part of the address after `#`, with the list of sections to its left (above it on a phone). */
function Reader({ notes }: { notes: Notes }) {
  const { hash } = useLocation();
  const key = hash.slice(1);
  const at = Math.max(0, notes.sections.findIndex((s) => s.key === key));
  const section = notes.sections[at];
  const next = notes.sections[at + 1];

  const heading = useRef<HTMLHeadingElement>(null);
  const shown = useRef(section.key);
  const cameByLink = useNavigationType() !== "POP";      // after Back or a reload, the browser keeps the place
  useEffect(() => {
    if (cameByLink) window.scrollTo(0, 0);      // opening the page starts at the top
    // eslint-disable-next-line react-hooks/exhaustive-deps -- only when the page opens
  }, []);
  useEffect(() => {
    if (shown.current === section.key) return;
    shown.current = section.key;
    heading.current?.focus({ preventScroll: true });
    heading.current?.scrollIntoView();
  }, [section.key]);

  return (
    <div className="notes">
      <SectionMenu sections={notes.sections} here={section} />
      <div className="notes-page">
        <Breadcrumbs items={["Learn", ...notes.path].map((label, i) => ({ label, to: headingUrl("/learn", notes.path.slice(0, i)) }))} />
        <h1>{notes.title}</h1>
        <Stack gap={5}>
          <article className="notes-text">
            <h2 ref={heading} tabIndex={-1}>{at + 1}. {section.title}</h2>
            <Markdown text={section.body} sources={section.sources} />
          </article>
          <div className="notes-sources">
            <h3>Sources</h3>
            <ol>
              {section.sources.map((s) => (
                <li key={s.number} value={s.number}><a href={s.url} target="_blank" rel="noreferrer">{s.title}</a></li>
              ))}
            </ol>
          </div>
          {section.cards.total > 0 && notes.deck && <SectionCards key={section.key} deck={notes.deck} section={section} />}
          <Tests notes={notes} section={section} />
          {next && <Link to={`#${next.key}`}>Next: {next.title}</Link>}
        </Stack>
      </div>
    </div>
  );
}

/** The sections of the topic. Hiding it is remembered in the browser, for every topic. */
function SectionMenu({ sections, here }: { sections: NoteSection[]; here: NoteSection }) {
  const [menu, setMenu] = useStoredState<"shown" | "hidden">("reviser.notes-menu", () => "shown", (v): v is "shown" | "hidden" => v === "shown" || v === "hidden");
  const shown = menu === "shown";
  const label = shown ? "Hide sections" : "Show sections";
  return (
    <nav className={cx("notes-menu", shown && "is-shown")} aria-label="Sections">
      <button
        type="button"
        className="notes-menu-toggle"
        title={label}
        aria-label={label}
        aria-expanded={shown}
        onMouseDown={(e) => e.preventDefault()}      // a click leaves the focus, so the flashcards' Space shortcut still works
        onClick={() => setMenu(shown ? "hidden" : "shown")}
      >
        <SidebarSimpleIcon size={24} weight="duotone" />
      </button>
      {shown && (
        <ol>
          {sections.map((s, i) => (
            <li key={s.key}>
              <Link to={`#${s.key}`} className={cx(s === here && "is-here")} aria-current={s === here ? "true" : undefined}>
                <span>{i + 1}. {s.title}</span>
                {s.last_test && <Score {...s.last_test} />}
              </Link>
            </li>
          ))}
        </ol>
      )}
    </nav>
  );
}

function Tests({ notes, section }: { notes: Notes; section: NoteSection }) {
  const test = useStartLearnTest(notes.slug);
  return (
    <>
      <Card padding="lg">
        <div className="learn-line">
          <div>
            <h3>Test this section</h3>
            <p>{plural(section.questions, "question")}</p>
          </div>
          {section.last_test && <Score {...section.last_test} />}
          <Button variant="primary" disabled={test.pending || section.questions === 0} onClick={() => test.start(section.key)}>Start test</Button>
        </div>
      </Card>
      <Card padding="lg">
        <div className="learn-line">
          <div>
            <h3>Test all of {notes.title}</h3>
            <p>{plural(notes.questions, "question")}</p>
          </div>
          <Button disabled={test.pending} onClick={() => test.start()}>Start test</Button>
        </div>
      </Card>
      {test.error && <Note tone="danger">{test.error.message}</Note>}
    </>
  );
}

/** The latest result of a section's test. */
function Score({ correct, total }: { correct: number; total: number }) {
  return <Badge score={(100 * correct) / total} title="Latest test">{correct} / {total}</Badge>;
}
