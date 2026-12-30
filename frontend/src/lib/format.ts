/** "due now", "later today", "tomorrow", "in 5 days" or a date, for a card's due time. Counts calendar days, not 24 hour blocks. */
export function formatDue(iso: string, now: Date = new Date()): string {
  const due = new Date(iso);
  if (due <= now) return "due now";
  const startOf = (d: Date) => new Date(d.getFullYear(), d.getMonth(), d.getDate()).getTime();
  const days = Math.round((startOf(due) - startOf(now)) / 86_400_000);
  if (days < 1) return "later today";
  if (days === 1) return "tomorrow";
  if (days < 30) return `in ${days} days`;
  return due.toLocaleDateString();
}

export const plural = (n: number, one: string, many = `${one}s`): string => `${n} ${n === 1 ? one : many}`;

/** A topic's title without its innermost heading as a prefix ("Python: async" under "Python" becomes "Async"), for places that already show the heading. */
export function topicLabel({ title, path }: { title: string; path: string[] }): string {
  const prefix = `${path[path.length - 1]}: `;
  const short = title.startsWith(prefix) ? title.slice(prefix.length) : title;
  return short.charAt(0).toUpperCase() + short.slice(1);
}

