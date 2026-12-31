/** The scores, in percent, where the scale is fully red, amber and green. Below the first and above the last the colour stays the same. */
const LOW = 40;
const MIDDLE = 65;
const HIGH = 90;

/** The colour of a score, for every place that shows one. The three shades are tokens in `styles/tokens.css`; put `--score-ink` on top for text. */
export function scoreColor(percent: number): string {
  const p = Math.min(HIGH, Math.max(LOW, percent));
  const [from, to, along] = p < MIDDLE ? ["low", "middle", (p - LOW) / (MIDDLE - LOW)] : ["middle", "high", (p - MIDDLE) / (HIGH - MIDDLE)];
  return `color-mix(in oklch, var(--score-${to}) ${Math.round(Number(along) * 100)}%, var(--score-${from}))`;
}
