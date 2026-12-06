/** Where an answer can be checked. Opens in a new tab; `noreferrer` also implies `noopener`. */
export function SourceLink({ url }: { url: string }) {
  let host = url;
  try {
    host = new URL(url).hostname;
  } catch {
    /* show the raw text */
  }
  return (
    <p className="face-source">
      Check it at <a href={url} target="_blank" rel="noreferrer">{host}</a>
    </p>
  );
}
