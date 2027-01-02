import type {
  CefrLevel,
  CourseSection,
  CourseStatus,
  DifficultyLevel,
  LessonSection,
  QuizQuestion,
} from './curriculum';

export interface Database {
  public: {
    Tables: {
      users: {
        Row: {
          id: string;
          full_name: string;
          proficiency_score: number;
          estimated_cefr: CefrLevel;
          estimated_toefl: string;
          reminder_enabled: boolean;
          reminder_time: string;
          created_at: string;
        };
        Insert: {
          id: string;
          full_name?: string;
          proficiency_score?: number;
          estimated_cefr?: CefrLevel;
          estimated_toefl?: string;
          reminder_enabled?: boolean;
          reminder_time?: string;
          created_at?: string;
        };
        Update: {
          id?: string;
          full_name?: string;
          proficiency_score?: number;
          estimated_cefr?: CefrLevel;
          estimated_toefl?: string;
          reminder_enabled?: boolean;
          reminder_time?: string;
          created_at?: string;
        };
        Relationships: [];
      };
      courses: {
        Row: {
          id: string;
          slug: string;
          sort_order: number;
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
          created_at: string;
        };
        Insert: {
          id?: string;
          slug: string;
          sort_order: number;
          title: string;
          description: string;
          section?: CourseSection;
          difficulty_level: DifficultyLevel;
          difficulty_weight: number;
          cefr_band: string;
          estimated_minutes?: number;
          grammar_tags?: string[];
          content_body?: LessonSection[];
          quiz_data?: QuizQuestion[];
          created_at?: string;
        };
        Update: {
          id?: string;
          slug?: string;
          sort_order?: number;
          title?: string;
          description?: string;
          section?: CourseSection;
          difficulty_level?: DifficultyLevel;
          difficulty_weight?: number;
          cefr_band?: string;
          estimated_minutes?: number;
          grammar_tags?: string[];
          content_body?: LessonSection[];
          quiz_data?: QuizQuestion[];
          created_at?: string;
        };
        Relationships: [];
      };
      doing_courses: {
        Row: {
          id: string;
          user_id: string;
          course_id: string;
          status: Exclude<CourseStatus, 'not_started'>;
          best_quiz_score: number;
          updated_at: string;
        };
        Insert: {
          id?: string;
          user_id: string;
          course_id: string;
          status?: Exclude<CourseStatus, 'not_started'>;
          best_quiz_score?: number;
          updated_at?: string;
        };
        Update: {
          id?: string;
          user_id?: string;
          course_id?: string;
          status?: Exclude<CourseStatus, 'not_started'>;
          best_quiz_score?: number;
          updated_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: 'doing_courses_user_id_fkey';
            columns: ['user_id'];
            isOneToOne: false;
            referencedRelation: 'users';
            referencedColumns: ['id'];
          },
          {
            foreignKeyName: 'doing_courses_course_id_fkey';
            columns: ['course_id'];
            isOneToOne: false;
            referencedRelation: 'courses';
            referencedColumns: ['id'];
          },
        ];
      };
      tasks_reminders: {
        Row: {
          id: string;
          user_id: string;
          title: string;
          description: string;
          is_completed: boolean;
          reminder_time: string | null;
          due_date: string;
          created_at: string;
        };
        Insert: {
          id?: string;
          user_id: string;
          title: string;
          description?: string;
          is_completed?: boolean;
          reminder_time?: string | null;
          due_date?: string;
          created_at?: string;
        };
        Update: {
          id?: string;
          user_id?: string;
          title?: string;
          description?: string;
          is_completed?: boolean;
          reminder_time?: string | null;
          due_date?: string;
          created_at?: string;
        };
        Relationships: [
          {
            foreignKeyName: 'tasks_reminders_user_id_fkey';
            columns: ['user_id'];
            isOneToOne: false;
            referencedRelation: 'users';
            referencedColumns: ['id'];
          },
        ];
      };
    };
    Views: Record<string, never>;
    Functions: Record<string, never>;
    Enums: Record<string, never>;
    CompositeTypes: Record<string, never>;
  };
}
