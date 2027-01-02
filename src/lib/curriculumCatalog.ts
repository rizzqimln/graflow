import type { CourseSection } from '../types/curriculum';

export type TrackId = 'Beginner' | 'Intermediate' | 'Advanced';

export interface CurriculumModule {
  num: string;
  title: string;
  summary: string;
}

export const GRAMMAR_CURRICULUM: Record<TrackId, { band: string; modules: CurriculumModule[] }> = {
  Beginner: {
    band: 'A1–A2',
    modules: [
      {
        num: '01',
        title: 'Parts of Speech & Basic Word Order',
        summary: 'Nouns, verbs, adjectives, and clear Subject-Verb-Object sentences.',
      },
      {
        num: '02',
        title: 'The "To Be" Verb & Pronouns',
        summary: 'Mastering am / is / are, subject vs. object pronouns, and possessives.',
      },
      {
        num: '03',
        title: 'Present Simple vs. Present Continuous',
        summary: 'Daily routines and facts vs. actions happening right now.',
      },
      {
        num: '04',
        title: 'Past Simple (Regular & Irregular Verbs)',
        summary: 'Completed past events without mixing up verb forms.',
      },
      {
        num: '05',
        title: 'Articles & Core Prepositions',
        summary: 'When to use a, an, the and in, on, at for time and place.',
      },
      {
        num: '23',
        title: 'Everyday Grammar: Ordering Food & Drinks',
        summary: 'Polite orders with would like, countable and uncountable nouns, and café requests.',
      },
    ],
  },
  Intermediate: {
    band: 'B1–B2',
    modules: [
      {
        num: '06',
        title: 'Present Perfect vs. Past Simple',
        summary: 'Finished timestamps vs. experiences linked to the present.',
      },
      {
        num: '07',
        title: 'Subject-Verb Agreement',
        summary: 'Collective nouns, indefinite pronouns, and intervening phrases.',
      },
      {
        num: '08',
        title: 'Modals of Necessity, Advice & Possibility',
        summary: 'Nuances of must, have to, should, might, and could.',
      },
      {
        num: '09',
        title: 'Conditionals (Zero, First & Second)',
        summary: 'Accurate if-clauses for facts, plans, and hypotheticals.',
      },
      {
        num: '10',
        title: 'Active vs. Passive Voice',
        summary: 'Emphasizing the action or result in academic writing.',
      },
      {
        num: '24',
        title: 'Everyday Grammar: Making Plans & Invitations',
        summary: 'Present continuous for future plans, invitations, and polite rescheduling.',
      },
    ],
  },
  Advanced: {
    band: 'C1–C2',
    modules: [
      {
        num: '11',
        title: 'Relative Clauses & Sentence Combining',
        summary: 'Defining vs. non-defining clauses with who, which, that, and whose.',
      },
      {
        num: '12',
        title: 'Third & Mixed Conditionals',
        summary: 'Past regrets and cross-time cause-and-effect clauses.',
      },
      {
        num: '13',
        title: 'Parallel Structure & Modifiers',
        summary: 'Eliminating dangling modifiers and keeping formal prose balanced.',
      },
    ],
  },
};

export const SKILL_MODULES: Record<'reading' | 'vocabulary' | 'writing', CurriculumModule[]> = {
  reading: [
    {
      num: '14',
      title: 'Reading for Main Ideas',
      summary: 'Find the topic sentence, main idea, and supporting details in short passages.',
    },
    {
      num: '15',
      title: 'Finding Details & Evidence',
      summary: 'Scan for facts, examples, and evidence that support the writer’s point.',
    },
    {
      num: '16',
      title: 'Inference & Author’s Purpose',
      summary: 'Read between the lines and identify why the writer chose each detail.',
    },
    {
      num: '25',
      title: 'Everyday Reading: Signs, Notices & Messages',
      summary: 'Read campus signs, notices, and chat messages to find key details.',
    },
    {
      num: '26',
      title: 'Everyday Reading: Travel Bookings & Confirmations',
      summary: 'Scan bookings and confirmations for times, prices, seat numbers, and rules.',
    },
  ],
  vocabulary: [
    {
      num: '17',
      title: 'Everyday Academic Words',
      summary: 'Use high-frequency words like improve, require, provide, avoid, and benefit.',
    },
    {
      num: '18',
      title: 'Word Forms & Collocations',
      summary: 'Choose the right noun, verb, or adjective form and natural word pairs.',
    },
    {
      num: '19',
      title: 'Precise Verbs & Academic Tone',
      summary: 'Replace vague verbs with precise academic choices and control tone.',
    },
    {
      num: '27',
      title: 'Everyday Words: Food, Shopping & Prices',
      summary: 'Use everyday words for meals, groceries, receipts, and paying.',
    },
    {
      num: '28',
      title: 'Everyday Words: Appointments, Email & Office Talk',
      summary: 'Learn words for schedules, rescheduling, deadlines, and follow-ups.',
    },
  ],
  writing: [
    {
      num: '20',
      title: 'Building Clear Paragraphs',
      summary: 'Write a strong topic sentence, supporting sentences, and a closing sentence.',
    },
    {
      num: '21',
      title: 'Linking Ideas with Transitions',
      summary: 'Connect sentences with contrast, cause, and addition transitions.',
    },
    {
      num: '22',
      title: 'Editing for Clarity & Conciseness',
      summary: 'Cut wordiness, fix ambiguity, and tighten formal sentences.',
    },
    {
      num: '29',
      title: 'Everyday Writing: Chats & Short Notes',
      summary: 'Write clear short messages, reminders, and notes for daily life.',
    },
    {
      num: '30',
      title: 'Everyday Writing: Emails & Requests',
      summary: 'Write polite emails for requests, bookings, and schedule changes.',
    },
  ],
};

export const SECTION_ORDER: CourseSection[] = ['grammar', 'reading', 'vocabulary', 'writing'];

export function normalizeCourseSection(value: string | null | undefined): CourseSection {
  return SECTION_ORDER.find((section) => section === value) ?? 'grammar';
}

export const SECTION_MODULE_COUNTS: Record<CourseSection, number> = {
  grammar: Object.values(GRAMMAR_CURRICULUM).reduce(
    (sum, track) => sum + track.modules.length,
    0
  ),
  reading: SKILL_MODULES.reading.length,
  vocabulary: SKILL_MODULES.vocabulary.length,
  writing: SKILL_MODULES.writing.length,
};

export const TOTAL_MODULES = SECTION_ORDER.reduce(
  (sum, section) => sum + SECTION_MODULE_COUNTS[section],
  0
);
