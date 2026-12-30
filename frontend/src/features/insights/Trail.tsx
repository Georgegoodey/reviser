const TOP = "All subjects";

/** Where you are in the headings, each a button that goes back up to it. */
export function Trail({ path, onPick }: { path: string[]; onPick: (path: string[]) => void }) {
  const steps = [TOP, ...path];
  return (
    <nav aria-label="Subject" className="trail">
      <ol>
        {steps.map((name, i) => (
          <li key={i}>
            {i === steps.length - 1
              ? <strong aria-current="page">{name}</strong>
              : <button type="button" onClick={() => onPick(path.slice(0, i))}>{name}</button>}
          </li>
        ))}
      </ol>
    </nav>
  );
}
