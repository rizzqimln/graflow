import { type MouseEvent } from 'react';
import { ArrowDown, ArrowLeft, BookOpen, CheckCircle2, Clock, Lightbulb, XCircle } from 'lucide-react';
import { MiniQuiz } from '../components/quiz/MiniQuiz';
import { Badge } from '../components/ui/Badge';
import { Button } from '../components/ui/Button';
import { GlassCard } from '../components/ui/GlassCard';
import { InlineAlert } from '../components/ui/InlineAlert';
import { calculateLessonXp } from '../lib/gamification';
import { useLanguage } from '../lib/i18nContext';
import { formatCopy } from '../lib/i18nHelpers';
import { buildLessonGuide } from '../lib/lessonGuide';
import type { Course, ProficiencyResult } from '../types/curriculum';

export interface LessonPageProps {
  course: Course;
  previousBestScore: number | null;
  hasNextCourse: boolean;
  errorMessage?: string | null;
  onDismissError?: () => void;
  onBackToDashboard: () => void;
  onQuizComplete: (courseId: string, score: number) => Promise<{
    updatedProficiency: ProficiencyResult;
    isNewBest: boolean;
    bestScore: number;
    completedTaskTitles?: string[];
  }>;
  onNextCourse: () => void;
}

function getScrollBehavior(): ScrollBehavior {
  return window.matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth';
}

function isDuplicateText(a: string, b: string): boolean {
  const normA = a.trim().toLowerCase().replace(/[^a-z0-9\s]/g, '');
  const normB = b.trim().toLowerCase().replace(/[^a-z0-9\s]/g, '');
  if (!normA || !normB) return false;
  if (normA === normB) return true;
  const wordsA = new Set(normA.split(/\s+/).filter((w) => w.length > 2));
  const wordsB = new Set(normB.split(/\s+/).filter((w) => w.length > 2));
  if (wordsA.size === 0 || wordsB.size === 0) return false;
  let overlap = 0;
  for (const word of wordsA) {
    if (wordsB.has(word)) overlap += 1;
  }
  return overlap / Math.min(wordsA.size, wordsB.size) >= 0.7;
}

export function LessonPage({
  course,
  previousBestScore,
  hasNextCourse,
  errorMessage = null,
  onDismissError,
  onBackToDashboard,
  onQuizComplete,
  onNextCourse,
}: LessonPageProps) {
  const { copy, language } = useLanguage();
  const maxXp = calculateLessonXp(100, course.difficulty_weight);
  const guide = buildLessonGuide(course, language);

  const scrollToId = (id: string) => {
    document.getElementById(id)?.scrollIntoView({ behavior: getScrollBehavior() });
  };

  const handleBackClick = (event: MouseEvent<HTMLAnchorElement>) => {
    if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey || event.button !== 0) {
      return;
    }
    event.preventDefault();
    onBackToDashboard();
  };

  const handleOutlineClick = (event: MouseEvent<HTMLAnchorElement>, id: string) => {
    if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey || event.button !== 0) {
      return;
    }
    event.preventDefault();
    scrollToId(id);
  };

  return (
    <div className="mx-auto flex w-full max-w-[1072px] flex-col gap-6">
      {errorMessage ? (
        <InlineAlert
          tone="error"
          className="flex flex-col items-start justify-between gap-3 sm:flex-row sm:items-center"
        >
          <p>{errorMessage}</p>
          {onDismissError ? (
            <Button variant="default" onClick={onDismissError} className="shrink-0">
              {copy.common.dismiss}
            </Button>
          ) : null}
        </InlineAlert>
      ) : null}

      <div className="flex flex-col gap-4">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <a
            href="/dashboard"
            onClick={handleBackClick}
            className="inline-flex min-h-[44px] items-center gap-1.5 rounded-[6px] px-1 text-[13px] font-medium text-text-secondary transition-colors hover:text-text-primary md:min-h-[34px]"
          >
            <ArrowLeft className="h-3.5 w-3.5" aria-hidden="true" />
            <span>{copy.lesson.back}</span>
          </a>

          <div className="flex flex-wrap items-center gap-2">
            <Badge tone="neutral">{copy.sections[course.section]}</Badge>
            <Badge tone="accent" mono>
              {copy.tracks[course.difficulty_level]} · {course.cefr_band}
            </Badge>
            <span className="inline-flex items-center gap-1 text-xs text-text-secondary">
              <Clock className="h-3 w-3" aria-hidden="true" />
              {formatCopy(copy.lesson.minRead, { count: course.estimated_minutes })}
            </span>
            <Badge tone="neutral" mono>
              {formatCopy(copy.lesson.xpUpTo, { xp: maxXp })}
            </Badge>
          </div>
        </div>

        <div className="flex flex-col gap-2">
          <div className="flex flex-wrap items-center gap-2">
            <span className="font-mono text-xs font-semibold text-text-secondary">
              {formatCopy(copy.lesson.module, { number: String(course.order).padStart(2, '0') })}
            </span>
            {course.grammar_tags.map((tag) => (
              <Badge key={tag} tone="neutral" mono className="font-medium">
                {tag}
              </Badge>
            ))}
          </div>
          <h1 className="text-[28px] font-bold leading-[1.2] tracking-tight text-text-primary">
            {course.title}
          </h1>
          <p className="max-w-[720px] text-sm leading-[1.55] text-text-secondary">
            {course.description}
          </p>
          {previousBestScore !== null && previousBestScore > 0 ? (
            <p className="font-mono text-xs text-status-correct">
              {formatCopy(copy.lesson.previousBest, { score: previousBestScore })}
            </p>
          ) : null}
        </div>
      </div>

      <div className="grid grid-cols-1 gap-6 lg:grid-cols-[232px_minmax(0,1fr)]">
        <aside className="hidden lg:sticky lg:top-[84px] lg:flex lg:flex-col lg:self-start">
          <GlassCard className="flex flex-col gap-3">
            <h2 className="text-xs font-semibold text-text-secondary">{copy.lesson.outline}</h2>
            <nav aria-label={copy.lesson.outlineLabel}>
              <ol className="flex flex-col gap-2">
                <li>
                  <a
                    href="#lesson-overview"
                    onClick={(event) => handleOutlineClick(event, 'lesson-overview')}
                    className="flex gap-2 rounded-[6px] py-0.5 text-[13px] leading-[1.4] text-text-secondary transition-colors hover:text-text-primary"
                  >
                    <BookOpen className="mt-0.5 h-3.5 w-3.5 shrink-0 text-accent-text" aria-hidden="true" />
                    <span>{copy.lesson.overviewHeading}</span>
                  </a>
                </li>
                {course.content_body.map((section, index) => (
                  <li key={section.heading}>
                    <a
                      href={`#lesson-section-${index + 1}`}
                      onClick={(event) => handleOutlineClick(event, `lesson-section-${index + 1}`)}
                      className="flex gap-2 rounded-[6px] py-0.5 text-[13px] leading-[1.4] text-text-secondary transition-colors hover:text-text-primary"
                    >
                      <span className="font-mono text-xs text-accent-text">
                        {String(index + 1).padStart(2, '0')}
                      </span>
                      <span>{section.heading}</span>
                    </a>
                  </li>
                ))}
                <li className="border-t border-border-subtle pt-2">
                  <a
                    href="#mini-quiz"
                    onClick={(event) => handleOutlineClick(event, 'mini-quiz')}
                    className="flex gap-2 rounded-[6px] py-0.5 text-[13px] font-medium leading-[1.4] text-text-primary transition-colors hover:text-accent-text"
                  >
                    <CheckCircle2 className="mt-0.5 h-3.5 w-3.5 shrink-0 text-status-correct" aria-hidden="true" />
                    <span>
                      {formatCopy(copy.lesson.exerciseOutline, { count: course.quiz_data.length })}
                    </span>
                  </a>
                </li>
              </ol>
            </nav>
            <Button
              variant="primary"
              onClick={() => scrollToId('mini-quiz')}
              className="mt-1 w-full"
            >
              <ArrowDown className="h-3.5 w-3.5" aria-hidden="true" />
              <span>{copy.lesson.jumpToExercise}</span>
            </Button>
          </GlassCard>
        </aside>

        <div className="flex min-w-0 flex-col gap-5 lg:max-w-[820px]">
          <GlassCard id="lesson-overview" className="scroll-mt-24 flex flex-col gap-3.5">
            <div className="flex items-center gap-2">
              <BookOpen className="h-4 w-4 shrink-0 text-accent-text" strokeWidth={1.75} aria-hidden="true" />
              <h2 className="text-lg font-semibold leading-[1.3] text-text-primary">
                {copy.lesson.overviewHeading}
              </h2>
            </div>

            <p className="text-sm leading-[1.65] text-text-secondary">{guide.whatYouLearn}</p>

            <div className="grid grid-cols-1 gap-3 border-t border-border-subtle pt-3 sm:grid-cols-2">
              <div className="flex flex-col gap-1">
                <span className="text-xs font-semibold text-accent-text">
                  {copy.lesson.whyItMattersLabel}
                </span>
                <p className="text-[13px] leading-[1.55] text-text-primary">{guide.whyItMatters}</p>
              </div>
              <div className="flex flex-col gap-1">
                <span className="text-xs font-semibold text-accent-text">
                  {copy.lesson.watchOutLabel}
                </span>
                <p className="text-[13px] leading-[1.55] text-text-primary">{guide.mistakeHint}</p>
              </div>
            </div>
          </GlassCard>

          {course.content_body.map((section, index) => {
            const uniqueKeyPoints = (section.keyPoints ?? []).filter(
              (point) => !guide.needsExpandedExplanation || !isDuplicateText(point, section.body)
            );
            const showHowToSteps = guide.needsExpandedExplanation && index === 0;

            return (
              <GlassCard
                key={section.heading}
                id={`lesson-section-${index + 1}`}
                className="scroll-mt-24 flex flex-col gap-4"
              >
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <h2 className="text-xl font-semibold leading-[1.3] text-text-primary">
                    {section.heading}
                  </h2>
                  <Badge tone="accent" mono>
                    {section.tag}
                  </Badge>
                </div>

                <p className="text-sm leading-[1.65] text-text-primary">{section.body}</p>

                {showHowToSteps ? (
                  <div className="flex flex-col gap-2 rounded-[6px] border border-border-subtle bg-bg-main/70 p-3.5">
                    <span className="flex items-center gap-1.5 text-xs font-semibold text-accent-text">
                      <Lightbulb className="h-3.5 w-3.5 shrink-0" strokeWidth={1.75} aria-hidden="true" />
                      <span>{copy.lesson.howToStudyLabel}</span>
                    </span>
                    <ol className="flex flex-col gap-2 pl-5 text-[13px] leading-[1.55] text-text-secondary list-decimal">
                      {guide.steps.map((step) => (
                        <li key={step} className="pl-1 text-text-primary">
                          {step}
                        </li>
                      ))}
                    </ol>
                  </div>
                ) : null}

                {section.passage ? (
                  <div className="flex flex-col gap-1.5 rounded-[6px] bg-bg-main/80 p-3.5">
                    <span className="font-mono text-xs font-semibold text-accent-text">
                      {copy.lesson.passageLabel}
                    </span>
                    <p className="text-sm leading-[1.65] text-text-primary">{section.passage}</p>
                  </div>
                ) : null}

                {uniqueKeyPoints.length > 0 ? (
                  <div className="flex flex-col gap-2">
                    <span className="font-mono text-xs font-semibold text-accent-text">
                      {copy.lesson.keyPointsLabel}
                    </span>
                    <ul className="flex flex-col gap-1.5">
                      {uniqueKeyPoints.map((point) => (
                        <li key={point} className="flex items-start gap-2 text-sm text-text-primary">
                          <CheckCircle2
                            className="mt-0.5 h-4 w-4 shrink-0 text-status-correct"
                            aria-hidden="true"
                          />
                          <span>{point}</span>
                        </li>
                      ))}
                    </ul>
                  </div>
                ) : null}

                {section.vocabulary && section.vocabulary.length > 0 ? (
                  <div className="flex flex-col gap-2">
                    <span className="font-mono text-xs font-semibold text-accent-text">
                      {copy.lesson.vocabularyLabel}
                    </span>
                    <dl className="grid grid-cols-1 gap-2 sm:grid-cols-2">
                      {section.vocabulary.map((item) => (
                        <div
                          key={item.term}
                          className="flex flex-col gap-0.5 rounded-[6px] border border-border-subtle bg-glass-surface p-3"
                        >
                          <dt className="font-mono text-[13px] font-semibold text-text-primary">
                            {item.term}
                          </dt>
                          <dd className="text-[13px] leading-[1.45] text-text-secondary">
                            {item.meaning}
                          </dd>
                        </div>
                      ))}
                    </dl>
                  </div>
                ) : null}

                {section.examples && section.examples.length > 0 ? (
                  <div className="flex flex-col gap-3">
                    <span className="font-mono text-xs font-semibold text-accent-text">
                      {copy.lesson.examplesLabel}
                    </span>
                    {section.examples.map((example, idx) => {
                      const noteDuplicatesBody =
                        guide.needsExpandedExplanation && isDuplicateText(example.note, section.body);
                      return (
                        <div
                          key={example.correct}
                          className={`grid grid-cols-1 gap-2 md:grid-cols-2 ${
                            idx > 0 ? 'border-t border-border-subtle pt-3' : ''
                          }`}
                        >
                          <div className="flex items-start gap-2 rounded-[6px] border border-status-correct/30 bg-status-correct/10 p-2.5">
                            <CheckCircle2 className="mt-0.5 h-4 w-4 shrink-0 text-status-correct" aria-hidden="true" />
                            <div className="flex flex-col gap-0.5">
                              <span className="font-mono text-xs font-semibold text-status-correct">
                                {copy.lesson.correct}
                              </span>
                              <span className="text-[13px] font-medium text-text-primary">
                                {example.correct}
                              </span>
                            </div>
                          </div>

                          <div className="flex items-start gap-2 rounded-[6px] border border-status-incorrect/30 bg-status-incorrect/10 p-2.5">
                            <XCircle className="mt-0.5 h-4 w-4 shrink-0 text-status-incorrect-text" aria-hidden="true" />
                            <div className="flex flex-col gap-0.5">
                              <span className="font-mono text-xs font-semibold text-status-incorrect-text">
                                {copy.lesson.incorrect}
                              </span>
                              <span className="text-[13px] font-medium text-text-primary">
                                {example.incorrect}
                              </span>
                            </div>
                          </div>

                          {!noteDuplicatesBody && example.note ? (
                            <p className="text-xs leading-[1.45] text-text-secondary md:col-span-2">
                              {example.note}
                            </p>
                          ) : null}
                        </div>
                      );
                    })}
                  </div>
                ) : null}
              </GlassCard>
            );
          })}

          <section id="mini-quiz" aria-labelledby="exercise-heading" className="scroll-mt-24 flex flex-col gap-3 border-t border-border-subtle pt-6">
            <div className="flex flex-col gap-1">
              <h2 id="exercise-heading" className="text-xl font-semibold leading-[1.3] text-text-primary">
                {copy.lesson.exerciseHeading}
              </h2>
              <p className="text-[13px] leading-[1.55] text-text-secondary">
                {formatCopy(copy.lesson.exerciseBody, { count: course.quiz_data.length })}
              </p>
            </div>

            <MiniQuiz
              courseId={course.id}
              questions={course.quiz_data}
              hasNextCourse={hasNextCourse}
              difficultyWeight={course.difficulty_weight}
              onComplete={(score) => onQuizComplete(course.id, score)}
              onBackToDashboard={onBackToDashboard}
              onNextCourse={onNextCourse}
            />
          </section>

          <p className="text-xs leading-[1.45] text-text-secondary">{copy.lesson.disclaimer}</p>
        </div>
      </div>
    </div>
  );
}
