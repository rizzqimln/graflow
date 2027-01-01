import { useMemo, useState } from 'react';
import { CourseCard } from '../components/dashboard/CourseCard';
import { TaskWidget } from '../components/dashboard/TaskWidget';
import { Button } from '../components/ui/Button';
import { EmptyState } from '../components/ui/EmptyState';
import { GlassCard } from '../components/ui/GlassCard';
import { ProgressBar, RankBadge } from '../components/ui/RankBadge';
import { Skeleton, SkeletonCard } from '../components/ui/Skeleton';
import type {
  Course,
  DailyTask,
  DifficultyLevel,
  DoingCourse,
  ProficiencyResult,
} from '../types/curriculum';

export interface DashboardPageProps {
  userName: string;
  courses: Course[];
  progressByCourseId: Record<string, DoingCourse>;
  proficiency: ProficiencyResult;
  tasks: DailyTask[];
  reminderEnabled: boolean;
  reminderTime: string;
  isLoading?: boolean;
  errorMessage?: string | null;
  onRetry?: () => void;
  onOpenCourse: (courseId: string) => void;
  onToggleTask: (taskId: string) => void;
  onToggleReminder: () => void;
  onChangeReminderTime: (time: string) => void;
}

type FilterOption = 'All' | DifficultyLevel;

const FILTERS: FilterOption[] = ['All', 'Beginner', 'Intermediate', 'Advanced'];

export function DashboardPage({
  userName,
  courses,
  progressByCourseId,
  proficiency,
  tasks,
  reminderEnabled,
  reminderTime,
  isLoading = false,
  errorMessage = null,
  onRetry,
  onOpenCourse,
  onToggleTask,
  onToggleReminder,
  onChangeReminderTime,
}: DashboardPageProps) {
  const [selectedFilter, setSelectedFilter] = useState<FilterOption>('All');

  const completedCount = useMemo(
    () => Object.values(progressByCourseId).filter((record) => record.status === 'completed').length,
    [progressByCourseId]
  );

  const filteredCourses = useMemo(() => {
    if (selectedFilter === 'All') {
      return courses;
    }
    return courses.filter((course) => course.difficulty_level === selectedFilter);
  }, [courses, selectedFilter]);

  const scrollToCatalog = () => {
    document.getElementById('course-catalog')?.scrollIntoView({ behavior: 'smooth' });
  };

  return (
    <div className="flex flex-col gap-[24px]">
      <section className="flex flex-col gap-[4px]">
        <h1 className="break-words text-[28px] font-bold leading-[1.2] tracking-tight text-[#F4F4F6]">
          Welcome back, {userName}
        </h1>
        <p className="text-[14px] leading-[1.55] text-[#A1A1AA]">
          Continue building accuracy across {courses.length || 13} free grammar modules.
        </p>
      </section>

      {errorMessage ? (
        <GlassCard className="flex flex-col items-start justify-between gap-[12px] border-[#EF4444]/40 bg-[#EF4444]/10 sm:flex-row sm:items-center">
          <p role="alert" className="text-[13px] leading-[1.45] text-[#FCA5A5]">
            {errorMessage}
          </p>
          {onRetry ? (
            <Button variant="default" onClick={onRetry} className="shrink-0">
              Retry
            </Button>
          ) : null}
        </GlassCard>
      ) : null}

      <section className="grid grid-cols-1 gap-[24px] lg:grid-cols-12">
        <GlassCard className="flex flex-col justify-between gap-[16px] lg:col-span-7">
          <div className="flex flex-col gap-[12px]">
            <div className="flex flex-wrap items-center justify-between gap-[8px]">
              <h2 className="text-[16px] font-semibold leading-[1.4] text-[#F4F4F6]">
                Estimated English Rank
              </h2>
              {isLoading ? (
                <Skeleton className="h-[24px] w-[108px]" />
              ) : (
                <span className="rounded-[6px] border border-white/10 bg-[#363636]/50 px-[8px] py-[2px] font-mono text-[12px] font-semibold text-[#F4F4F6]">
                  {completedCount}/{courses.length} completed
                </span>
              )}
            </div>

            {isLoading ? (
              <div className="flex flex-col gap-[10px]" role="status" aria-label="Loading English rank">
                <Skeleton className="h-[38px] w-[220px]" />
                <Skeleton className="h-[14px] w-2/3" />
                <span className="sr-only">Loading English rank...</span>
              </div>
            ) : (
              <div className="flex flex-col gap-[8px]">
                <RankBadge cefr={proficiency.cefr} toeflRange={proficiency.toeflRange} />
                <p className="text-[13px] text-[#A1A1AA]">
                  Profile: <span className="font-medium text-[#F4F4F6]">{proficiency.profileLabel}</span> · Weighted score{' '}
                  <span className="font-mono font-semibold text-[#F4F4F6]">
                    {proficiency.score.toFixed(1)}/100
                  </span>
                </p>
              </div>
            )}
          </div>

          <div className="flex flex-col gap-[8px]">
            {isLoading ? (
              <Skeleton className="h-[12px] w-full" />
            ) : (
              <ProgressBar value={proficiency.score} label="Overall curriculum proficiency" />
            )}
            <p className="text-[11px] leading-[1.35] text-[#71717A]">
              Disclaimer: CEFR level and TOEFL ITP range are estimated references for self-learning, not official certifications.
            </p>
          </div>
        </GlassCard>

        <div className="lg:col-span-5">
          {isLoading ? (
            <GlassCard className="flex h-full flex-col gap-[14px]" role="status" aria-label="Loading daily tasks">
              <Skeleton className="h-[22px] w-[140px]" />
              <Skeleton className="h-[52px] w-full" />
              <Skeleton className="h-[52px] w-full" />
              <Skeleton className="h-[36px] w-full" />
              <span className="sr-only">Loading daily tasks...</span>
            </GlassCard>
          ) : (
            <TaskWidget
              tasks={tasks}
              reminderEnabled={reminderEnabled}
              reminderTime={reminderTime}
              onToggleTask={onToggleTask}
              onToggleReminder={onToggleReminder}
              onChangeReminderTime={onChangeReminderTime}
              onBrowseCourses={scrollToCatalog}
            />
          )}
        </div>
      </section>

      <section id="course-catalog" className="flex flex-col gap-[16px]">
        <div className="flex flex-col gap-[12px] sm:flex-row sm:items-center sm:justify-between">
          <div>
            <h2 className="text-[20px] font-semibold leading-[1.3] text-[#F4F4F6]">
              Course Catalog
            </h2>
            <p className="text-[13px] text-[#A1A1AA]">
              {isLoading
                ? 'Loading grammar modules...'
                : `${filteredCourses.length} grammar module${filteredCourses.length === 1 ? '' : 's'} shown`}
            </p>
          </div>

          <div className="flex flex-wrap gap-[8px]" role="tablist" aria-label="Filter courses by difficulty">
            {FILTERS.map((filter) => {
              const isActive = selectedFilter === filter;
              return (
                <button
                  key={filter}
                  role="tab"
                  type="button"
                  aria-selected={isActive}
                  onClick={() => setSelectedFilter(filter)}
                  className={[
                    'min-h-[40px] rounded-[6px] px-[12px] py-[6px] text-[13px] font-medium transition-colors md:min-h-[34px]',
                    'focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#CB58DB]/40',
                    isActive
                      ? 'btn-glass-active'
                      : 'btn-glass-default text-[#A1A1AA]',
                  ].join(' ')}
                >
                  {filter}
                </button>
              );
            })}
          </div>
        </div>

        {isLoading ? (
          <div className="grid grid-cols-1 gap-[18px] md:grid-cols-2 lg:grid-cols-3">
            <SkeletonCard />
            <SkeletonCard />
            <SkeletonCard />
            <SkeletonCard />
            <SkeletonCard />
            <SkeletonCard />
          </div>
        ) : filteredCourses.length === 0 ? (
          <EmptyState
            title={courses.length === 0 ? 'No courses available yet' : 'No courses match this track'}
            description={
              courses.length === 0
                ? 'Run supabase/seed.sql in your Supabase project to load the 13 free grammar modules.'
                : 'Reset your filter to view all free grammar modules across Beginner, Intermediate, and Advanced levels.'
            }
            ctaLabel={courses.length === 0 && onRetry ? 'Reload Courses' : 'Show All Courses'}
            onCtaClick={() => {
              if (courses.length === 0 && onRetry) {
                onRetry();
              } else {
                setSelectedFilter('All');
              }
            }}
          />
        ) : (
          <div className="grid grid-cols-1 gap-[18px] md:grid-cols-2 lg:grid-cols-3">
            {filteredCourses.map((course) => (
              <CourseCard
                key={course.id}
                course={course}
                progress={progressByCourseId[course.id]}
                onOpen={onOpenCourse}
              />
            ))}
          </div>
        )}
      </section>
    </div>
  );
}
