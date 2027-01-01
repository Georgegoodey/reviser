/** Shapes returned by the API (backend/app/schemas.py). Dates arrive as ISO strings. */

export type Difficulty = "easy" | "medium" | "hard";
export type Grade = "again" | "hard" | "good" | "easy";

/** Which part of which topic's notes something belongs to. */
export interface SectionRef {
  /** The topic's slug. */
  topic: string;
  key: string;
  title: string;
}

// ── flashcards ──

export interface Flashcard {
  id: number;
  deck_slug: string;
  /** From a content file: edit the file, the app will not delete it. */
  managed: boolean;
  front: string;
  back: string;
  explanation: string;
  difficulty: Difficulty;
  /** A page where the answer can be checked. */
  source: string | null;
  tags: string[];
  /** The part of the notes that teaches it. */
  section: SectionRef | null;
  /** null for a card from the notes that has not been started. */
  due_at: string | null;
  interval_days: number;
  repetitions: number;
  lapses: number;
  ease: number;
  last_reviewed_at: string | null;
}

export interface NewFlashcard {
  front: string;
  back: string;
  explanation?: string;
  difficulty?: Difficulty;
  source?: string;
  tags?: string[];
}

export interface Deck {
  slug: string;
  title: string;
  description: string;
  source_project: string | null;
  managed: boolean;
  /** The slug of the topic whose notes these flashcards belong to. */
  topic: string | null;
  total: number;
  due: number;
  new: number;
}

export interface ReviewResult {
  flashcard: Flashcard;
  next_due_in: string;
}

// ── multiple choice and quizzes ──

export interface Topic {
  slug: string;
  title: string;
  /** The headings it is listed under, outside in: ["Programming", "Python"]. */
  path: string[];
  description: string;
  source_project: string | null;
  total: number;
  easy: number;
  medium: number;
  hard: number;
  /** Parts of its notes; 0 when it has none. */
  sections: number;
  sections_tested: number;
}

export interface QuizChoice {
  id: number;
  text: string;
}

/** What the user thinks is wrong with a question. */
export type FeedbackKind = "too_hard" | "too_easy" | "irrelevant" | "bad_wording";

/** What happened when a question was answered; only present once it has been. */
export interface AnswerDetail {
  choice_id: number;
  is_correct: boolean;
  correct_choice_id: number;
  explanation: string;
  source: string;
  /** The question's flags, whichever test they were set in. */
  feedback: FeedbackKind[];
}

export interface QuizQuestion {
  question_id: number;
  position: number;
  front: string;
  difficulty: Difficulty;
  tags: string[];
  choices: QuizChoice[];
  answer: AnswerDetail | null;
}

export interface TopicRef {
  slug: string;
  title: string;
}

export interface QuizSummary {
  id: number;
  /** The topics the quiz drew from; empty means every topic. */
  topics: TopicRef[];
  /** Set when the quiz tested one section of the notes. */
  section: SectionRef | null;
  difficulty: Difficulty | null;
  started_at: string;
  finished_at: string | null;
  total: number;
  answered: number;
  correct: number;
}

export interface Quiz extends QuizSummary {
  questions: QuizQuestion[];
}

export interface QuizRequest {
  /** Topic slugs; leave empty for every topic. */
  topics: string[];
  /** The key of a section of the notes, to ask only its questions; needs exactly one topic. */
  section?: string;
  difficulty?: Difficulty;
  count: number;
}

export interface AnswerResult {
  answer: AnswerDetail;
  quiz: QuizSummary;
}

// ── notes ──

export interface NoteSection {
  key: string;
  title: string;
  /** Markdown; `[1]` refers to source number 1. */
  body: string;
  sources: { number: number; title: string; url: string }[];
  questions: number;
  /** The latest finished test of this section. */
  last_test: { quiz_id: number; correct: number; total: number } | null;
  cards: { total: number; new: number; due: number; next_due_at: string | null };
}

export interface Notes {
  slug: string;
  title: string;
  path: string[];
  description: string;
  questions: number;
  /** The slug of the deck that holds the flashcards. */
  deck: string | null;
  sections: NoteSection[];
}

// ── stats ──

export interface DeckStats {
  slug: string;
  title: string;
  total: number;
  due: number;
  new: number;
  mature: number;
}

export interface Stats {
  total_cards: number;
  due_now: number;
  new_cards: number;
  reviewed_today: number;
  streak_days: number;
  decks: DeckStats[];
  quizzes_taken: number;
  questions_answered: number;
  /** null until a question has been answered. */
  quiz_accuracy_percent: number | null;
}

export interface DifficultyTally {
  answered: number;
  wrong: number;
}

export interface TopicFailures {
  slug: string;
  title: string;
  path: string[];
  answered: number;
  wrong: number;
  /** null until a question of the topic has been answered. */
  failure_percent: number | null;
  by_difficulty: Record<Difficulty, DifficultyTally>;
}

export interface QuestionFailure {
  question_id: number;
  topic_slug: string;
  topic_title: string;
  difficulty: Difficulty;
  front: string;
  source: string;
  answered: number;
  wrong: number;
  failure_percent: number;
  /** The wrong choice picked most often, so the usual mistake is visible. */
  most_picked_wrong: string | null;
  most_picked_wrong_times: number;
}

export interface Failures {
  answered: number;
  wrong: number;
  topics: TopicFailures[];
  questions: QuestionFailure[];
}

