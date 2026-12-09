import type { Difficulty, TopicFailures } from "@/lib";

/** Chart colours are theme tokens, so the charts follow the light and dark themes without extra code. */
export const color = {
  wrong: "var(--danger)",
  right: "var(--ok)",
  text: "var(--text)",
  muted: "var(--text-muted)",
  grid: "var(--border)",
};

/** Below this many answers a failure rate is a hint, not a trend, so its bar is drawn lighter. */
export const MIN_ANSWERS = 5;

export const DIFFICULTIES: Difficulty[] = ["easy", "medium", "hard"];

export const axisTick = { fill: color.muted, fontSize: 12 };

/** The topics that have been answered, worst first. Topics with fewer than MIN_ANSWERS answers come after the rest, so one wrong answer does not top the list. */
export function rankTopics(topics: TopicFailures[]): TopicFailures[] {
  const thin = (t: TopicFailures) => Number(t.answered < MIN_ANSWERS);
  return topics
    .filter((t) => t.answered > 0)
    .sort((a, b) => thin(a) - thin(b) || (b.failure_percent ?? 0) - (a.failure_percent ?? 0) || b.answered - a.answered);
}
