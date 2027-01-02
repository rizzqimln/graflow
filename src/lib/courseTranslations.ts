import type { Course, LessonSection } from '../types/curriculum';
import type { Language } from './i18n';
import type { CurriculumModule } from './curriculumCatalog';
import { ID_CATALOG } from './idContent/catalog';
import { ID_EVERYDAY } from './idContent/everyday';
import { ID_GRAMMAR } from './idContent/grammar';
import { ID_SKILLS } from './idContent/skills';
import type { IdCourseTranslation } from './idContent/types';

const ID_COURSES: Record<string, IdCourseTranslation> = {
  ...ID_GRAMMAR,
  ...ID_SKILLS,
  ...ID_EVERYDAY,
};

function localizeSection(section: LessonSection, translated: IdCourseTranslation): LessonSection {
  const entry = translated.sections[section.heading];
  if (!entry) return section;

  const next: LessonSection = {
    ...section,
    heading: entry.heading,
    body: entry.body,
    examples: section.examples.map((example) => ({
      ...example,
      note: entry.notes?.[example.correct] ?? example.note,
    })),
  };

  if (section.keyPoints) {
    next.keyPoints = section.keyPoints.map((point, index) => entry.keyPoints?.[index] ?? point);
  }

  if (section.vocabulary) {
    next.vocabulary = section.vocabulary.map((item) => ({
      term: item.term,
      meaning: entry.vocabulary?.[item.term] ?? item.meaning,
    }));
  }

  return next;
}

/**
 * Returns Indonesian titles, explanations, and quiz feedback while keeping English
 * example sentences, passages, vocabulary terms, and answer options intact.
 */
export function localizeCourse(course: Course, language: Language): Course {
  if (language !== 'id') return course;

  const translated = ID_COURSES[course.slug];
  if (!translated) return course;

  return {
    ...course,
    title: translated.title,
    description: translated.description,
    content_body: course.content_body.map((section) => localizeSection(section, translated)),
    quiz_data: course.quiz_data.map((question) => ({
      ...question,
      prompt: translated.quiz[question.id]?.prompt ?? question.prompt,
      explanation: translated.quiz[question.id]?.explanation ?? question.explanation,
    })),
  };
}

export function localizeCatalogModule(
  module: CurriculumModule,
  language: Language
): CurriculumModule {
  if (language !== 'id') return module;
  const entry = ID_CATALOG[module.num];
  return entry ? { ...module, title: entry.title, summary: entry.summary } : module;
}
