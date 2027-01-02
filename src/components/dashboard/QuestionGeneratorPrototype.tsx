import { useMemo, useState } from 'react';
import { ArrowRight, CheckCircle2, RotateCcw, XCircle } from 'lucide-react';
import { CEFR_LEVELS, SECTION_ORDER, getCourseCefrLevel } from '../../lib/curriculumCatalog';
import { useLanguage } from '../../lib/i18nContext';
import { formatCopy } from '../../lib/i18nHelpers';
import type { CefrLevel, Course, CourseSection } from '../../types/curriculum';
import { Badge } from '../ui/Badge';
import { Button } from '../ui/Button';
import { EmptyState } from '../ui/EmptyState';
import { InlineAlert } from '../ui/InlineAlert';
import { ProgressBar } from '../ui/ProgressBar';
import { SegmentedControl } from '../ui/SegmentedControl';
import { Skeleton } from '../ui/Skeleton';

interface QuestionGeneratorPrototypeProps {
  courses: Course[];
  isLoading: boolean;
}

type QuestionFormat = 'multiple-choice' | 'true-false' | 'mixed';
type QuestionCount = '3' | '5' | '10';
type LevelPreference = 'all' | CefrLevel;
type SectionPreference = 'all' | CourseSection;

interface GeneratedQuestion {
  id: string;
  courseTitle: string;
  cefrLevel: string;
  section: CourseSection;
  prompt: string;
  options: string[];
  correctIndex: number;
  explanation: string;
}

function shuffle<T>(items: T[]): T[] {
  const next = [...items];
  for (let i = next.length - 1; i > 0; i -= 1) {
    const j = Math.floor(Math.random() * (i + 1));
    [next[i], next[j]] = [next[j], next[i]];
  }
  return next;
}

// Local practice sets draw strictly from loaded curriculum items without modifying saved quiz scores.
function buildQuestionPool(
  courses: Course[],
  format: QuestionFormat,
  tfPromptTemplate: string,
  trueLabel: string,
  falseLabel: string
): GeneratedQuestion[] {
  const mcItems: GeneratedQuestion[] = [];
  const tfItems: GeneratedQuestion[] = [];

  for (const course of courses) {
    const cefrLevel = getCourseCefrLevel(course) ?? course.cefr_band;
    if (format === 'multiple-choice' || format === 'mixed') {
      for (const question of course.quiz_data) {
        mcItems.push({
          id: `${course.id}-${question.id}`,
          courseTitle: course.title,
          cefrLevel,
          section: course.section,
          prompt: question.prompt,
          options: question.options,
          correctIndex: question.correctIndex,
          explanation: question.explanation,
        });
      }
    }

    if (format === 'true-false' || format === 'mixed') {
      const examples = course.content_body.flatMap((section) => section.examples);
      examples.forEach((example, idx) => {
        const statementIsCorrect = (idx + course.order) % 2 === 0;
        tfItems.push({
          id: `${course.id}-tf-${idx}`,
          courseTitle: course.title,
          cefrLevel,
          section: course.section,
          prompt: formatCopy(tfPromptTemplate, {
            sentence: statementIsCorrect ? example.correct : example.incorrect,
          }),
          options: [trueLabel, falseLabel],
          correctIndex: statementIsCorrect ? 0 : 1,
          explanation: example.note,
        });
      });
    }
  }

  return shuffle([...mcItems, ...tfItems]);
}

export function QuestionGeneratorPrototype({ courses, isLoading }: QuestionGeneratorPrototypeProps) {
  const { copy } = useLanguage();
  const [levelPref, setLevelPref] = useState<LevelPreference>('all');
  const [sectionPref, setSectionPref] = useState<SectionPreference>('all');
  const [formatPref, setFormatPref] = useState<QuestionFormat>('mixed');
  const [countPref, setCountPref] = useState<QuestionCount>('5');

  const [sessionQuestions, setSessionQuestions] = useState<GeneratedQuestion[]>([]);
  const [currentIndex, setCurrentIndex] = useState(0);
  const [selectedOption, setSelectedOption] = useState<number | null>(null);
  const [correctCount, setCorrectCount] = useState(0);
  const [finished, setFinished] = useState(false);

  const matchingCourses = useMemo(
    () =>
      courses.filter((course) => {
        const levelMatch = levelPref === 'all' || getCourseCefrLevel(course) === levelPref;
        const sectionMatch = sectionPref === 'all' || course.section === sectionPref;
        return levelMatch && sectionMatch;
      }),
    [courses, levelPref, sectionPref]
  );

  const availablePoolCount = useMemo(
    () =>
      matchingCourses.reduce((total, course) => {
        const mcCount =
          formatPref === 'multiple-choice' || formatPref === 'mixed' ? course.quiz_data.length : 0;
        const tfCount =
          formatPref === 'true-false' || formatPref === 'mixed'
            ? course.content_body.reduce((sum, sec) => sum + sec.examples.length, 0)
            : 0;
        return total + mcCount + tfCount;
      }, 0),
    [formatPref, matchingCourses]
  );

  const generateSet = () => {
    const pool = buildQuestionPool(
      matchingCourses,
      formatPref,
      copy.dashboard.questionGeneratorTrueFalsePrompt,
      copy.dashboard.questionGeneratorTrue,
      copy.dashboard.questionGeneratorFalse
    );
    const limit = Number(countPref);
    setSessionQuestions(pool.slice(0, limit));
    setCurrentIndex(0);
    setSelectedOption(null);
    setCorrectCount(0);
    setFinished(false);
  };

  const resetPreferences = () => {
    setLevelPref('all');
    setSectionPref('all');
    setFormatPref('mixed');
    setCountPref('5');
    setSessionQuestions([]);
    setCurrentIndex(0);
    setSelectedOption(null);
    setCorrectCount(0);
    setFinished(false);
  };

  const currentQuestion = sessionQuestions[currentIndex];
  const hasAnswered = selectedOption !== null;
  const isCorrect = hasAnswered && selectedOption === currentQuestion?.correctIndex;

  const handleAnswer = (optionIndex: number) => {
    if (hasAnswered || !currentQuestion) return;
    setSelectedOption(optionIndex);
    if (optionIndex === currentQuestion.correctIndex) {
      setCorrectCount((prev) => prev + 1);
    }
  };

  const handleNext = () => {
    if (currentIndex + 1 >= sessionQuestions.length) {
      setFinished(true);
      return;
    }
    setCurrentIndex((prev) => prev + 1);
    setSelectedOption(null);
  };

  return (
    <section
      id="practice-generator"
      aria-labelledby="practice-generator-heading"
      className="glass-card scroll-mt-24 flex flex-col gap-4 p-[18px]"
    >
      <div className="flex flex-col justify-between gap-2 sm:flex-row sm:items-start">
        <div className="flex min-w-0 flex-col gap-1">
          <h2
            id="practice-generator-heading"
            className="text-base font-semibold leading-[1.4] text-text-primary"
          >
            {copy.dashboard.questionGeneratorTitle}
          </h2>
          <p className="text-[13px] leading-[1.45] text-text-secondary">
            {copy.dashboard.questionGeneratorDescription}
          </p>
        </div>
        <span className="shrink-0 text-xs text-text-secondary sm:max-w-[260px] sm:text-right">
          {copy.dashboard.questionGeneratorNote}
        </span>
      </div>

      {isLoading ? (
        <div
          className="grid grid-cols-1 gap-3 sm:grid-cols-2 lg:grid-cols-4"
          role="status"
          aria-label={copy.dashboard.questionGeneratorLoading}
        >
          <Skeleton className="h-[38px] w-full" />
          <Skeleton className="h-[38px] w-full" />
          <Skeleton className="h-[38px] w-full" />
          <Skeleton className="h-[38px] w-full" />
          <span className="sr-only">{copy.dashboard.questionGeneratorLoading}</span>
        </div>
      ) : (
        <div className="flex flex-col gap-4">
          <div className="grid grid-cols-1 gap-3 border-t border-border-subtle pt-4 sm:grid-cols-2 lg:grid-cols-[minmax(140px,1fr)_minmax(140px,1fr)_auto_auto_auto] lg:items-end">
            <div className="flex min-w-0 flex-col gap-1">
              <label
                htmlFor="practice-pref-level"
                className="text-xs font-medium text-text-primary"
              >
                {copy.dashboard.questionGeneratorLevel}
              </label>
              <select
                id="practice-pref-level"
                value={levelPref}
                onChange={(event) => {
                  setLevelPref(event.target.value as LevelPreference);
                  setSessionQuestions([]);
                }}
                className="input-glass min-h-[44px] w-full px-3 text-[16px] md:h-[38px] md:min-h-[38px] md:text-[13px]"
              >
                <option value="all">{copy.dashboard.allLevels}</option>
                {CEFR_LEVELS.map((level) => (
                  <option key={level} value={level}>
                    {level} · {copy.dashboard.levelDescriptions[level]}
                  </option>
                ))}
              </select>
            </div>

            <div className="flex min-w-0 flex-col gap-1">
              <label
                htmlFor="practice-pref-section"
                className="text-xs font-medium text-text-primary"
              >
                {copy.dashboard.questionGeneratorSection}
              </label>
              <select
                id="practice-pref-section"
                value={sectionPref}
                onChange={(event) => {
                  setSectionPref(event.target.value as SectionPreference);
                  setSessionQuestions([]);
                }}
                className="input-glass min-h-[44px] w-full px-3 text-[16px] md:h-[38px] md:min-h-[38px] md:text-[13px]"
              >
                <option value="all">{copy.sections.all}</option>
                {SECTION_ORDER.map((section) => (
                  <option key={section} value={section}>
                    {copy.sections[section]}
                  </option>
                ))}
              </select>
            </div>

            <div className="flex flex-col gap-1">
              <span className="text-xs font-medium text-text-primary">
                {copy.dashboard.questionGeneratorFormat}
              </span>
              <SegmentedControl
                options={[
                  { value: 'mixed', label: copy.dashboard.questionGeneratorMixed },
                  {
                    value: 'multiple-choice',
                    label: copy.dashboard.questionGeneratorMultipleChoice,
                  },
                  { value: 'true-false', label: copy.dashboard.questionGeneratorTrueFalse },
                ]}
                value={formatPref}
                onChange={(value) => {
                  setFormatPref(value);
                  setSessionQuestions([]);
                }}
                ariaLabel={copy.dashboard.questionGeneratorFormat}
                size="compact"
                className="[&>button]:md:h-[38px] [&>button]:md:min-h-[38px]"
              />
            </div>

            <div className="flex flex-col gap-1">
              <span className="text-xs font-medium text-text-primary">
                {copy.dashboard.questionGeneratorCount}
              </span>
              <SegmentedControl
                options={[
                  { value: '3', label: '3' },
                  { value: '5', label: '5' },
                  { value: '10', label: '10' },
                ]}
                value={countPref}
                onChange={(value) => {
                  setCountPref(value);
                  setSessionQuestions([]);
                }}
                ariaLabel={copy.dashboard.questionGeneratorCount}
                size="compact"
                className="[&>button]:md:h-[38px] [&>button]:md:min-h-[38px]"
              />
            </div>

            <Button
              variant="primary"
              disabled={availablePoolCount === 0}
              onClick={generateSet}
              className="w-full sm:col-span-2 lg:col-span-1 lg:h-[38px] lg:min-h-[38px] lg:w-auto"
            >
              {sessionQuestions.length > 0
                ? copy.dashboard.questionGeneratorRegenerate
                : copy.dashboard.questionGeneratorGenerate}
            </Button>
          </div>

          {availablePoolCount === 0 ? (
            <EmptyState
              plain
              headingLevel="h3"
              title={copy.dashboard.questionGeneratorEmptyTitle}
              description={copy.dashboard.questionGeneratorEmptyDescription}
              ctaLabel={copy.dashboard.questionGeneratorReset}
              onCtaClick={resetPreferences}
            />
          ) : finished ? (
            <InlineAlert
              tone="success"
              role="status"
              className="flex flex-col items-start justify-between gap-3 sm:flex-row sm:items-center"
            >
              <div className="flex flex-col gap-0.5">
                <h3 className="text-sm font-semibold text-status-correct">
                  {copy.dashboard.questionGeneratorSummaryTitle}
                </h3>
                <p className="text-[13px] text-text-primary">
                  {formatCopy(copy.dashboard.questionGeneratorSummaryBody, {
                    correct: correctCount,
                    total: sessionQuestions.length,
                    score: Math.round((correctCount / sessionQuestions.length) * 100),
                  })}
                </p>
              </div>
              <Button variant="primary" onClick={generateSet} className="w-full shrink-0 sm:w-auto">
                <RotateCcw className="h-3.5 w-3.5" aria-hidden="true" />
                <span>{copy.dashboard.questionGeneratorRetry}</span>
              </Button>
            </InlineAlert>
          ) : currentQuestion ? (
            <div className="flex flex-col gap-3 rounded-[8px] border border-border-subtle bg-bg-main/60 p-4">
              <div className="flex flex-wrap items-center justify-between gap-2 text-xs">
                <div className="flex flex-wrap items-center gap-2">
                  <span className="font-mono font-semibold text-accent-text">
                    {formatCopy(copy.dashboard.questionGeneratorProgress, {
                      current: currentIndex + 1,
                      total: sessionQuestions.length,
                    })}
                  </span>
                  <Badge tone="neutral" mono>
                    {currentQuestion.cefrLevel} · {copy.sections[currentQuestion.section]}
                  </Badge>
                </div>
                <span className="font-mono text-text-secondary">
                  {formatCopy(copy.dashboard.questionGeneratorScoreSoFar, {
                    count: correctCount,
                  })}
                </span>
              </div>

              <ProgressBar
                value={((currentIndex + (hasAnswered ? 1 : 0)) / sessionQuestions.length) * 100}
              />

              <p className="text-xs text-text-secondary">{currentQuestion.courseTitle}</p>
              <h3 className="text-base font-semibold leading-[1.4] text-text-primary">
                {currentQuestion.prompt}
              </h3>

              <div className="flex flex-col gap-2">
                {currentQuestion.options.map((option, optionIndex) => {
                  const isSelected = selectedOption === optionIndex;
                  const isCorrectOption = optionIndex === currentQuestion.correctIndex;
                  let stateClass =
                    'border-border-control bg-glass-surface text-text-primary hover:border-text-primary hover:bg-glass-surface-hover';
                  if (hasAnswered) {
                    if (isCorrectOption) {
                      stateClass = 'border-status-correct/60 bg-status-correct/15 text-text-primary';
                    } else if (isSelected) {
                      stateClass =
                        'border-status-incorrect/60 bg-status-incorrect/15 text-text-primary';
                    } else {
                      stateClass = 'border-border-subtle bg-surface-third/5 text-text-secondary';
                    }
                  }
                  return (
                    <button
                      key={`${currentQuestion.id}-${option}`}
                      type="button"
                      disabled={hasAnswered}
                      aria-pressed={isSelected}
                      onClick={() => handleAnswer(optionIndex)}
                      className={[
                        'flex min-h-[44px] w-full items-center justify-between gap-2.5 rounded-[6px] border px-3 py-2 text-left text-[13px] font-medium transition-colors',
                        stateClass,
                      ].join(' ')}
                    >
                      <span>{option}</span>
                      {hasAnswered && isCorrectOption ? (
                        <CheckCircle2
                          className="h-4 w-4 shrink-0 text-status-correct"
                          aria-hidden="true"
                        />
                      ) : hasAnswered && isSelected ? (
                        <XCircle
                          className="h-4 w-4 shrink-0 text-status-incorrect-text"
                          aria-hidden="true"
                        />
                      ) : null}
                    </button>
                  );
                })}
              </div>

              {hasAnswered ? (
                <InlineAlert
                  tone={isCorrect ? 'success' : 'error'}
                  role="status"
                  className="flex flex-col gap-2.5 sm:flex-row sm:items-center sm:justify-between"
                >
                  <div className="flex flex-col gap-0.5">
                    <span
                      className={`font-mono text-xs font-semibold ${
                        isCorrect ? 'text-status-correct' : 'text-status-incorrect-text'
                      }`}
                    >
                      {isCorrect
                        ? copy.dashboard.questionGeneratorCorrect
                        : copy.dashboard.questionGeneratorIncorrect}
                    </span>
                    <p className="text-[13px] leading-[1.45] text-text-primary">
                      {currentQuestion.explanation}
                    </p>
                  </div>
                  <Button
                    variant="primary"
                    onClick={handleNext}
                    className="w-full shrink-0 sm:w-auto"
                  >
                    <span>
                      {currentIndex + 1 >= sessionQuestions.length
                        ? copy.dashboard.questionGeneratorFinish
                        : copy.dashboard.questionGeneratorNext}
                    </span>
                    <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
                  </Button>
                </InlineAlert>
              ) : null}
            </div>
          ) : (
            <p className="text-[13px] text-text-secondary">
              {copy.dashboard.questionGeneratorChooseMaterial}
            </p>
          )}
        </div>
      )}
    </section>
  );
}
