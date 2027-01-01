import type { Difficulty, DifficultyTally, TopicFailures } from "./types";

/** Below this many answers an accuracy is a hint, not a trend. */
export const MIN_ANSWERS = 5;

export const DIFFICULTIES: Difficulty[] = ["easy", "medium", "hard"];

/** The percentage of answers that were right, or null before any answer. */
export const accuracy = ({ answered, wrong }: DifficultyTally): number | null =>
  answered ? Math.round((100 * (answered - wrong)) / answered) : null;

/** What has been answered, lowest accuracy first. Anything with fewer than MIN_ANSWERS answers comes after the rest, so one wrong answer does not top the list. */
export function weakestFirst<T extends DifficultyTally>(items: T[]): T[] {
  const thin = (t: T) => Number(t.answered < MIN_ANSWERS);
  return items
    .filter((t) => t.answered > 0)
    .sort((a, b) => thin(a) - thin(b) || b.wrong / b.answered - a.wrong / a.answered || b.answered - a.answered);
}

/** What is worth working on: answered often enough to judge, with something wrong, lowest accuracy first. */
export const weakest = <T extends DifficultyTally>(items: T[]): T[] =>
  weakestFirst(items).filter((t) => t.answered >= MIN_ANSWERS && t.wrong > 0);

/** The address of one heading in a list of topics, such as `/learn?in=Programming&in=Python`. */
export const headingUrl = (page: string, path: string[]): string => (path.length ? `${page}?${new URLSearchParams(path.map((name) => ["in", name]))}` : page);

/** Whether a topic sits under the headings in `path`, given from the outside in. */
export const isUnder = (topic: { path: string[] }, path: string[]): boolean => path.every((name, depth) => topic.path[depth] === name);

/** Several topics counted as one: a heading, or a single topic. */
export interface TopicGroup extends DifficultyTally {
  name: string;
  /** Set when the group is one topic, so there is nothing to open inside it. */
  slug?: string;
  topics: number;
  /** How many of the topics have at least one answer. */
  tried: number;
  by_difficulty: Record<Difficulty, DifficultyTally>;
}

const sum = (tallies: DifficultyTally[]): DifficultyTally => ({
  answered: tallies.reduce((n, t) => n + t.answered, 0),
  wrong: tallies.reduce((n, t) => n + t.wrong, 0),
});

/** The totals of some topics. Accuracy is right answers over all answers, so a topic answered often counts for more. */
export function total(name: string, topics: TopicFailures[]): TopicGroup {
  const { answered, wrong } = sum(topics);
  return {
    name,
    answered,
    wrong,
    topics: topics.length,
    tried: topics.filter((t) => t.answered > 0).length,
    by_difficulty: {
      easy: sum(topics.map((t) => t.by_difficulty.easy)),
      medium: sum(topics.map((t) => t.by_difficulty.medium)),
      hard: sum(topics.map((t) => t.by_difficulty.hard)),
    },
  };
}

/** What sits directly under the headings in `path`: the next headings, each with its totals, and single topics. A heading with one topic is shown as that topic. */
export function groupsUnder(topics: TopicFailures[], path: string[]): TopicGroup[] {
  const found = new Map<string, TopicFailures[]>();
  for (const topic of topics.filter((t) => isUnder(t, path))) {
    const heading = topic.path[path.length];
    const key = heading === undefined ? `topic ${topic.slug}` : `heading ${heading}`;
    found.set(key, [...(found.get(key) ?? []), topic]);
  }
  return [...found.values()].map((members) =>
    members.length === 1 ? { ...total(members[0].title, members), slug: members[0].slug } : total(members[0].path[path.length], members),
  );
}
