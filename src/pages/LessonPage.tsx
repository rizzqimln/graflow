import { useState } from 'react';
import { ArrowLeft, CheckCircle2, Clock, Play, XCircle } from 'lucide-react';
import { MiniQuiz } from '../components/quiz/MiniQuiz';
import { Button } from '../components/ui/Button';
import { GlassCard } from '../components/ui/GlassCard';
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
  const [showQuiz, setShowQuiz] = useState(false);

  return (
    <div className="mx-auto flex w-full max-w-[820px] flex-col gap-[24px]">
      {errorMessage ? (
        <GlassCard className="flex flex-col items-start justify-between gap-[12px] border-[#EF4444]/40 bg-[#EF4444]/10 sm:flex-row sm:items-center">
          <p role="alert" className="text-[13px] leading-[1.45] text-[#FCA5A5]">
            {errorMessage}
          </p>
          {onDismissError ? (
            <Button variant="default" onClick={onDismissError} className="shrink-0">
              Dismiss
            </Button>
          ) : null}
        </GlassCard>
      ) : null}

      <div className="flex flex-wrap items-center justify-between gap-[12px]">
        <button
          type="button"
          onClick={onBackToDashboard}
          className="inline-flex min-h-[40px] items-center gap-[6px] rounded-[6px] px-[4px] text-[13px] font-medium text-[#A1A1AA] transition-colors hover:text-[#F4F4F6] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#CB58DB]/40 md:min-h-[34px]"
        >
          <ArrowLeft className="h-[14px] w-[14px]" />
          <span>Back to Dashboard</span>
        </button>

        <div className="flex flex-wrap items-center gap-[8px]">
          <span className="rounded-[6px] border border-[#CB58DB]/35 bg-[#CB58DB]/15 px-[8px] py-[4px] font-mono text-[12px] font-semibold text-[#CB58DB]">
            {course.difficulty_level} · {course.cefr_band}
          </span>
          <span className="inline-flex items-center gap-[4px] text-[12px] text-[#71717A]">
            <Clock className="h-[12px] w-[12px]" />
            {course.estimated_minutes} min read
          </span>
        </div>
      </div>

      <section className="flex flex-col gap-[8px]">
        <div className="flex flex-wrap items-center gap-[6px]">
          <span className="font-mono text-[12px] font-semibold text-[#71717A]">
            MODULE {String(course.order).padStart(2, '0')}
          </span>
          {course.grammar_tags.map((tag) => (
            <span
              key={tag}
              className="rounded-[4px] border border-white/10 bg-white/5 px-[6px] py-[2px] font-mono text-[10px] font-medium text-[#A1A1AA]"
            >
              {tag}
            </span>
          ))}
        </div>
        <h1 className="text-[28px] font-bold leading-[1.2] tracking-tight text-[#F4F4F6]">
          {course.title}
        </h1>
        <p className="text-[14px] leading-[1.55] text-[#A1A1AA]">{course.description}</p>
        {previousBestScore !== null && previousBestScore > 0 ? (
          <p className="font-mono text-[12px] text-[#22C55E]">
            Previous best score: {previousBestScore}%
          </p>
        ) : null}
      </section>

      <div className="flex flex-wrap items-center gap-[8px]" role="tablist" aria-label="Lesson view">
        <button
          role="tab"
          type="button"
          aria-selected={!showQuiz}
          onClick={() => setShowQuiz(false)}
          className={`min-h-[40px] rounded-[6px] px-[12px] py-[6px] text-[13px] font-medium md:min-h-[34px] ${
            !showQuiz ? 'btn-glass-active' : 'btn-glass-default text-[#A1A1AA]'
          }`}
        >
          1. Lesson Material
        </button>
        <button
          role="tab"
          type="button"
          aria-selected={showQuiz}
          onClick={() => setShowQuiz(true)}
          className={`min-h-[40px] rounded-[6px] px-[12px] py-[6px] text-[13px] font-medium md:min-h-[34px] ${
            showQuiz ? 'btn-glass-active' : 'btn-glass-default text-[#A1A1AA]'
          }`}
        >
          2. Mini Quiz ({course.quiz_data.length})
        </button>
      </div>

      {!showQuiz ? (
        <div className="flex flex-col gap-[18px]">
          {course.content_body.map((section) => (
            <GlassCard key={section.heading} className="flex flex-col gap-[14px]">
              <div className="flex flex-wrap items-center justify-between gap-[8px]">
                <h2 className="text-[20px] font-semibold leading-[1.3] text-[#F4F4F6]">
                  {section.heading}
                </h2>
                <span className="rounded-[6px] border border-white/10 bg-[#363636]/50 px-[8px] py-[2px] font-mono text-[11px] font-semibold text-[#CB58DB]">
                  {section.tag}
                </span>
              </div>

              <p className="text-[14px] leading-[1.55] text-[#A1A1AA]">{section.body}</p>

              <div className="flex flex-col gap-[10px]">
                {section.examples.map((example) => (
                  <div
                    key={example.correct}
                    className="grid grid-cols-1 gap-[8px] rounded-[6px] border border-white/10 bg-[#0F1115]/45 p-[12px] md:grid-cols-2"
                  >
                    <div className="flex items-start gap-[8px] rounded-[6px] border border-[#22C55E]/30 bg-[#22C55E]/10 p-[10px]">
                      <CheckCircle2 className="mt-[2px] h-[16px] w-[16px] shrink-0 text-[#22C55E]" />
                      <div className="flex flex-col gap-[2px]">
                        <span className="font-mono text-[10px] font-semibold text-[#22C55E]">
                          CORRECT
                        </span>
                        <span className="text-[13px] font-medium text-[#F4F4F6]">
                          {example.correct}
                        </span>
                      </div>
                    </div>

                    <div className="flex items-start gap-[8px] rounded-[6px] border border-[#EF4444]/30 bg-[#EF4444]/10 p-[10px]">
                      <XCircle className="mt-[2px] h-[16px] w-[16px] shrink-0 text-[#EF4444]" />
                      <div className="flex flex-col gap-[2px]">
                        <span className="font-mono text-[10px] font-semibold text-[#EF4444]">
                          INCORRECT
                        </span>
                        <span className="text-[13px] font-medium text-[#F4F4F6]">
                          {example.incorrect}
                        </span>
                      </div>
                    </div>

                    <p className="text-[12px] leading-[1.4] text-[#A1A1AA] md:col-span-2">
                      {example.note}
                    </p>
                  </div>
                ))}
              </div>
            </GlassCard>
          ))}

          <GlassCard className="flex flex-col items-start justify-between gap-[12px] sm:flex-row sm:items-center">
            <div className="flex flex-col gap-[2px]">
              <h3 className="text-[16px] font-semibold text-[#F4F4F6]">
                Ready to check your understanding?
              </h3>
              <p className="text-[13px] text-[#A1A1AA]">
                Complete {course.quiz_data.length} quick recall questions to update your CEFR score.
              </p>
            </div>
            <Button
              variant="primary"
              onClick={() => setShowQuiz(true)}
              className="w-full shrink-0 sm:w-auto"
            >
              <Play className="h-[14px] w-[14px]" />
              <span>Start Mini Quiz</span>
            </Button>
          </GlassCard>
        </div>
      ) : (
        <MiniQuiz
          courseId={course.id}
          questions={course.quiz_data}
          hasNextCourse={hasNextCourse}
          onComplete={(score) => onQuizComplete(course.id, score)}
          onBackToDashboard={onBackToDashboard}
          onNextCourse={onNextCourse}
        />
      )}
    </div>
  );
}
