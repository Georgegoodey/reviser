import { cx, type Grade } from "@/lib";

const GRADES: { grade: Grade; label: string; key: string }[] = [
  { grade: "again", label: "Again", key: "1" },
  { grade: "hard", label: "Hard", key: "2" },
  { grade: "good", label: "Good", key: "3" },
  { grade: "easy", label: "Easy", key: "4" },
];

/** How well did you know it? The four answers feed the spaced repetition schedule. */
export function GradeButtons({ onGrade, disabled, suggested }: { onGrade: (g: Grade) => void; disabled?: boolean; suggested?: Grade }) {
  return (
    <div className="grades" role="group" aria-label="How well did you know it?">
      {GRADES.map((g) => (
        <button
          key={g.grade}
          type="button"
          disabled={disabled}
          className={cx("grade", `grade-${g.grade}`, suggested === g.grade && "grade-suggested")}
          onClick={() => onGrade(g.grade)}
        >
          {g.label}
          <small>{g.key}</small>
        </button>
      ))}
    </div>
  );
}

export const GRADE_KEYS: Record<string, Grade> = { "1": "again", "2": "hard", "3": "good", "4": "easy" };
