import { useCallback, useEffect, useState } from 'react';
import { ArrowRight, CheckCircle2, RotateCcw, XCircle } from 'lucide-react';
import { useLanguage } from '../../lib/i18nContext';
import { formatCopy, localizeTaskTitle } from '../../lib/i18nHelpers';
import { calculateLessonXp } from '../../lib/gamification';
import type { ProficiencyResult, QuizQuestion } from '../../types/curriculum';
import { Button } from '../ui/Button';
import { EmptyState } from '../ui/EmptyState';
import { GlassCard } from '../ui/GlassCard';
import { InlineAlert } from '../ui/InlineAlert';
import { ProgressBar } from '../ui/ProgressBar';
import { RankBadge } from '../ui/RankBadge';
import { Skeleton } from '../ui/Skeleton';

export interface MiniQuizProps {
  courseId: string;
  questions: QuizQuestion[];
  hasNextCourse: boolean;
  difficultyWeight?: number;
  onComplete: (score: number) => Promise<{
    updatedProficiency: ProficiencyResult;
    isNewBest: boolean;
    bestScore: number;
    completedTaskTitles?: string[];
  }>;
  onBackToDashboard: () => void;
  onNextCourse: () => void;
}

export function MiniQuiz({
  questions,
  hasNextCourse,
  difficultyWeight = 1,
  onComplete,
  onBackToDashboard,
  onNextCourse,
}: MiniQuizProps) {
  const { copy } = useLanguage();
  const [currentIndex, setCurrentIndex] = useState(0);
  const [selectedIndex, setSelectedIndex] = useState<number | null>(null);
  const [correctCount, setCorrectCount] = useState(0);
  const [currentCombo, setCurrentCombo] = useState(0);
  const [maxCombo, setMaxCombo] = useState(0);
  const [unansweredError, setUnansweredError] = useState<string | null>(null);
  const [isSaving, setIsSaving] = useState(false);
  const [saveError, setSaveError] = useState<string | null>(null);
  const [summary, setSummary] = useState<{
    score: number;
    updatedProficiency: ProficiencyResult;
    isNewBest: boolean;
    bestScore: number;
    completedTaskTitles?: string[];
  } | null>(null);

  const currentQuestion = questions[currentIndex];
  const hasAnswered = selectedIndex !== null;
  const isCorrect = hasAnswered && selectedIndex === currentQuestion?.correctIndex;

  const handleSelectOption = useCallback(
    (optionIndex: number) => {
      if (hasAnswered || !currentQuestion) {
        return;
      }
      setUnansweredError(null);
      setSelectedIndex(optionIndex);
      if (optionIndex === currentQuestion.correctIndex) {
        setCorrectCount((prev) => prev + 1);
        setCurrentCombo((prev) => {
          const next = prev + 1;
          setMaxCombo((best) => Math.max(best, next));
          return next;
        });
      } else {
        setCurrentCombo(0);
      }
    },
    [currentQuestion, hasAnswered]
  );

  const submitQuizScore = useCallback(
    async (percentage: number) => {
      setIsSaving(true);
      setSaveError(null);
      try {
        const result = await onComplete(percentage);
        setSummary({
          score: percentage,
          ...result,
        });
      } catch (err) {
        setSaveError(err instanceof Error ? err.message : copy.quiz.saveError);
      } finally {
        setIsSaving(false);
      }
    },
    [copy.quiz.saveError, onComplete]
  );

  const handleNext = useCallback(() => {
    if (!hasAnswered) {
      setUnansweredError(copy.quiz.selectError);
      return;
    }
    setUnansweredError(null);

    const isLast = currentIndex + 1 >= questions.length;
    if (isLast) {
      const percentage = Math.round((correctCount / questions.length) * 100);
      void submitQuizScore(percentage);
      return;
    }

    setCurrentIndex((prev) => prev + 1);
    setSelectedIndex(null);
  }, [copy.quiz.selectError, correctCount, currentIndex, hasAnswered, questions.length, submitQuizScore]);

  useEffect(() => {
    if (summary || isSaving || saveError || !currentQuestion) return;

    const onKeyDown = (event: KeyboardEvent) => {
      if (event.metaKey || event.ctrlKey || event.altKey) return;
      const target = event.target as HTMLElement | null;
      if (target && (target.tagName === 'INPUT' || target.tagName === 'TEXTAREA' || target.tagName === 'SELECT')) {
        return;
      }

      const num = Number(event.key);
      if (!hasAnswered && Number.isInteger(num) && num >= 1 && num <= currentQuestion.options.length) {
        event.preventDefault();
        handleSelectOption(num - 1);
      } else if (hasAnswered && event.key === 'Enter' && target?.tagName !== 'BUTTON') {
        event.preventDefault();
        handleNext();
      }
    };

    window.addEventListener('keydown', onKeyDown);
    return () => window.removeEventListener('keydown', onKeyDown);
  }, [currentQuestion, handleNext, handleSelectOption, hasAnswered, isSaving, saveError, summary]);

  const handleRetake = () => {
    setCurrentIndex(0);
    setSelectedIndex(null);
    setCorrectCount(0);
    setCurrentCombo(0);
    setMaxCombo(0);
    setUnansweredError(null);
    setSaveError(null);
    setSummary(null);
  };

  if (isSaving) {
    return (
      <GlassCard role="status" aria-label={copy.quiz.savingLabel} className="flex flex-col gap-4">
        <Skeleton className="h-[18px] w-[140px]" />
        <Skeleton className="h-7 w-2/3" />
        <Skeleton className="h-[72px] w-full" />
        <div className="flex gap-2">
          <Skeleton className="h-[38px] w-[140px]" />
          <Skeleton className="h-[38px] w-[140px]" />
        </div>
        <span className="sr-only">{copy.quiz.savingText}</span>
      </GlassCard>
    );
  }

  if (saveError) {
    const percentage = Math.round((correctCount / questions.length) * 100);
    return (
      <GlassCard className="flex flex-col gap-3.5">
        <InlineAlert tone="error">
          <p>{saveError}</p>
          <div className="mt-3 flex flex-col gap-2 sm:flex-row">
            <Button variant="primary" onClick={() => void submitQuizScore(percentage)} className="w-full sm:w-auto">
              {copy.quiz.retrySave}
            </Button>
            <Button variant="default" onClick={onBackToDashboard} className="w-full sm:w-auto">
              {copy.quiz.backToDashboard}
            </Button>
          </div>
        </InlineAlert>
      </GlassCard>
    );
  }

  if (summary) {
    return (
      <GlassCard className="flex flex-col gap-4">
        <div className="flex flex-col gap-1.5">
          <span className="font-mono text-xs font-semibold text-accent-text">
            {copy.quiz.summary}
          </span>
          <h2 className="text-xl font-semibold text-text-primary">
            {copy.quiz.scored}{' '}
            <span className="font-mono text-accent-text">{summary.score}%</span>{' '}
            {formatCopy(copy.quiz.correctCount, {
              correct: correctCount,
              total: questions.length,
            })}
          </h2>
          <p className="text-[13px] text-text-secondary">
            {summary.isNewBest
              ? copy.quiz.newBest
              : formatCopy(copy.quiz.keptBest, { score: summary.bestScore })}
          </p>
          <div className="flex flex-wrap items-center gap-x-4 gap-y-1 pt-1 text-xs">
            <span className="font-mono font-semibold text-accent-text">
              {summary.isNewBest
                ? formatCopy(copy.quiz.xpEarned, {
                    xp: calculateLessonXp(summary.score, difficultyWeight),
                  })
                : copy.quiz.xpKept}
            </span>
            {maxCombo >= 2 ? (
              <span className="font-mono font-medium text-text-secondary">
                {formatCopy(copy.quiz.bestCombo, { count: maxCombo })}
              </span>
            ) : null}
          </div>
        </div>

        <div className="flex flex-col gap-2 rounded-[6px] border border-border-subtle bg-glass-surface p-3.5">
          <span className="text-xs font-medium text-text-secondary">
            {copy.quiz.updatedRank}
          </span>
          <RankBadge
            cefr={summary.updatedProficiency.cefr}
            toeflRange={summary.updatedProficiency.toeflRange}
          />
          <p className="text-xs leading-[1.35] text-text-secondary">
            {copy.quiz.estimatedNote}
          </p>
        </div>

        {summary.completedTaskTitles && summary.completedTaskTitles.length > 0 ? (
          <InlineAlert tone="success" role="status" className="flex flex-col gap-1.5">
            <span className="text-xs font-semibold text-status-correct">
              {copy.quiz.tasksUpdated}
            </span>
            <ul className="flex flex-col gap-1">
              {summary.completedTaskTitles.map((title) => (
                <li key={title} className="flex items-center gap-1.5 text-[13px] text-text-primary">
                  <CheckCircle2 className="h-3.5 w-3.5 shrink-0 text-status-correct" aria-hidden="true" />
                  <span>{localizeTaskTitle(copy, title)}</span>
                </li>
              ))}
            </ul>
          </InlineAlert>
        ) : null}

        <div className="flex flex-col gap-2 sm:flex-row">
          {hasNextCourse ? (
            <Button variant="primary" onClick={onNextCourse} className="w-full sm:w-auto">
              <span>{copy.quiz.nextLesson}</span>
              <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
            </Button>
          ) : null}
          <Button
            variant={hasNextCourse ? 'default' : 'primary'}
            onClick={onBackToDashboard}
            className="w-full sm:w-auto"
          >
            {copy.quiz.backToDashboard}
          </Button>
          <Button variant="default" onClick={handleRetake} className="w-full sm:w-auto">
            <RotateCcw className="h-3.5 w-3.5" aria-hidden="true" />
            <span>{copy.quiz.retake}</span>
          </Button>
        </div>
      </GlassCard>
    );
  }

  if (!currentQuestion) {
    return (
      <EmptyState
        headingLevel="h2"
        title={copy.quiz.noQuestionsTitle}
        description={copy.quiz.noQuestionsDescription}
        ctaLabel={copy.quiz.backToDashboardCta}
        onCtaClick={onBackToDashboard}
      />
    );
  }

  return (
    <GlassCard className="flex flex-col gap-4">
      <div className="flex flex-col gap-2">
        <div className="flex flex-wrap items-center justify-between gap-2 text-xs">
          <span className="text-xs font-semibold text-accent-text">
            {formatCopy(copy.quiz.questionOf, {
              current: currentIndex + 1,
              total: questions.length,
            })}
          </span>
          <span className="flex items-center gap-2 font-mono text-text-secondary">
            {currentCombo >= 2 ? (
              <span className="font-semibold text-accent-text">
                {formatCopy(copy.quiz.comboLive, { count: currentCombo })}
              </span>
            ) : null}
            <span>{formatCopy(copy.quiz.correctSoFar, { count: correctCount })}</span>
          </span>
        </div>
        <ProgressBar
          value={((currentIndex + (hasAnswered ? 1 : 0)) / questions.length) * 100}
        />
      </div>

      <h2 className="text-base font-semibold leading-[1.4] text-text-primary">
        {currentQuestion.prompt}
      </h2>

      <div className="flex flex-col gap-2">
        {currentQuestion.options.map((option, optionIndex) => {
          const isSelected = selectedIndex === optionIndex;
          const isCorrectOption = optionIndex === currentQuestion.correctIndex;

          let stateClass =
            'border-border-subtle bg-glass-surface text-text-primary hover:border-border-strong hover:bg-glass-surface-hover';
          if (hasAnswered) {
            if (isCorrectOption) {
              stateClass = 'border-status-correct/60 bg-status-correct/15 text-text-primary';
            } else if (isSelected) {
              stateClass = 'border-status-incorrect/60 bg-status-incorrect/15 text-text-primary';
            } else {
              stateClass = 'border-border-subtle bg-surface-third/5 text-text-secondary';
            }
          }

          return (
            <button
              key={option}
              type="button"
              aria-pressed={isSelected}
              disabled={hasAnswered}
              onClick={() => handleSelectOption(optionIndex)}
              className={[
                'flex min-h-[44px] w-full items-center justify-between gap-2.5 rounded-[6px] border px-3 py-2 text-left text-[13px] font-medium transition-colors',
                stateClass,
              ].join(' ')}
            >
              <span>{option}</span>
              {hasAnswered && isCorrectOption ? (
                <CheckCircle2 className="h-4 w-4 shrink-0 text-status-correct" aria-hidden="true" />
              ) : hasAnswered && isSelected ? (
                <XCircle className="h-4 w-4 shrink-0 text-status-incorrect-text" aria-hidden="true" />
              ) : null}
            </button>
          );
        })}
      </div>

      {unansweredError ? <InlineAlert tone="error">{unansweredError}</InlineAlert> : null}

      {hasAnswered ? (
        <InlineAlert
          tone={isCorrect ? 'success' : 'error'}
          role="status"
          className="flex flex-col gap-2.5"
        >
          <div className="flex flex-col gap-0.5">
            <span
              className={`font-mono text-xs font-semibold ${
                isCorrect ? 'text-status-correct' : 'text-status-incorrect-text'
              }`}
            >
              {isCorrect ? copy.lesson.correct : copy.quiz.notQuite}
            </span>
            <p className="text-[13px] leading-[1.45] text-text-primary">
              {currentQuestion.explanation}
            </p>
          </div>
          <Button variant="primary" onClick={handleNext} className="w-full sm:w-auto sm:self-end">
            <span>
              {currentIndex + 1 >= questions.length ? copy.quiz.viewSummary : copy.quiz.nextQuestion}
            </span>
            <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
          </Button>
        </InlineAlert>
      ) : (
        <div className="flex justify-end">
          <Button variant="default" onClick={handleNext} className="w-full sm:w-auto">
            <span>
              {currentIndex + 1 >= questions.length ? copy.quiz.viewSummary : copy.quiz.nextQuestion}
            </span>
            <ArrowRight className="h-3.5 w-3.5" aria-hidden="true" />
          </Button>
        </div>
      )}
    </GlassCard>
  );
}
