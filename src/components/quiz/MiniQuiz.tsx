import { useState } from 'react';
import { ArrowRight, CheckCircle2, RotateCcw, XCircle } from 'lucide-react';
import type { ProficiencyResult, QuizQuestion } from '../../types/curriculum';
import { Button } from '../ui/Button';
import { EmptyState } from '../ui/EmptyState';
import { GlassCard } from '../ui/GlassCard';
import { ProgressBar, RankBadge } from '../ui/RankBadge';
import { Skeleton } from '../ui/Skeleton';

export interface MiniQuizProps {
  courseId: string;
  questions: QuizQuestion[];
  hasNextCourse: boolean;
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
  onComplete,
  onBackToDashboard,
  onNextCourse,
}: MiniQuizProps) {
  const [currentIndex, setCurrentIndex] = useState(0);
  const [selectedIndex, setSelectedIndex] = useState<number | null>(null);
  const [correctCount, setCorrectCount] = useState(0);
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

  const handleSelectOption = (optionIndex: number) => {
    if (hasAnswered || !currentQuestion) {
      return;
    }
    setUnansweredError(null);
    setSelectedIndex(optionIndex);
    if (optionIndex === currentQuestion.correctIndex) {
      setCorrectCount((prev) => prev + 1);
    }
  };

  const submitQuizScore = async (percentage: number) => {
    setIsSaving(true);
    setSaveError(null);
    try {
      const result = await onComplete(percentage);
      setSummary({
        score: percentage,
        ...result,
      });
    } catch (err) {
      setSaveError(
        err instanceof Error ? err.message : 'Could not save your quiz score. Please try again.'
      );
    } finally {
      setIsSaving(false);
    }
  };

  const handleNext = () => {
    if (!hasAnswered) {
      setUnansweredError('Please select an answer before continuing.');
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
  };

  const handleRetake = () => {
    setCurrentIndex(0);
    setSelectedIndex(null);
    setCorrectCount(0);
    setUnansweredError(null);
    setSaveError(null);
    setSummary(null);
  };

  if (isSaving) {
    return (
      <GlassCard role="status" aria-label="Saving quiz score" className="flex flex-col gap-[16px]">
        <Skeleton className="h-[18px] w-[140px]" />
        <Skeleton className="h-[28px] w-2/3" />
        <Skeleton className="h-[72px] w-full" />
        <div className="flex gap-[8px]">
          <Skeleton className="h-[38px] w-[140px]" />
          <Skeleton className="h-[38px] w-[140px]" />
        </div>
        <span className="sr-only">Saving quiz score and recalculating rank...</span>
      </GlassCard>
    );
  }

  if (saveError) {
    const percentage = Math.round((correctCount / questions.length) * 100);
    return (
      <GlassCard className="flex flex-col gap-[14px] border-[#EF4444]/40 bg-[#EF4444]/10">
        <p role="alert" className="text-[13px] leading-[1.45] text-[#FCA5A5]">
          {saveError}
        </p>
        <div className="flex flex-col gap-[8px] sm:flex-row">
          <Button variant="primary" onClick={() => void submitQuizScore(percentage)}>
            Retry Save
          </Button>
          <Button variant="default" onClick={onBackToDashboard}>
            Back to Dashboard
          </Button>
        </div>
      </GlassCard>
    );
  }

  if (summary) {
    return (
      <GlassCard className="flex flex-col gap-[18px]">
        <div className="flex flex-col gap-[6px]">
          <span className="font-mono text-[12px] font-semibold text-[#CB58DB]">
            QUIZ SUMMARY
          </span>
          <h2 className="text-[20px] font-semibold text-[#F4F4F6]">
            You scored{' '}
            <span className="font-mono text-[#CB58DB]">{summary.score}%</span> ({correctCount}/
            {questions.length} correct)
          </h2>
          <p className="text-[13px] text-[#A1A1AA]">
            {summary.isNewBest
              ? 'New personal best recorded! Your estimated English rank has been recalculated.'
              : `Your previous best score of ${summary.bestScore}% is kept unchanged.`}
          </p>
        </div>

        <div className="flex flex-col gap-[8px] rounded-[6px] border border-white/10 bg-[#0F1115]/45 p-[14px]">
          <span className="text-[12px] font-medium text-[#A1A1AA]">
            Updated Estimated Rank
          </span>
          <RankBadge
            cefr={summary.updatedProficiency.cefr}
            toeflRange={summary.updatedProficiency.toeflRange}
          />
          <p className="text-[11px] leading-[1.35] text-[#71717A]">
            Estimated reference for self-learning, not an official certification.
          </p>
        </div>

        {summary.completedTaskTitles && summary.completedTaskTitles.length > 0 ? (
          <div className="flex flex-col gap-[6px] rounded-[6px] border border-[#22C55E]/30 bg-[#22C55E]/10 p-[12px]">
            <span className="font-mono text-[11px] font-semibold text-[#22C55E]">
              DAILY TASKS UPDATED
            </span>
            <ul className="flex flex-col gap-[4px]">
              {summary.completedTaskTitles.map((title) => (
                <li key={title} className="flex items-center gap-[6px] text-[13px] text-[#F4F4F6]">
                  <CheckCircle2 className="h-[14px] w-[14px] shrink-0 text-[#22C55E]" />
                  <span>{title}</span>
                </li>
              ))}
            </ul>
          </div>
        ) : null}

        <div className="flex flex-col gap-[8px] sm:flex-row">
          {hasNextCourse ? (
            <Button variant="primary" onClick={onNextCourse} className="w-full sm:w-auto">
              <span>Next Lesson</span>
              <ArrowRight className="h-[14px] w-[14px]" />
            </Button>
          ) : null}
          <Button variant={hasNextCourse ? 'default' : 'primary'} onClick={onBackToDashboard} className="w-full sm:w-auto">
            Back to Dashboard
          </Button>
          <Button variant="default" onClick={handleRetake} className="w-full sm:w-auto">
            <RotateCcw className="h-[14px] w-[14px]" />
            <span>Retake Quiz</span>
          </Button>
        </div>
      </GlassCard>
    );
  }

  if (!currentQuestion) {
    return (
      <EmptyState
        title="No quiz questions available"
        description="This lesson does not have recall questions yet. Return to the dashboard to explore other grammar modules."
        ctaLabel="Back to Dashboard"
        onCtaClick={onBackToDashboard}
      />
    );
  }

  return (
    <GlassCard className="flex flex-col gap-[18px]">
      <div className="flex flex-col gap-[8px]">
        <div className="flex flex-wrap items-center justify-between gap-[8px] text-[12px]">
          <span className="font-mono font-semibold text-[#CB58DB]">
            QUESTION {currentIndex + 1} OF {questions.length}
          </span>
          <span className="font-mono text-[#A1A1AA]">{correctCount} correct</span>
        </div>
        <ProgressBar value={((currentIndex + (hasAnswered ? 1 : 0)) / questions.length) * 100} />
      </div>

      <h3 className="text-[16px] font-semibold leading-[1.4] text-[#F4F4F6]">
        {currentQuestion.prompt}
      </h3>

      <div className="flex flex-col gap-[8px]">
        {currentQuestion.options.map((option, optionIndex) => {
          const isSelected = selectedIndex === optionIndex;
          const isCorrectOption = optionIndex === currentQuestion.correctIndex;

          let stateClass =
            'border-white/10 bg-[#363636]/35 text-[#F4F4F6] hover:border-white/25 hover:bg-[#363636]/55';
          if (hasAnswered) {
            if (isCorrectOption) {
              stateClass = 'border-[#22C55E]/60 bg-[#22C55E]/15 text-[#F4F4F6]';
            } else if (isSelected) {
              stateClass = 'border-[#EF4444]/60 bg-[#EF4444]/15 text-[#F4F4F6]';
            } else {
              stateClass = 'border-white/10 bg-[#363636]/20 text-[#71717A]';
            }
          }

          return (
            <button
              key={option}
              type="button"
              disabled={hasAnswered}
              onClick={() => handleSelectOption(optionIndex)}
              className={[
                'flex min-h-[42px] w-full items-center justify-between gap-[10px] rounded-[6px] border px-[12px] py-[8px] text-left text-[13px] font-medium transition-colors',
                'focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#CB58DB]/40',
                hasAnswered ? 'cursor-default' : 'cursor-pointer',
                stateClass,
              ].join(' ')}
            >
              <span>{option}</span>
              {hasAnswered && isCorrectOption ? (
                <CheckCircle2 className="h-[16px] w-[16px] shrink-0 text-[#22C55E]" />
              ) : hasAnswered && isSelected ? (
                <XCircle className="h-[16px] w-[16px] shrink-0 text-[#EF4444]" />
              ) : null}
            </button>
          );
        })}
      </div>

      {unansweredError ? (
        <div
          role="alert"
          className="rounded-[6px] border border-[#EF4444]/40 bg-[#EF4444]/10 px-[12px] py-[10px] text-[12px] leading-[1.4] text-[#FCA5A5]"
        >
          {unansweredError}
        </div>
      ) : null}

      {hasAnswered ? (
        <div
          className={`flex flex-col gap-[10px] rounded-[6px] border p-[12px] ${
            isCorrect
              ? 'border-[#22C55E]/35 bg-[#22C55E]/10'
              : 'border-[#EF4444]/35 bg-[#EF4444]/10'
          }`}
        >
          <div className="flex flex-col gap-[2px]">
            <span
              className={`font-mono text-[11px] font-semibold ${
                isCorrect ? 'text-[#22C55E]' : 'text-[#EF4444]'
              }`}
            >
              {isCorrect ? 'CORRECT' : 'NOT QUITE'}
            </span>
            <p className="text-[13px] leading-[1.45] text-[#F4F4F6]">
              {currentQuestion.explanation}
            </p>
          </div>
          <Button variant="primary" onClick={handleNext} className="w-full sm:w-auto sm:self-end">
            <span>{currentIndex + 1 >= questions.length ? 'View Score Summary' : 'Next Question'}</span>
            <ArrowRight className="h-[14px] w-[14px]" />
          </Button>
        </div>
      ) : (
        <div className="flex justify-end">
          <Button variant="default" onClick={handleNext} className="w-full sm:w-auto">
            <span>{currentIndex + 1 >= questions.length ? 'View Score Summary' : 'Next Question'}</span>
            <ArrowRight className="h-[14px] w-[14px]" />
          </Button>
        </div>
      )}
    </GlassCard>
  );
}
