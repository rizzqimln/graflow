import expansionData from './curriculumExpansion.json' with { type: 'json' };
import type { CefrLevel, CourseSection } from '../types/curriculum';

export type TrackId = 'Beginner' | 'Intermediate' | 'Advanced';

export interface CurriculumModule {
  num: string;
  title: string;
  summary: string;
  slug: string;
  section: CourseSection;
  cefrLevel: CefrLevel;
}

interface ExpansionTopic {
  title: string;
  titleId: string;
  summary: string;
  summaryId: string;
  correct: string;
  incorrect: string;
}

export const SECTION_ORDER: CourseSection[] = ['grammar', 'reading', 'vocabulary', 'writing'];
export const CEFR_LEVELS: CefrLevel[] = ['A1', 'A2', 'B1', 'B2', 'C1', 'C2'];
export const MODULES_PER_CEFR_LEVEL = 20;

const LEGACY_GRAMMAR: Record<TrackId, { band: string; modules: Omit<CurriculumModule, 'slug' | 'section' | 'cefrLevel'>[] }> = {
  Beginner: {
    band: 'A1–A2',
    modules: [
      { num: '01', title: 'Parts of Speech & Basic Word Order', summary: 'Nouns, verbs, adjectives, and clear Subject-Verb-Object sentences.' },
      { num: '02', title: 'The "To Be" Verb & Pronouns', summary: 'Mastering am / is / are, subject vs. object pronouns, and possessives.' },
      { num: '03', title: 'Present Simple vs. Present Continuous', summary: 'Daily routines and facts vs. actions happening right now.' },
      { num: '04', title: 'Past Simple (Regular & Irregular Verbs)', summary: 'Completed past events without mixing up verb forms.' },
      { num: '05', title: 'Articles & Core Prepositions', summary: 'When to use a, an, the and in, on, at for time and place.' },
      { num: '23', title: 'Everyday Grammar: Ordering Food & Drinks', summary: 'Polite orders with would like, countable and uncountable nouns, and café requests.' },
    ],
  },
  Intermediate: {
    band: 'B1–B2',
    modules: [
      { num: '06', title: 'Present Perfect vs. Past Simple', summary: 'Finished timestamps vs. experiences linked to the present.' },
      { num: '07', title: 'Subject-Verb Agreement', summary: 'Collective nouns, indefinite pronouns, and intervening phrases.' },
      { num: '08', title: 'Modals of Necessity, Advice & Possibility', summary: 'Nuances of must, have to, should, might, and could.' },
      { num: '09', title: 'Conditionals (Zero, First & Second)', summary: 'Accurate if-clauses for facts, plans, and hypotheticals.' },
      { num: '10', title: 'Active vs. Passive Voice', summary: 'Emphasizing the action or result in academic writing.' },
      { num: '24', title: 'Everyday Grammar: Making Plans & Invitations', summary: 'Present continuous for future plans, invitations, and polite rescheduling.' },
    ],
  },
  Advanced: {
    band: 'C1–C2',
    modules: [
      { num: '11', title: 'Relative Clauses & Sentence Combining', summary: 'Defining vs. non-defining clauses with who, which, that, and whose.' },
      { num: '12', title: 'Third & Mixed Conditionals', summary: 'Past regrets and cross-time cause-and-effect clauses.' },
      { num: '13', title: 'Parallel Structure & Modifiers', summary: 'Eliminating dangling modifiers and keeping formal prose balanced.' },
    ],
  },
};

const LEGACY_SKILLS: Record<'reading' | 'vocabulary' | 'writing', Omit<CurriculumModule, 'slug' | 'section' | 'cefrLevel'>[]> = {
  reading: [
    { num: '14', title: 'Reading for Main Ideas', summary: 'Find the topic sentence, main idea, and supporting details in short passages.' },
    { num: '15', title: 'Finding Details & Evidence', summary: 'Scan for facts, examples, and evidence that support the writer’s point.' },
    { num: '16', title: 'Inference & Author’s Purpose', summary: 'Read between the lines and identify why the writer chose each detail.' },
    { num: '25', title: 'Everyday Reading: Signs, Notices & Messages', summary: 'Read campus signs, notices, and chat messages to find key details.' },
    { num: '26', title: 'Everyday Reading: Travel Bookings & Confirmations', summary: 'Scan bookings and confirmations for times, prices, seat numbers, and rules.' },
  ],
  vocabulary: [
    { num: '17', title: 'Everyday Academic Words', summary: 'Use high-frequency words like improve, require, provide, avoid, and benefit.' },
    { num: '18', title: 'Word Forms & Collocations', summary: 'Choose the right noun, verb, or adjective form and natural word pairs.' },
    { num: '19', title: 'Precise Verbs & Academic Tone', summary: 'Replace vague verbs with precise academic choices and control tone.' },
    { num: '27', title: 'Everyday Words: Food, Shopping & Prices', summary: 'Use everyday words for meals, groceries, receipts, and paying.' },
    { num: '28', title: 'Everyday Words: Appointments, Email & Office Talk', summary: 'Learn words for schedules, rescheduling, deadlines, and follow-ups.' },
  ],
  writing: [
    { num: '20', title: 'Building Clear Paragraphs', summary: 'Write a strong topic sentence, supporting sentences, and a closing sentence.' },
    { num: '21', title: 'Linking Ideas with Transitions', summary: 'Connect sentences with contrast, cause, and addition transitions.' },
    { num: '22', title: 'Editing for Clarity & Conciseness', summary: 'Cut wordiness, fix ambiguity, and tighten formal sentences.' },
    { num: '29', title: 'Everyday Writing: Chats & Short Notes', summary: 'Write clear short messages, reminders, and notes for daily life.' },
    { num: '30', title: 'Everyday Writing: Emails & Requests', summary: 'Write polite emails for requests, bookings, and schedule changes.' },
  ],
};

const LEGACY_METADATA: Record<string, { slug: string; cefrLevel: CefrLevel }> = {
  '01': { slug: 'beg-1', cefrLevel: 'A1' },
  '02': { slug: 'beg-2', cefrLevel: 'A1' },
  '03': { slug: 'beg-3', cefrLevel: 'A1' },
  '04': { slug: 'beg-4', cefrLevel: 'A2' },
  '05': { slug: 'beg-5', cefrLevel: 'A2' },
  '06': { slug: 'int-1', cefrLevel: 'B1' },
  '07': { slug: 'int-2', cefrLevel: 'B1' },
  '08': { slug: 'int-3', cefrLevel: 'B1' },
  '09': { slug: 'int-4', cefrLevel: 'B2' },
  '10': { slug: 'int-5', cefrLevel: 'B2' },
  '11': { slug: 'adv-1', cefrLevel: 'C1' },
  '12': { slug: 'adv-2', cefrLevel: 'C1' },
  '13': { slug: 'adv-3', cefrLevel: 'C2' },
  '14': { slug: 'read-1', cefrLevel: 'A1' },
  '15': { slug: 'read-2', cefrLevel: 'A2' },
  '16': { slug: 'read-3', cefrLevel: 'B1' },
  '17': { slug: 'vocab-1', cefrLevel: 'A1' },
  '18': { slug: 'vocab-2', cefrLevel: 'A2' },
  '19': { slug: 'vocab-3', cefrLevel: 'B1' },
  '20': { slug: 'write-1', cefrLevel: 'A1' },
  '21': { slug: 'write-2', cefrLevel: 'A2' },
  '22': { slug: 'write-3', cefrLevel: 'B1' },
  '23': { slug: 'grammar-everyday-1', cefrLevel: 'A2' },
  '24': { slug: 'grammar-everyday-2', cefrLevel: 'B2' },
  '25': { slug: 'reading-everyday-1', cefrLevel: 'B2' },
  '26': { slug: 'reading-everyday-2', cefrLevel: 'C1' },
  '27': { slug: 'vocabulary-everyday-1', cefrLevel: 'B2' },
  '28': { slug: 'vocabulary-everyday-2', cefrLevel: 'C1' },
  '29': { slug: 'writing-everyday-1', cefrLevel: 'B2' },
  '30': { slug: 'writing-everyday-2', cefrLevel: 'C1' },
};

const legacyModules: CurriculumModule[] = [
  ...Object.values(LEGACY_GRAMMAR).flatMap(({ modules }) => modules.map((module) => ({ module, section: 'grammar' as const }))),
  ...Object.entries(LEGACY_SKILLS).flatMap(([section, modules]) => modules.map((module) => ({ module, section: section as CourseSection }))),
].map(({ module, section }) => {
  const metadata = LEGACY_METADATA[module.num];
  return { ...module, section, ...metadata };
});

const typedExpansion = expansionData as Record<CourseSection, Record<CefrLevel, ExpansionTopic[]>>;
const expandedModules: CurriculumModule[] = [];
let nextSortOrder = 31;

for (const section of SECTION_ORDER) {
  for (const level of CEFR_LEVELS) {
    for (const topic of typedExpansion[section][level]) {
      const sectionIndex = typedExpansion[section][level].indexOf(topic) + 1;
      expandedModules.push({
        num: String(nextSortOrder).padStart(2, '0'),
        title: topic.title,
        summary: topic.summary,
        slug: `cefr-${level.toLowerCase()}-${section}-${String(sectionIndex).padStart(2, '0')}`,
        section,
        cefrLevel: level,
      });
      nextSortOrder += 1;
    }
  }
}

export const CURRICULUM_MODULES = [...legacyModules, ...expandedModules].sort(
  (a, b) => Number(a.num) - Number(b.num)
);

export const GRAMMAR_CURRICULUM: Record<TrackId, { band: string; modules: CurriculumModule[] }> = {
  Beginner: {
    band: 'A1–A2',
    modules: CURRICULUM_MODULES.filter((module) => module.section === 'grammar' && ['A1', 'A2'].includes(module.cefrLevel)),
  },
  Intermediate: {
    band: 'B1–B2',
    modules: CURRICULUM_MODULES.filter((module) => module.section === 'grammar' && ['B1', 'B2'].includes(module.cefrLevel)),
  },
  Advanced: {
    band: 'C1–C2',
    modules: CURRICULUM_MODULES.filter((module) => module.section === 'grammar' && ['C1', 'C2'].includes(module.cefrLevel)),
  },
};

export const SKILL_MODULES: Record<'reading' | 'vocabulary' | 'writing', CurriculumModule[]> = {
  reading: CURRICULUM_MODULES.filter((module) => module.section === 'reading'),
  vocabulary: CURRICULUM_MODULES.filter((module) => module.section === 'vocabulary'),
  writing: CURRICULUM_MODULES.filter((module) => module.section === 'writing'),
};

export const CURRICULUM_ADDITIONS = typedExpansion;

export const SECTION_MODULE_COUNTS = Object.fromEntries(
  SECTION_ORDER.map((section) => [section, CURRICULUM_MODULES.filter((module) => module.section === section).length])
) as Record<CourseSection, number>;

export const CEFR_MODULE_COUNTS = Object.fromEntries(
  CEFR_LEVELS.map((level) => [level, CURRICULUM_MODULES.filter((module) => module.cefrLevel === level).length])
) as Record<CefrLevel, number>;

export const TOTAL_MODULES = CURRICULUM_MODULES.length;

export function normalizeCourseSection(value: string | null | undefined): CourseSection {
  return SECTION_ORDER.find((section) => section === value) ?? 'grammar';
}

export function getCourseCefrLevel(course: { slug: string; cefr_band: string }): CefrLevel | null {
  const exactLevel = CEFR_LEVELS.find((level) => level === course.cefr_band);
  if (exactLevel) return exactLevel;
  return CURRICULUM_MODULES.find((module) => module.slug === course.slug)?.cefrLevel ?? null;
}
