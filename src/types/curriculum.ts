export type DifficultyLevel = 'Beginner' | 'Intermediate' | 'Advanced';

export type CourseSection = 'grammar' | 'reading' | 'vocabulary' | 'writing';

export type CourseStatus = 'not_started' | 'in_progress' | 'completed';

export type CefrLevel = 'A1' | 'A2' | 'B1' | 'B2' | 'C1' | 'C2';

export type AppRoute = 'landing' | 'auth' | 'dashboard' | 'lesson';

export interface LessonExample {
  correct: string;
  incorrect: string;
  note: string;
}

export interface LessonVocabularyItem {
  term: string;
  meaning: string;
}

export interface LessonSection {
  heading: string;
  body: string;
  tag: string;
  examples: LessonExample[];
  passage?: string;
  keyPoints?: string[];
  vocabulary?: LessonVocabularyItem[];
}

export interface QuizQuestion {
  id: string;
  prompt: string;
  options: string[];
  correctIndex: number;
  explanation: string;
}

export interface Course {
  id: string;
  slug: string;
  order: number;
  title: string;
  description: string;
  section: CourseSection;
  difficulty_level: DifficultyLevel;
  difficulty_weight: number;
  cefr_band: string;
  estimated_minutes: number;
  grammar_tags: string[];
  content_body: LessonSection[];
  quiz_data: QuizQuestion[];
}

export interface DoingCourse {
  course_id: string;
  status: Exclude<CourseStatus, 'not_started'>;
  best_quiz_score: number;
  updated_at: string;
}

export interface DailyTask {
  id: string;
  title: string;
  description: string;
  is_completed: boolean;
  reminder_time: string;
  due_date: string;
}

export interface ProficiencyResult {
  score: number;
  cefr: CefrLevel;
  toeflRange: string;
  profileLabel: string;
}

export interface UserProfile {
  full_name: string;
  email: string;
  proficiency_score: number;
  estimated_cefr: CefrLevel;
  estimated_toefl: string;
  reminder_enabled: boolean;
  reminder_time: string;
}
