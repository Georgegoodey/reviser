/** Shapes returned by the API (backend/app/schemas.py). Dates arrive as ISO strings. */

export type Difficulty = "easy" | "medium" | "hard";
export type Grade = "again" | "hard" | "good" | "easy";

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
  due_at: string;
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
  difficulty?: Difficulty;
  count: number;
}

export interface AnswerResult {
  answer: AnswerDetail;
  quiz: QuizSummary;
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

