import type {
  CefrLevel,
  Course,
  DailyTask,
  DifficultyLevel,
  DoingCourse,
  ProficiencyResult,
} from '../types/curriculum';

export const DIFFICULTY_WEIGHTS: Record<DifficultyLevel, number> = {
  Beginner: 1.0,
  Intermediate: 1.5,
  Advanced: 2.0,
};

interface CefrBand {
  minScore: number;
  cefr: CefrLevel;
  toeflRange: string;
  profileLabel: string;
}

const CEFR_BANDS: CefrBand[] = [
  { minScore: 95, cefr: 'C2', toeflRange: '661 – 677', profileLabel: 'Proficient / Mastery' },
  { minScore: 80, cefr: 'C1', toeflRange: '627 – 660', profileLabel: 'Advanced' },
  { minScore: 60, cefr: 'B2', toeflRange: '543 – 626', profileLabel: 'Upper-Intermediate' },
  { minScore: 40, cefr: 'B1', toeflRange: '460 – 542', profileLabel: 'Intermediate' },
  { minScore: 20, cefr: 'A2', toeflRange: '400 – 459', profileLabel: 'Elementary' },
  { minScore: 0, cefr: 'A1', toeflRange: '310 – 399', profileLabel: 'Basic Beginner' },
];

export function mapScoreToCefrAndToefl(score: number): ProficiencyResult {
  const safeScore = Number.isFinite(score) ? score : 0;
  const clamped = Math.max(0, Math.min(100, Math.round(safeScore * 10) / 10));
  const band = CEFR_BANDS.find((item) => clamped >= item.minScore) ?? CEFR_BANDS[CEFR_BANDS.length - 1];

  return {
    score: clamped,
    cefr: band.cefr,
    toeflRange: band.toeflRange,
    profileLabel: band.profileLabel,
  };
}

/**
 * Calculates the weighted proficiency score P in [0, 100]:
 * P = min(100, (sum(S_i * W_i) / T_max) * 100)
 * where T_max = sum(100 * W_j) across all N curriculum courses.
 */
export function calculateProficiency(
  courses: Course[],
  progressByCourseId: Record<string, DoingCourse>
): ProficiencyResult {
  const maxWeightedPoints = courses.reduce((sum, course) => {
    const weight = Number.isFinite(course.difficulty_weight) && course.difficulty_weight > 0
      ? course.difficulty_weight
      : 0;
    return sum + 100 * weight;
  }, 0);

  if (maxWeightedPoints <= 0) {
    return mapScoreToCefrAndToefl(0);
  }

  const earnedWeightedPoints = courses.reduce((sum, course) => {
    const record = progressByCourseId[course.id];
    if (!record || record.status !== 'completed') {
      return sum;
    }
    const weight = Number.isFinite(course.difficulty_weight) && course.difficulty_weight > 0
      ? course.difficulty_weight
      : 0;
    const rawBest = Number.isFinite(record.best_quiz_score) ? record.best_quiz_score : 0;
    const clampedBest = Math.max(0, Math.min(100, rawBest));
    return sum + clampedBest * weight;
  }, 0);

  const rawScore = (earnedWeightedPoints / maxWeightedPoints) * 100;
  return mapScoreToCefrAndToefl(Math.min(100, rawScore));
}

/**
 * Best Score Rule: Retaking a mini quiz only overwrites best_quiz_score
 * if the new score is strictly higher than the previous best.
 */
export function mergeBestQuizScore(
  existing: DoingCourse | undefined,
  courseId: string,
  newScore: number
): { record: DoingCourse; isNewBest: boolean } {
  const safeNew = Number.isFinite(newScore) ? newScore : 0;
  const clampedNew = Math.max(0, Math.min(100, Math.round(safeNew)));
  const rawPrevious = existing?.best_quiz_score ?? 0;
  const previousBest = Number.isFinite(rawPrevious)
    ? Math.max(0, Math.min(100, Math.round(rawPrevious)))
    : 0;
  const isFirstCompletion = !existing || existing.status !== 'completed';
  const hasHigherScore = clampedNew > previousBest;
  const isNewBest = isFirstCompletion ? clampedNew >= previousBest : hasHigherScore;

  return {
    record: {
      course_id: courseId,
      status: 'completed',
      best_quiz_score: hasHigherScore ? clampedNew : previousBest,
      updated_at: new Date().toISOString(),
    },
    isNewBest,
  };
}

/**
 * Returns IDs of incomplete daily tasks that should automatically be marked
 * completed after finishing a mini quiz with the given score.
 */
export function getCompletedTaskIdsForQuiz(
  tasks: Pick<DailyTask, 'id' | 'title' | 'is_completed'>[],
  quizScore: number
): string[] {
  const safeScore = Number.isFinite(quizScore) ? quizScore : 0;

  return tasks
    .filter((task) => {
      if (task.is_completed) return false;
      const normalizedTitle = task.title.toLowerCase();
      if (
        normalizedTitle.includes('complete 1 grammar lesson') ||
        normalizedTitle.includes('complete 1 english lesson')
      ) {
        return true;
      }
      if (normalizedTitle.includes('80%+') && safeScore >= 80) {
        return true;
      }
      return false;
    })
    .map((task) => task.id);
}
