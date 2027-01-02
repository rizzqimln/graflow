import type { Course, CourseSection, DailyTask, DoingCourse } from '../types/curriculum';

const CORE_SECTIONS: CourseSection[] = ['grammar', 'reading', 'vocabulary', 'writing'];

export const XP_PER_LEVEL = 200;
export const XP_PER_DAILY_TASK = 20;

export type MilestoneId =
  | 'first-step'
  | 'sharp-recall'
  | 'perfect-score'
  | 'daily-habit'
  | 'streak-3'
  | 'balanced-learner';

export interface MilestoneStatus {
  id: MilestoneId;
  earned: boolean;
  progress: number;
  target: number;
}

export interface GamificationSummary {
  totalXp: number;
  level: number;
  xpIntoLevel: number;
  xpToNextLevel: number;
  levelProgressPct: number;
  currentStreak: number;
  bestStreak: number;
  studiedToday: boolean;
  completedModules: number;
  earnedMilestonesCount: number;
  milestones: MilestoneStatus[];
}

function toLocalDateKey(value: Date | string): string | null {
  const date = typeof value === 'string' ? new Date(value) : value;
  if (Number.isNaN(date.getTime())) return null;
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, '0');
  const day = String(date.getDate()).padStart(2, '0');
  return `${year}-${month}-${day}`;
}

function shiftDateKey(dateKey: string, deltaDays: number): string {
  const [year, month, day] = dateKey.split('-').map(Number);
  const date = new Date(year, month - 1, day + deltaDays);
  return toLocalDateKey(date) as string;
}

export function calculateLessonXp(bestQuizScore: number, difficultyWeight: number): number {
  const clampedScore = Math.max(0, Math.min(100, Number.isFinite(bestQuizScore) ? bestQuizScore : 0));
  const weight = Number.isFinite(difficultyWeight) && difficultyWeight > 0 ? difficultyWeight : 1;
  const completionBase = Math.round(50 * weight);
  const accuracyBonus = Math.round(clampedScore * 0.5 * weight);
  return completionBase + accuracyBonus;
}

export function calculateStudyStreaks(
  activityTimestamps: string[],
  now: Date = new Date()
): { currentStreak: number; bestStreak: number; studiedToday: boolean } {
  const uniqueDays = new Set<string>();
  for (const raw of activityTimestamps) {
    const key = toLocalDateKey(raw);
    if (key) uniqueDays.add(key);
  }

  if (uniqueDays.size === 0) {
    return { currentStreak: 0, bestStreak: 0, studiedToday: false };
  }

  const todayKey = toLocalDateKey(now) as string;
  const yesterdayKey = shiftDateKey(todayKey, -1);
  const studiedToday = uniqueDays.has(todayKey);

  let currentStreak = 0;
  let cursor = studiedToday ? todayKey : uniqueDays.has(yesterdayKey) ? yesterdayKey : null;
  while (cursor && uniqueDays.has(cursor)) {
    currentStreak += 1;
    cursor = shiftDateKey(cursor, -1);
  }

  const sortedDays = [...uniqueDays].sort();
  let bestStreak = 0;
  let run = 0;
  let prev: string | null = null;
  for (const day of sortedDays) {
    if (prev && shiftDateKey(prev, 1) === day) {
      run += 1;
    } else {
      run = 1;
    }
    if (run > bestStreak) bestStreak = run;
    prev = day;
  }

  return { currentStreak, bestStreak, studiedToday };
}

export function calculateGamification(
  courses: Course[],
  progressByCourseId: Record<string, DoingCourse>,
  tasks: DailyTask[],
  now: Date = new Date()
): GamificationSummary {
  const courseById = new Map(courses.map((course) => [course.id, course]));
  const completedSections = new Set<CourseSection>();
  const activityDates: string[] = [];

  let courseXp = 0;
  let completedModules = 0;
  let highestQuizScore = 0;

  for (const record of Object.values(progressByCourseId)) {
    if (record.updated_at) activityDates.push(record.updated_at);
    if (record.status !== 'completed') continue;

    completedModules += 1;
    const score = Math.max(0, Math.min(100, record.best_quiz_score ?? 0));
    if (score > highestQuizScore) highestQuizScore = score;

    const course = courseById.get(record.course_id);
    if (course) {
      completedSections.add(course.section);
      courseXp += calculateLessonXp(score, course.difficulty_weight);
    } else {
      courseXp += calculateLessonXp(score, 1);
    }
  }

  const completedTasksCount = tasks.filter((task) => task.is_completed).length;
  if (completedTasksCount > 0) {
    const todayKey = toLocalDateKey(now);
    if (todayKey) activityDates.push(`${todayKey}T12:00:00`);
  }

  const totalXp = courseXp + completedTasksCount * XP_PER_DAILY_TASK;
  const level = Math.floor(totalXp / XP_PER_LEVEL) + 1;
  const xpIntoLevel = totalXp % XP_PER_LEVEL;
  const xpToNextLevel = XP_PER_LEVEL - xpIntoLevel;
  const levelProgressPct = Math.round((xpIntoLevel / XP_PER_LEVEL) * 100);

  const { currentStreak, bestStreak, studiedToday } = calculateStudyStreaks(activityDates, now);
  const allDailyTasksDone = tasks.length > 0 && completedTasksCount === tasks.length;

  const milestones: MilestoneStatus[] = [
    {
      id: 'first-step',
      earned: completedModules >= 1,
      progress: Math.min(completedModules, 1),
      target: 1,
    },
    {
      id: 'sharp-recall',
      earned: highestQuizScore >= 80,
      progress: Math.min(highestQuizScore, 80),
      target: 80,
    },
    {
      id: 'perfect-score',
      earned: highestQuizScore >= 100,
      progress: Math.min(highestQuizScore, 100),
      target: 100,
    },
    {
      id: 'daily-habit',
      earned: allDailyTasksDone,
      progress: completedTasksCount,
      target: Math.max(tasks.length, 1),
    },
    {
      id: 'streak-3',
      earned: bestStreak >= 3,
      progress: Math.min(bestStreak, 3),
      target: 3,
    },
    {
      id: 'balanced-learner',
      earned: CORE_SECTIONS.every((section) => completedSections.has(section)),
      progress: CORE_SECTIONS.filter((section) => completedSections.has(section)).length,
      target: CORE_SECTIONS.length,
    },
  ];

  return {
    totalXp,
    level,
    xpIntoLevel,
    xpToNextLevel,
    levelProgressPct,
    currentStreak,
    bestStreak,
    studiedToday,
    completedModules,
    earnedMilestonesCount: milestones.filter((item) => item.earned).length,
    milestones,
  };
}
