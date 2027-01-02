import { normalizeCourseSection } from '../lib/curriculumCatalog';
import { calculateProficiency, mergeBestQuizScore } from '../lib/proficiency';
import { requireSupabaseClient } from '../lib/supabase';
import type {
  Course,
  DailyTask,
  DoingCourse,
  ProficiencyResult,
  UserProfile,
} from '../types/curriculum';
import type { Database } from '../types/database';

type UserRow = Database['public']['Tables']['users']['Row'];
type CourseRow = Database['public']['Tables']['courses']['Row'];
type DoingCourseRow = Database['public']['Tables']['doing_courses']['Row'];
type TaskRow = Database['public']['Tables']['tasks_reminders']['Row'];

function normalizeTimeForUi(value: string | null | undefined, fallback = '19:30'): string {
  if (!value) return fallback;
  return value.slice(0, 5);
}

function getTodayIsoDate(): string {
  const now = new Date();
  const year = now.getFullYear();
  const month = String(now.getMonth() + 1).padStart(2, '0');
  const day = String(now.getDate()).padStart(2, '0');
  return `${year}-${month}-${day}`;
}

function mapCourseRow(row: CourseRow): Course {
  return {
    id: row.id,
    slug: row.slug,
    order: row.sort_order,
    title: row.title,
    description: row.description,
    section: normalizeCourseSection(row.section),
    difficulty_level: row.difficulty_level,
    difficulty_weight: Number(row.difficulty_weight),
    cefr_band: row.cefr_band,
    estimated_minutes: row.estimated_minutes,
    grammar_tags: row.grammar_tags ?? [],
    content_body: Array.isArray(row.content_body) ? row.content_body : [],
    quiz_data: Array.isArray(row.quiz_data) ? row.quiz_data : [],
  };
}

function mapDoingCourseRow(row: DoingCourseRow): DoingCourse {
  return {
    course_id: row.course_id,
    status: row.status,
    best_quiz_score: row.best_quiz_score,
    updated_at: row.updated_at,
  };
}

function mapTaskRow(row: TaskRow): DailyTask {
  return {
    id: row.id,
    title: row.title,
    description: row.description,
    is_completed: row.is_completed,
    reminder_time: normalizeTimeForUi(row.reminder_time),
    due_date: row.due_date,
  };
}

function mapUserProfile(row: UserRow, email: string): UserProfile {
  return {
    full_name: row.full_name,
    email,
    proficiency_score: Number(row.proficiency_score),
    estimated_cefr: row.estimated_cefr,
    estimated_toefl: row.estimated_toefl,
    reminder_enabled: row.reminder_enabled,
    reminder_time: normalizeTimeForUi(row.reminder_time),
  };
}

export async function fetchCourses(): Promise<Course[]> {
  const client = requireSupabaseClient();
  const { data, error } = await client
    .from('courses')
    .select('*')
    .order('sort_order', { ascending: true });

  if (error) {
    throw new Error(`Failed to load courses: ${error.message}`);
  }

  return (data ?? []).map(mapCourseRow);
}

export async function getUserProfile(userId: string, email: string): Promise<UserProfile> {
  const client = requireSupabaseClient();
  const { data, error } = await client
    .from('users')
    .select('*')
    .eq('id', userId)
    .maybeSingle();

  if (error) {
    throw new Error(`Failed to load user profile: ${error.message}`);
  }

  if (data) {
    return mapUserProfile(data, email);
  }

  const fallbackName = email.split('@')[0] || 'Learner';
  const { data: created, error: createError } = await client
    .from('users')
    .upsert({ id: userId, full_name: fallbackName }, { onConflict: 'id' })
    .select('*')
    .single();

  if (createError) {
    throw new Error(`Failed to initialize user profile: ${createError.message}`);
  }

  return mapUserProfile(created, email);
}

export async function updateUserProfile(
  userId: string,
  updates: Partial<
    Pick<
      UserProfile,
      | 'full_name'
      | 'proficiency_score'
      | 'estimated_cefr'
      | 'estimated_toefl'
      | 'reminder_enabled'
      | 'reminder_time'
    >
  >
): Promise<UserRow> {
  const client = requireSupabaseClient();
  const { data, error } = await client
    .from('users')
    .update(updates)
    .eq('id', userId)
    .select('*')
    .single();

  if (error) {
    throw new Error(`Failed to update profile: ${error.message}`);
  }

  return data;
}

export async function fetchDoingCourses(
  userId: string
): Promise<Record<string, DoingCourse>> {
  const client = requireSupabaseClient();
  const { data, error } = await client
    .from('doing_courses')
    .select('*')
    .eq('user_id', userId);

  if (error) {
    throw new Error(`Failed to load course progress: ${error.message}`);
  }

  return (data ?? []).reduce<Record<string, DoingCourse>>((acc, row) => {
    acc[row.course_id] = mapDoingCourseRow(row);
    return acc;
  }, {});
}

export async function markCourseInProgress(
  userId: string,
  courseId: string,
  existing?: DoingCourse
): Promise<DoingCourse> {
  if (existing) {
    return existing;
  }

  const client = requireSupabaseClient();
  const { data, error } = await client
    .from('doing_courses')
    .upsert(
      {
        user_id: userId,
        course_id: courseId,
        status: 'in_progress',
        best_quiz_score: 0,
      },
      { onConflict: 'user_id,course_id' }
    )
    .select('*')
    .single();

  if (error) {
    throw new Error(`Failed to start course: ${error.message}`);
  }

  return mapDoingCourseRow(data);
}

export async function saveQuizResultAndRecalculateRank(params: {
  userId: string;
  courseId: string;
  quizScore: number;
  courses: Course[];
  currentProgress: Record<string, DoingCourse>;
}): Promise<{
  record: DoingCourse;
  isNewBest: boolean;
  progressByCourseId: Record<string, DoingCourse>;
  proficiency: ProficiencyResult;
}> {
  const { userId, courseId, quizScore, courses, currentProgress } = params;
  const client = requireSupabaseClient();

  const merged = mergeBestQuizScore(currentProgress[courseId], courseId, quizScore);

  const { data, error } = await client
    .from('doing_courses')
    .upsert(
      {
        user_id: userId,
        course_id: courseId,
        status: 'completed',
        best_quiz_score: merged.record.best_quiz_score,
        updated_at: merged.record.updated_at,
      },
      { onConflict: 'user_id,course_id' }
    )
    .select('*')
    .single();

  if (error) {
    throw new Error(`Failed to save quiz score: ${error.message}`);
  }

  const savedRecord = mapDoingCourseRow(data);
  const progressByCourseId: Record<string, DoingCourse> = {
    ...currentProgress,
    [courseId]: savedRecord,
  };

  const proficiency = calculateProficiency(courses, progressByCourseId);

  await updateUserProfile(userId, {
    proficiency_score: proficiency.score,
    estimated_cefr: proficiency.cefr,
    estimated_toefl: proficiency.toeflRange,
  });

  return {
    record: savedRecord,
    isNewBest: merged.isNewBest,
    progressByCourseId,
    proficiency,
  };
}

export async function fetchDailyTasks(
  userId: string,
  dueDate = getTodayIsoDate()
): Promise<DailyTask[]> {
  const client = requireSupabaseClient();
  const { data, error } = await client
    .from('tasks_reminders')
    .select('*')
    .eq('user_id', userId)
    .eq('due_date', dueDate)
    .order('created_at', { ascending: true });

  if (error) {
    throw new Error(`Failed to load daily tasks: ${error.message}`);
  }

  return (data ?? []).map(mapTaskRow);
}

export async function ensureDefaultDailyTasks(
  userId: string,
  reminderTime = '19:30',
  dueDate = getTodayIsoDate()
): Promise<DailyTask[]> {
  const existing = await fetchDailyTasks(userId, dueDate);
  if (existing.length > 0) {
    return existing;
  }

  const client = requireSupabaseClient();
  const { error } = await client
    .from('tasks_reminders')
    .upsert(
      [
        {
          user_id: userId,
          title: 'Complete 1 English lesson',
          description: 'Read a bite-sized module and finish its end-of-lesson mini quiz.',
          is_completed: false,
          reminder_time: reminderTime,
          due_date: dueDate,
        },
        {
          user_id: userId,
          title: 'Score 80%+ on a mini quiz',
          description: 'Reinforce active recall and update your estimated CEFR score.',
          is_completed: false,
          reminder_time: reminderTime,
          due_date: dueDate,
        },
      ],
      { onConflict: 'user_id,due_date,title', ignoreDuplicates: true }
    );

  if (error) {
    throw new Error(`Failed to create default daily tasks: ${error.message}`);
  }

  return fetchDailyTasks(userId, dueDate);
}

export async function toggleDailyTask(
  userId: string,
  taskId: string,
  isCompleted: boolean
): Promise<DailyTask> {
  const client = requireSupabaseClient();
  const { data, error } = await client
    .from('tasks_reminders')
    .update({ is_completed: isCompleted })
    .eq('id', taskId)
    .eq('user_id', userId)
    .select('*')
    .single();

  if (error) {
    throw new Error(`Failed to update daily task: ${error.message}`);
  }

  return mapTaskRow(data);
}

export async function completeDailyTasks(
  userId: string,
  taskIds: string[]
): Promise<DailyTask[]> {
  if (taskIds.length === 0) {
    return [];
  }

  const client = requireSupabaseClient();
  const { data, error } = await client
    .from('tasks_reminders')
    .update({ is_completed: true })
    .eq('user_id', userId)
    .in('id', taskIds)
    .select('*');

  if (error) {
    throw new Error(`Failed to update completed daily tasks: ${error.message}`);
  }

  return (data ?? []).map(mapTaskRow);
}

export async function updateReminderSettings(
  userId: string,
  reminderEnabled: boolean,
  reminderTime: string,
  dueDate = getTodayIsoDate()
): Promise<void> {
  const client = requireSupabaseClient();

  await updateUserProfile(userId, {
    reminder_enabled: reminderEnabled,
    reminder_time: reminderTime,
  });

  const { error } = await client
    .from('tasks_reminders')
    .update({ reminder_time: reminderEnabled ? reminderTime : null })
    .eq('user_id', userId)
    .eq('due_date', dueDate);

  if (error) {
    throw new Error(`Failed to update task reminder time: ${error.message}`);
  }
}
