import { useMemo, useState } from 'react';
import { LayoutGrid } from 'lucide-react';
import { CourseRow } from '../components/dashboard/CourseRow';
import { SECTION_ICONS } from '../components/dashboard/sectionIcons';
import { TaskWidget } from '../components/dashboard/TaskWidget';
import { Badge } from '../components/ui/Badge';
import { Button } from '../components/ui/Button';
import { EmptyState } from '../components/ui/EmptyState';
import { GlassCard } from '../components/ui/GlassCard';
import { InlineAlert } from '../components/ui/InlineAlert';
import { ProgressBar } from '../components/ui/ProgressBar';
import { RankBadge } from '../components/ui/RankBadge';
import { SectionHeading } from '../components/ui/SectionHeading';
import { SegmentedControl } from '../components/ui/SegmentedControl';
import { Skeleton } from '../components/ui/Skeleton';
import { SECTION_ORDER, TOTAL_MODULES } from '../lib/curriculumCatalog';
import { formatCopy, localizeProfileLabel, useLanguage } from '../lib/i18n';
import type {
  Course,
  CourseSection,
  CourseStatus,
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

type DifficultyFilter = 'All' | DifficultyLevel;
type SectionFilter = 'all' | CourseSection;

const DIFFICULTY_FILTERS: DifficultyFilter[] = ['All', 'Beginner', 'Intermediate', 'Advanced'];
const SECTION_FILTERS: SectionFilter[] = ['all', ...SECTION_ORDER];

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
  const { copy } = useLanguage();
  const [selectedDifficulty, setSelectedDifficulty] = useState<DifficultyFilter>('All');
  const [selectedSection, setSelectedSection] = useState<SectionFilter>('all');

  const completedCount = useMemo(
    () => Object.values(progressByCourseId).filter((record) => record.status === 'completed').length,
    [progressByCourseId]
  );

  const sectionCounts = useMemo(() => {
    const counts: Record<CourseSection, number> = {
      grammar: 0,
      reading: 0,
      vocabulary: 0,
      writing: 0,
    };
    for (const course of courses) {
      counts[course.section] += 1;
    }
    return counts;
  }, [courses]);

  const missingSections = useMemo(
    () =>
      courses.length > 0
        ? SECTION_ORDER.filter((section) => sectionCounts[section] === 0)
        : [],
    [courses.length, sectionCounts]
  );

  const isSelectedSectionEmpty =
    courses.length > 0 && selectedSection !== 'all' && sectionCounts[selectedSection] === 0;

  const nextUp = useMemo<{ course: Course; status: CourseStatus } | null>(() => {
    if (courses.length === 0) return null;

    const inProgress = courses
      .filter((course) => progressByCourseId[course.id]?.status === 'in_progress')
      .sort((a, b) =>
        (progressByCourseId[b.id]?.updated_at ?? '').localeCompare(
          progressByCourseId[a.id]?.updated_at ?? ''
        )
      )[0];
    if (inProgress) return { course: inProgress, status: 'in_progress' };

    const ordered = [...courses].sort((a, b) => a.order - b.order);
    const notStarted = ordered.find((course) => !progressByCourseId[course.id]);
    if (notStarted) return { course: notStarted, status: 'not_started' };

    return { course: ordered[0], status: 'completed' };
  }, [courses, progressByCourseId]);

  const filteredCourses = useMemo(() => {
    return courses.filter((course) => {
      const matchesSection = selectedSection === 'all' || course.section === selectedSection;
      const matchesDifficulty =
        selectedDifficulty === 'All' || course.difficulty_level === selectedDifficulty;
      return matchesSection && matchesDifficulty;
    });
  }, [courses, selectedSection, selectedDifficulty]);

  const groupedCourses = useMemo(
    () =>
      SECTION_ORDER.map((section) => ({
        section,
        items: filteredCourses
          .filter((course) => course.section === section)
          .sort((a, b) => a.order - b.order),
      })).filter((group) => group.items.length > 0),
    [filteredCourses]
  );

  const scrollToCatalog = () => {
    document.getElementById('course-catalog')?.scrollIntoView({
      behavior: window.matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth',
    });
  };

  const sectionLabel = (value: SectionFilter) =>
    value === 'all' ? copy.sections.all : copy.sections[value];

  const difficultyLabel = (value: DifficultyFilter) =>
    value === 'All' ? copy.sections.all : copy.tracks[value];

  const resetFilters = () => {
    setSelectedSection('all');
    setSelectedDifficulty('All');
  };

  const nextUpHint = nextUp
    ? nextUp.status === 'in_progress'
      ? copy.dashboard.nextUpInProgress
      : nextUp.status === 'not_started'
        ? copy.dashboard.nextUpStart
        : copy.dashboard.nextUpReview
    : '';

  const nextUpAction = nextUp
    ? nextUp.status === 'in_progress'
      ? copy.courseCard.continue
      : nextUp.status === 'completed'
        ? copy.courseCard.review
        : copy.courseCard.start
    : '';

  const sectionCardClass = (selected: boolean) =>
    [
      'flex min-h-[52px] items-center gap-2.5 rounded-[6px] border px-3 py-2.5 text-left text-[13px] font-medium transition-colors',
      selected
        ? 'btn-glass-active'
        : 'border-border-control bg-glass-surface text-text-secondary hover:border-text-primary hover:bg-glass-surface-hover hover:text-text-primary',
    ].join(' ');

  const showNextUp = isLoading || nextUp !== null;
  const NextUpIcon = nextUp ? SECTION_ICONS[nextUp.course.section] : null;

  return (
    <div className="flex flex-col gap-6">
      <section className="flex flex-col gap-1">
        <h1 className="break-words text-[28px] font-bold leading-[1.2] tracking-tight text-text-primary">
          {formatCopy(copy.dashboard.welcome, { name: userName })}
        </h1>
        <p className="text-sm leading-[1.55] text-text-secondary">
          {courses.length > 0
            ? formatCopy(copy.dashboard.subtitle, { count: courses.length })
            : copy.dashboard.subtitleEmpty}
        </p>
      </section>

      {errorMessage ? (
        <InlineAlert
          tone="error"
          className="flex flex-col items-start justify-between gap-3 sm:flex-row sm:items-center"
        >
          <p>{errorMessage}</p>
          {onRetry ? (
            <Button variant="default" onClick={onRetry} className="shrink-0">
              {copy.common.retry}
            </Button>
          ) : null}
        </InlineAlert>
      ) : null}

      <section className="grid grid-cols-1 gap-4 lg:grid-cols-12">
        {showNextUp ? (
          <div className="lg:col-span-7">
            {isLoading || !nextUp ? (
              <div
                role="status"
                aria-label={copy.dashboard.loadingNextUp}
                className="flex h-full flex-col gap-4 rounded-[8px] border border-border-subtle bg-glass-surface p-[18px]"
              >
                <div className="flex items-center justify-between gap-2">
                  <Skeleton className="h-3 w-24" />
                  <Skeleton className="h-3 w-16" />
                </div>
                <Skeleton className="h-3 w-40" />
                <Skeleton className="h-6 w-3/4" />
                <Skeleton className="h-3 w-full" />
                <Skeleton className="h-3 w-2/3" />
                <div className="mt-auto flex flex-col gap-3 pt-2 sm:flex-row sm:items-center sm:justify-between">
                  <Skeleton className="h-3 w-1/2" />
                  <Skeleton className="h-9 w-full sm:w-28" />
                </div>
                <span className="sr-only">{copy.dashboard.loadingNextUpText}</span>
              </div>
            ) : (
              <div className="flex h-full flex-col justify-between gap-5 rounded-[8px] border border-border-strong bg-surface-third p-[18px] text-text-inverse">
                <div className="flex flex-col gap-3">
                  <div className="flex flex-wrap items-center justify-between gap-2">
                    <h2 className="font-mono text-xs font-semibold text-accent-action">
                      {copy.dashboard.nextUp}
                    </h2>
                    <span className="font-mono text-xs font-medium text-text-inverse/75">
                      {formatCopy(copy.lesson.module, {
                        number: String(nextUp.course.order).padStart(2, '0'),
                      })}
                    </span>
                  </div>
                  <div className="flex flex-col gap-1.5">
                    <span className="inline-flex items-center gap-1.5 text-xs font-medium text-text-inverse/75">
                      {NextUpIcon ? (
                        <NextUpIcon
                          className="h-3.5 w-3.5 shrink-0 text-accent-action"
                          strokeWidth={1.75}
                          aria-hidden="true"
                        />
                      ) : null}
                      <span>
                        {copy.sections[nextUp.course.section]} ·{' '}
                        {copy.tracks[nextUp.course.difficulty_level]} · {nextUp.course.cefr_band}
                      </span>
                    </span>
                    <h3 className="text-xl font-semibold leading-[1.25] tracking-tight text-text-inverse">
                      {nextUp.course.title}
                    </h3>
                    <p className="max-w-[520px] text-[13px] leading-[1.5] text-text-inverse/75">
                      {nextUp.course.description}
                    </p>
                  </div>
                </div>
                <div className="flex flex-col gap-3 border-t border-text-inverse/20 pt-4 sm:flex-row sm:items-center sm:justify-between">
                  <p className="max-w-[360px] text-xs leading-[1.45] text-text-inverse/75">
                    {nextUpHint}
                  </p>
                  <Button
                    variant="primary"
                    onClick={() => onOpenCourse(nextUp.course.id)}
                    className="w-full shrink-0 sm:w-auto"
                  >
                    {nextUpAction}
                  </Button>
                </div>
              </div>
            )}
          </div>
        ) : null}

        <div className={showNextUp ? 'lg:col-span-5' : 'lg:col-span-12'}>
          {isLoading ? (
            <GlassCard
              className="flex h-full flex-col gap-3.5"
              role="status"
              aria-label={copy.dashboard.loadingTasks}
            >
              <Skeleton className="h-[22px] w-[140px]" />
              <Skeleton className="h-[52px] w-full" />
              <Skeleton className="h-[52px] w-full" />
              <Skeleton className="h-9 w-full" />
              <span className="sr-only">{copy.dashboard.loadingTasksText}</span>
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

      <GlassCard className="flex flex-col gap-4">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <h2 className="text-base font-semibold leading-[1.4] text-text-primary">
            {copy.dashboard.rankTitle}
          </h2>
          {isLoading ? (
            <Skeleton className="h-6 w-[108px]" />
          ) : (
            <Badge tone="neutral" mono>
              {courses.length > 0
                ? formatCopy(copy.dashboard.completed, {
                    completed: completedCount,
                    total: courses.length,
                  })
                : copy.dashboard.noModules}
            </Badge>
          )}
        </div>

        {isLoading ? (
          <div
            className="grid grid-cols-1 gap-4 md:grid-cols-[auto_minmax(0,1fr)_minmax(160px,240px)] md:items-center md:gap-6"
            role="status"
            aria-label={copy.dashboard.loadingRank}
          >
            <Skeleton className="h-10 w-28" />
            <div className="flex flex-col gap-2 md:border-l md:border-border-subtle md:pl-6">
              <Skeleton className="h-3 w-16" />
              <Skeleton className="h-4 w-32" />
              <Skeleton className="h-4 w-36" />
            </div>
            <div className="md:border-l md:border-border-subtle md:pl-6">
              <Skeleton className="h-3 w-full" />
            </div>
            <span className="sr-only">{copy.dashboard.loadingRankText}</span>
          </div>
        ) : (
          <div className="grid grid-cols-1 gap-4 md:grid-cols-[auto_minmax(0,1fr)_minmax(160px,240px)] md:items-center md:gap-6">
            <RankBadge cefr={proficiency.cefr} toeflRange={proficiency.toeflRange} />
            <div className="flex flex-col gap-0.5 md:border-l md:border-border-subtle md:pl-6">
              <span className="text-xs text-text-secondary">{copy.dashboard.profile}</span>
              <span className="text-sm font-medium text-text-primary">
                {localizeProfileLabel(copy, proficiency.profileLabel)}
              </span>
              <span className="mt-1 text-xs text-text-secondary">
                {copy.dashboard.weightedScore}{' '}
                <span className="font-mono text-sm font-semibold text-text-primary">
                  {proficiency.score.toFixed(1)}/100
                </span>
              </span>
            </div>
            <div className="md:border-l md:border-border-subtle md:pl-6">
              <ProgressBar value={proficiency.score} label={copy.dashboard.proficiencyLabel} />
            </div>
          </div>
        )}

        <p className="text-xs leading-[1.35] text-text-secondary">
          {copy.dashboard.disclaimer}
        </p>
      </GlassCard>

      <section id="course-catalog" className="scroll-mt-24 flex flex-col gap-4">
        <SectionHeading
          title={copy.dashboard.catalogTitle}
          description={
            isLoading
              ? copy.dashboard.catalogLoading
              : filteredCourses.length === 1
                ? copy.dashboard.catalogCountOne
                : formatCopy(copy.dashboard.catalogCount, { count: filteredCourses.length })
          }
          action={
            <SegmentedControl
              options={DIFFICULTY_FILTERS.map((filter) => ({
                value: filter,
                label: difficultyLabel(filter),
              }))}
              value={selectedDifficulty}
              onChange={setSelectedDifficulty}
              ariaLabel={copy.dashboard.filterDifficulty}
            />
          }
        />

        {isLoading ? (
          <div
            role="group"
            aria-label={copy.dashboard.filterSection}
            className="grid grid-cols-2 gap-2 sm:grid-cols-3 lg:grid-cols-5"
          >
            {SECTION_FILTERS.map((value) => (
              <Skeleton key={value} className="h-[52px] w-full" />
            ))}
          </div>
        ) : (
          <div
            role="group"
            aria-label={copy.dashboard.filterSection}
            className="grid grid-cols-2 gap-2 sm:grid-cols-3 lg:grid-cols-5"
          >
            {SECTION_FILTERS.map((value) => {
              const Icon = value === 'all' ? LayoutGrid : SECTION_ICONS[value];
              const count = value === 'all' ? courses.length : sectionCounts[value];
              const selected = selectedSection === value;
              return (
                <button
                  key={value}
                  type="button"
                  aria-pressed={selected}
                  onClick={() => setSelectedSection(value)}
                  className={sectionCardClass(selected)}
                >
                  <Icon
                    className="h-4 w-4 shrink-0"
                    strokeWidth={1.75}
                    aria-hidden="true"
                  />
                  <span className="min-w-0 flex-1 leading-[1.3]">{sectionLabel(value)}</span>
                  <span className="font-mono text-xs font-semibold">{count}</span>
                </button>
              );
            })}
          </div>
        )}

        {!isLoading && missingSections.length > 0 ? (
          <InlineAlert
            tone="info"
            className="flex flex-col items-start justify-between gap-3 sm:flex-row sm:items-center"
          >
            <p className="min-w-0">
              {formatCopy(copy.dashboard.missingSectionsNotice, {
                loaded: courses.length,
                total: TOTAL_MODULES,
                sections: missingSections.map((section) => copy.sections[section]).join(', '),
              })}
            </p>
            {onRetry ? (
              <Button variant="default" onClick={onRetry} className="shrink-0">
                {copy.dashboard.reloadCourses}
              </Button>
            ) : null}
          </InlineAlert>
        ) : null}

        <div className="flex min-w-0 flex-col gap-4">
          {isLoading ? (
              <GlassCard
                noPadding
                className="flex flex-col divide-y divide-border-subtle overflow-hidden"
                role="status"
                aria-label={copy.dashboard.catalogLoading}
              >
                {[0, 1, 2, 3].map((index) => (
                  <div
                    key={index}
                    className="flex flex-col gap-3 px-4 py-4 md:flex-row md:items-center md:justify-between md:gap-4"
                  >
                    <div className="flex min-w-0 flex-1 flex-col gap-2">
                      <Skeleton className="h-4 w-1/2" />
                      <Skeleton className="h-3 w-4/5" />
                      <Skeleton className="h-3 w-1/3" />
                    </div>
                    <Skeleton className="h-9 w-full md:w-28" />
                  </div>
                ))}
                <span className="sr-only">{copy.dashboard.catalogLoading}</span>
              </GlassCard>
            ) : filteredCourses.length === 0 ? (
              <EmptyState
                title={
                  courses.length === 0
                    ? copy.dashboard.emptyNoCoursesTitle
                    : isSelectedSectionEmpty
                      ? formatCopy(copy.dashboard.emptySectionTitle, {
                          section: copy.sections[selectedSection as CourseSection],
                        })
                      : copy.dashboard.emptyFilterTitle
                }
                description={
                  courses.length === 0
                    ? copy.dashboard.emptyNoCoursesDescription
                    : isSelectedSectionEmpty
                      ? formatCopy(copy.dashboard.emptySectionDescription, {
                          section: copy.sections[selectedSection as CourseSection],
                          loaded: courses.length,
                          total: TOTAL_MODULES,
                        })
                      : copy.dashboard.emptyFilterDescription
                }
                ctaLabel={
                  courses.length === 0 && onRetry
                    ? copy.dashboard.reloadCourses
                    : copy.dashboard.showAllCourses
                }
                onCtaClick={() => {
                  if (courses.length === 0 && onRetry) {
                    onRetry();
                  } else {
                    resetFilters();
                  }
                }}
              />
          ) : (
            <GlassCard noPadding className="overflow-hidden">
              <div className="flex flex-col divide-y divide-border-subtle">
                {groupedCourses.map(({ section, items }) => {
                  const Icon = SECTION_ICONS[section];
                  return (
                    <div key={section}>
                      <div className="flex items-center justify-between gap-2 border-b border-border-subtle bg-glass-surface px-4 py-3">
                        <div className="flex items-center gap-2">
                          <Icon
                            className="h-4 w-4 text-accent-text"
                            strokeWidth={1.75}
                            aria-hidden="true"
                          />
                          <h3 className="text-sm font-semibold text-text-primary">
                            {copy.sections[section]}
                          </h3>
                        </div>
                        <span className="font-mono text-xs font-semibold text-text-secondary">
                          {items.length === 1
                            ? copy.dashboard.catalogGroupCountOne
                            : formatCopy(copy.dashboard.catalogGroupCount, { count: items.length })}
                        </span>
                      </div>
                      <ul className="divide-y divide-border-subtle">
                        {items.map((course) => (
                          <CourseRow
                            key={course.id}
                            course={course}
                            progress={progressByCourseId[course.id]}
                            onOpen={onOpenCourse}
                          />
                        ))}
                      </ul>
                    </div>
                  );
                })}
              </div>
            </GlassCard>
          )}
        </div>
      </section>
    </div>
  );
}
