import { useMemo, useRef, useState } from 'react';
import { Clock, LayoutGrid, Search, X } from 'lucide-react';
import { CourseRow } from '../components/dashboard/CourseRow';
import { QuestionGeneratorPrototype } from '../components/dashboard/QuestionGeneratorPrototype';
import { SECTION_ICONS } from '../components/dashboard/sectionIcons';
import { StudyProgressCard } from '../components/dashboard/StudyProgressCard';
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
import {
  CEFR_LEVELS,
  MODULES_PER_CEFR_LEVEL,
  SECTION_ORDER,
  TOTAL_MODULES,
  getCourseCefrLevel,
} from '../lib/curriculumCatalog';
import { calculateGamification, calculateLessonXp } from '../lib/gamification';
import { useLanguage } from '../lib/i18nContext';
import { formatCopy, localizeProfileLabel } from '../lib/i18nHelpers';
import type {
  Course,
  CourseSection,
  CourseStatus,
  DailyTask,
  DoingCourse,
  CefrLevel,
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

type LevelFilter = 'all' | CefrLevel;
type SectionFilter = 'all' | CourseSection;
type StatusFilter = 'all' | CourseStatus;
type CurriculumGroup = {
  key: string;
  label: string;
  items: Course[];
  level?: CefrLevel;
  section?: CourseSection;
};

const LEVEL_FILTERS: LevelFilter[] = ['all', ...CEFR_LEVELS];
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
  const [selectedLevel, setSelectedLevel] = useState<LevelFilter>('all');
  const [selectedSection, setSelectedSection] = useState<SectionFilter>('all');
  const [selectedStatus, setSelectedStatus] = useState<StatusFilter>('all');
  const [searchQuery, setSearchQuery] = useState('');
  const [filterAnnouncement, setFilterAnnouncement] = useState('');
  const catalogHeadingRef = useRef<HTMLDivElement>(null);

  const completedCount = useMemo(
    () => Object.values(progressByCourseId).filter((record) => record.status === 'completed').length,
    [progressByCourseId]
  );

  const gamification = useMemo(
    () => calculateGamification(courses, progressByCourseId, tasks),
    [courses, progressByCourseId, tasks]
  );

  const coursesByLevel = useMemo(
    () =>
      Object.fromEntries(
        CEFR_LEVELS.map((level) => [
          level,
          courses.filter((course) => getCourseCefrLevel(course) === level),
        ])
      ) as Record<CefrLevel, Course[]>,
    [courses]
  );

  const rankStudyFocus = useMemo(() => {
    const levelsWithUnfinishedCourses = CEFR_LEVELS.map((level) => ({
      level,
      courses: coursesByLevel[level],
      unfinishedCount: coursesByLevel[level].filter(
        (course) => progressByCourseId[course.id]?.status !== 'completed'
      ).length,
    })).filter((group) => group.unfinishedCount > 0);

    const estimatedLevelIndex = CEFR_LEVELS.indexOf(proficiency.cefr);
    const focusLevel = levelsWithUnfinishedCourses.sort(
      (a, b) =>
        Math.abs(CEFR_LEVELS.indexOf(a.level) - estimatedLevelIndex) -
        Math.abs(CEFR_LEVELS.indexOf(b.level) - estimatedLevelIndex)
    )[0];
    if (!focusLevel) return null;

    const focusSection = SECTION_ORDER.map((section) => {
      const sectionCourses = focusLevel.courses.filter((course) => course.section === section);
      return {
        section,
        total: sectionCourses.length,
        unfinishedCount: sectionCourses.filter(
          (course) => progressByCourseId[course.id]?.status !== 'completed'
        ).length,
      };
    })
      .filter((group) => group.unfinishedCount > 0)
      .sort((a, b) => b.unfinishedCount - a.unfinishedCount)[0];

    return focusSection ? { level: focusLevel.level, ...focusSection } : null;
  }, [coursesByLevel, proficiency.cefr, progressByCourseId]);

  const levelCourses = selectedLevel === 'all' ? courses : coursesByLevel[selectedLevel];
  const levelSectionCounts = useMemo(() => {
    const counts: Record<CourseSection, number> = {
      grammar: 0,
      reading: 0,
      vocabulary: 0,
      writing: 0,
    };
    for (const course of levelCourses) counts[course.section] += 1;
    return counts;
  }, [levelCourses]);
  const levelCompletedCount = levelCourses.filter(
    (course) => progressByCourseId[course.id]?.status === 'completed'
  ).length;
  const isSelectedLevelEmpty = selectedLevel !== 'all' && levelCourses.length === 0;
  const isSelectedSectionEmpty =
    levelCourses.length > 0 && selectedSection !== 'all' && levelSectionCounts[selectedSection] === 0;
  const selectedSectionName = selectedSection === 'all' ? '' : copy.sections[selectedSection];
  const selectedLevelName = selectedLevel === 'all' ? copy.dashboard.allLevels : selectedLevel;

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
    const query = searchQuery.trim().toLocaleLowerCase();
    return levelCourses.filter((course) => {
      const matchesSection = selectedSection === 'all' || course.section === selectedSection;
      const status: CourseStatus = progressByCourseId[course.id]?.status ?? 'not_started';
      const matchesStatus = selectedStatus === 'all' || status === selectedStatus;
      const matchesQuery =
        !query ||
        `${course.title} ${course.description} ${course.grammar_tags.join(' ')}`
          .toLocaleLowerCase()
          .includes(query);
      return matchesSection && matchesStatus && matchesQuery;
    });
  }, [levelCourses, progressByCourseId, searchQuery, selectedSection, selectedStatus]);

  const groupedCourses = useMemo<CurriculumGroup[]>(() => {
    if (selectedLevel === 'all') {
      return CEFR_LEVELS.map((level) => ({
        key: `level-${level}`,
        label: level,
        level,
        items: filteredCourses
          .filter((course) => getCourseCefrLevel(course) === level)
          .sort((a, b) => a.order - b.order),
      })).filter((group) => group.items.length > 0);
    }

    return SECTION_ORDER.map((section) => ({
      key: `section-${section}`,
      label: copy.sections[section],
      section,
      items: filteredCourses
        .filter((course) => course.section === section)
        .sort((a, b) => a.order - b.order),
    })).filter((group) => group.items.length > 0);
  }, [copy.sections, filteredCourses, selectedLevel]);

  const scrollToCatalog = () => {
    const catalog = document.getElementById('course-catalog');
    catalog?.scrollIntoView({
      behavior: window.matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth',
    });
    catalogHeadingRef.current?.focus({ preventScroll: true });
  };

  const sectionLabel = (value: SectionFilter) =>
    value === 'all' ? copy.sections.all : copy.sections[value];

  const resetFilters = () => {
    setSelectedLevel('all');
    setSelectedSection('all');
    setSelectedStatus('all');
    setSearchQuery('');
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

  const levelCardClass = (selected: boolean) =>
    [
      'flex min-h-[84px] min-w-0 flex-col justify-between gap-1 rounded-[8px] border px-3 py-2.5 text-left transition-colors',
      selected
        ? 'btn-glass-active'
        : 'border-border-control bg-glass-surface text-text-secondary hover:border-text-primary hover:bg-glass-surface-hover hover:text-text-primary',
    ].join(' ');

  const showNextUp = isLoading || nextUp !== null;
  const NextUpIcon = nextUp ? SECTION_ICONS[nextUp.course.section] : null;

  return (
    <div className="dashboard-page">
      <section className="flex flex-col gap-1">
        <h1 className="break-words text-[28px] font-bold leading-[1.2] tracking-tight text-text-primary">
          {formatCopy(copy.dashboard.welcome, { name: userName })}
        </h1>
        <p className="text-sm leading-[1.55] text-text-secondary">
          {courses.length === 1
            ? copy.dashboard.subtitleOne
            : courses.length > 0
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

      <section aria-labelledby="spotlight-heading" className="flex flex-col gap-3">
        <div className="flex items-center justify-between gap-2">
          <h2 id="spotlight-heading" className="text-base font-semibold text-text-primary">
            {copy.dashboard.spotlightTitle}
          </h2>
          <button
            type="button"
            onClick={scrollToCatalog}
            className="min-h-[44px] rounded-[6px] px-2.5 text-xs font-medium text-accent-text transition-colors hover:bg-glass-accent md:min-h-[34px]"
          >
            {copy.dashboard.viewAllCatalog}
          </button>
        </div>

        <div className="dashboard-spotlight">
          {showNextUp ? (
            <div className="min-w-0">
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
                      <h3 className="font-mono text-xs font-semibold text-accent-action">
                        {copy.dashboard.nextUp}
                      </h3>
                      <span className="font-mono text-xs font-medium text-text-inverse/75">
                        {formatCopy(copy.lesson.module, {
                          number: String(nextUp.course.order).padStart(2, '0'),
                        })}
                      </span>
                    </div>
                    <div className="flex items-start gap-3">
                      <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-[8px] border border-text-inverse/20 bg-text-inverse/10 text-accent-action">
                        {NextUpIcon ? (
                          <NextUpIcon className="h-5 w-5" strokeWidth={1.75} aria-hidden="true" />
                        ) : null}
                      </span>
                      <div className="flex min-w-0 flex-col gap-1">
                        <span className="text-xs font-medium text-text-inverse/75">
                          {copy.sections[nextUp.course.section]} ·{' '}
                          {copy.tracks[nextUp.course.difficulty_level]} ·{' '}
                          {getCourseCefrLevel(nextUp.course) ?? nextUp.course.cefr_band}
                        </span>
                        <h4 className="text-lg font-semibold leading-[1.3] tracking-tight text-text-inverse">
                          {nextUp.course.title}
                        </h4>
                        <p className="text-[13px] leading-[1.5] text-text-inverse/75">
                          {nextUp.course.description}
                        </p>
                        <div className="mt-1 flex flex-wrap items-center gap-x-3 gap-y-1.5 text-xs text-text-inverse/80">
                          <span className="inline-flex items-center gap-1">
                            <Clock className="h-3.5 w-3.5 text-accent-action" aria-hidden="true" />
                            {formatCopy(copy.courseCard.min, {
                              count: nextUp.course.estimated_minutes,
                            })}
                          </span>
                          <span className="font-mono font-medium tabular-nums text-accent-action">
                            {formatCopy(copy.courseCard.xpUpTo, {
                              xp: calculateLessonXp(100, nextUp.course.difficulty_weight),
                            })}
                          </span>
                          {nextUp.course.grammar_tags.slice(0, 3).map((tag) => (
                            <span
                              key={tag}
                              className="rounded-[6px] border border-text-inverse/20 bg-text-inverse/10 px-2 py-0.5 font-mono text-[11px] text-text-inverse/90"
                            >
                              {tag}
                            </span>
                          ))}
                        </div>
                      </div>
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

          <GlassCard className={`dashboard-rank flex h-full flex-col justify-between gap-4 p-[18px] ${showNextUp ? '' : 'md:col-span-2'}`}>
            <div className="flex flex-col gap-3.5">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <h3 className="text-base font-semibold leading-[1.4] text-text-primary">
                  {copy.dashboard.rankTitle}
                </h3>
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
                  className="flex flex-col gap-4"
                  role="status"
                  aria-label={copy.dashboard.loadingRank}
                >
                  <Skeleton className="h-10 w-28" />
                  <Skeleton className="h-3 w-full" />
                  <Skeleton className="h-3 w-3/4" />
                  <span className="sr-only">{copy.dashboard.loadingRankText}</span>
                </div>
              ) : (
                <div className="flex flex-col gap-3">
                  <div className="flex flex-col gap-2 xl:flex-row xl:items-center xl:justify-between">
                    <RankBadge cefr={proficiency.cefr} toeflRange={proficiency.toeflRange} />
                    <div className="flex flex-col xl:items-end">
                      <span className="text-xs text-text-secondary">
                        {localizeProfileLabel(copy, proficiency.profileLabel)}
                      </span>
                      <span className="text-xs text-text-secondary">
                        {copy.dashboard.weightedScore}{' '}
                        <span className="font-mono text-sm font-semibold text-text-primary">
                          {proficiency.score.toFixed(1)}/100
                        </span>
                      </span>
                    </div>
                  </div>
                  <ProgressBar value={proficiency.score} label={copy.dashboard.proficiencyLabel} />
                  <p className="text-xs leading-[1.5] text-text-secondary">
                    {courses.length === 0
                      ? copy.dashboard.scoreExplanationNoCourses
                      : rankStudyFocus
                        ? formatCopy(copy.dashboard.scoreExplanation, {
                            level: rankStudyFocus.level,
                            section: copy.sections[rankStudyFocus.section],
                          })
                        : copy.dashboard.scoreExplanationComplete}
                  </p>
                </div>
              )}
            </div>

            {!isLoading ? (
              <div className="flex flex-col gap-2 border-t border-border-subtle pt-3.5 sm:flex-row sm:items-center sm:justify-between">
                <p className="max-w-[300px] text-[11px] leading-[1.35] text-text-secondary">
                  {copy.dashboard.disclaimer}
                </p>
                <Button
                  variant="default"
                  onClick={() => {
                    const nextLevel = rankStudyFocus?.level ?? proficiency.cefr;
                    const nextSection = rankStudyFocus?.section ?? 'all';
                    setSelectedLevel(nextLevel);
                    setSelectedSection(nextSection);
                    setSelectedStatus('all');
                    setSearchQuery('');
                    const count = courses.filter(
                      (course) =>
                        getCourseCefrLevel(course) === nextLevel &&
                        (nextSection === 'all' || course.section === nextSection)
                    ).length;
                    setFilterAnnouncement(
                      formatCopy(copy.dashboard.filterChangedAnnouncement, {
                        level: nextLevel,
                        section: sectionLabel(nextSection),
                        count,
                      })
                    );
                    scrollToCatalog();
                  }}
                  className="w-full shrink-0 sm:w-auto"
                >
                  {rankStudyFocus
                    ? formatCopy(copy.dashboard.browseStudyFocus, {
                        level: rankStudyFocus.level,
                        section: copy.sections[rankStudyFocus.section],
                      })
                    : formatCopy(copy.dashboard.browseLevelLessons, { level: proficiency.cefr })}
                </Button>
              </div>
            ) : null}
          </GlassCard>
        </div>
      </section>

      <QuestionGeneratorPrototype courses={courses} isLoading={isLoading} />

      <div className="dashboard-workspace">
        <section id="course-catalog" className="dashboard-catalog scroll-mt-24 flex flex-col gap-4">
          <div ref={catalogHeadingRef} tabIndex={-1} className="rounded-[6px] focus:outline-none">
            <SectionHeading
              title={copy.dashboard.catalogTitle}
              description={
                isLoading
                  ? copy.dashboard.catalogLoading
                  : filteredCourses.length === 1
                    ? copy.dashboard.catalogCountOne
                    : formatCopy(copy.dashboard.catalogCount, { count: filteredCourses.length })
              }
            />
          </div>
          <p aria-live="polite" className="sr-only">
            {filterAnnouncement}
          </p>

          {!isLoading && courses.length < TOTAL_MODULES ? (
            <InlineAlert
              tone="info"
              className="flex flex-col items-start justify-between gap-3 sm:flex-row sm:items-center"
            >
              <p className="min-w-0">
                {formatCopy(copy.dashboard.incompleteCurriculumNotice, {
                  loaded: courses.length,
                  total: TOTAL_MODULES,
                })}
              </p>
              {onRetry ? (
                <Button variant="default" onClick={onRetry} className="w-full shrink-0 sm:w-auto">
                  {copy.dashboard.reloadCourses}
                </Button>
              ) : null}
            </InlineAlert>
          ) : null}

          {!isLoading && courses.length > 0 ? (
            <div className="flex flex-col gap-3 sm:flex-row sm:items-end sm:justify-between">
              <div className="flex min-w-0 flex-1 flex-col gap-1">
                <label
                  htmlFor="catalog-search"
                  className="text-xs font-medium text-text-primary"
                >
                  {copy.dashboard.catalogSearchLabel}
                </label>
                <div className="relative">
                  <Search
                    className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-text-secondary"
                    aria-hidden="true"
                  />
                  <input
                    id="catalog-search"
                    type="search"
                    value={searchQuery}
                    onChange={(event) => setSearchQuery(event.target.value)}
                    placeholder={copy.dashboard.catalogSearchPlaceholder}
                    className="input-glass min-h-[44px] w-full pl-9 pr-9 text-[16px] leading-[1.45] md:h-[38px] md:min-h-[38px] md:text-[13px]"
                  />
                  {searchQuery ? (
                    <button
                      type="button"
                      aria-label={copy.dashboard.clearSearch}
                      onClick={() => setSearchQuery('')}
                      className="absolute right-1.5 top-1/2 inline-flex h-8 w-8 -translate-y-1/2 items-center justify-center rounded-[6px] text-text-secondary hover:bg-surface-third/5 hover:text-text-primary"
                    >
                      <X className="h-4 w-4" aria-hidden="true" />
                    </button>
                  ) : null}
                </div>
              </div>

              <div className="flex flex-col gap-1 sm:shrink-0">
                <span className="text-xs font-medium text-text-primary">
                  {copy.dashboard.statusFilterLabel}
                </span>
                <SegmentedControl
                  options={[
                    { value: 'all', label: copy.dashboard.statusAll },
                    { value: 'not_started', label: copy.courseCard.notStarted },
                    { value: 'in_progress', label: copy.courseCard.inProgress },
                    { value: 'completed', label: copy.courseCard.completed },
                  ]}
                  value={selectedStatus}
                  onChange={setSelectedStatus}
                  ariaLabel={copy.dashboard.statusFilterLabel}
                  size="compact"
                  className="[&>button]:md:h-[38px] [&>button]:md:min-h-[38px]"
                />
              </div>
            </div>
          ) : null}

          <h3 className="text-xs font-semibold text-text-primary">
            {copy.dashboard.levelFilterTitle}
          </h3>
          {isLoading ? (
            <div
              role="group"
              aria-label={copy.dashboard.filterCefrLevel}
              className="grid grid-cols-2 gap-2 sm:grid-cols-4 lg:grid-cols-7"
            >
              {LEVEL_FILTERS.map((value) => (
                <Skeleton
                  key={value}
                  className={[
                    'h-[74px] w-full',
                    value === 'all' ? 'col-span-2 sm:col-span-2 lg:col-span-1' : '',
                  ]
                    .filter(Boolean)
                    .join(' ')}
                />
              ))}
            </div>
          ) : (
            <div
              role="group"
              aria-label={copy.dashboard.filterCefrLevel}
              className="grid grid-cols-2 gap-2 sm:grid-cols-4 lg:grid-cols-7"
            >
              {LEVEL_FILTERS.map((value) => {
                const loaded = value === 'all' ? courses.length : coursesByLevel[value].length;
                const target = value === 'all' ? TOTAL_MODULES : MODULES_PER_CEFR_LEVEL;
                const selected = selectedLevel === value;
                const levelDescription =
                  value === 'all'
                    ? copy.dashboard.allLevelsDescription
                    : copy.dashboard.levelDescriptions[value];
                return (
                  <button
                    key={value}
                    type="button"
                    aria-pressed={selected}
                    onClick={() => {
                      setSelectedLevel(value);
                      setSelectedSection('all');
                    }}
                    className={[
                      levelCardClass(selected),
                      value === 'all' ? 'col-span-2 sm:col-span-2 lg:col-span-1' : '',
                    ]
                      .filter(Boolean)
                      .join(' ')}
                  >
                    <span className="font-mono text-sm font-semibold text-text-primary">
                      {value === 'all' ? copy.dashboard.allLevels : value}
                    </span>
                    <span
                      className={[
                        'text-[11px] leading-[1.3]',
                        selected ? 'text-text-primary' : 'text-text-secondary',
                      ].join(' ')}
                    >
                      {levelDescription}
                    </span>
                    <span
                      className={[
                        'mt-auto pt-0.5 text-[11px] leading-[1.3]',
                        selected ? 'text-text-primary' : 'text-text-secondary',
                      ].join(' ')}
                    >
                      {formatCopy(copy.dashboard.levelCoverage, { loaded, total: target })}
                    </span>
                  </button>
                );
              })}
            </div>
          )}

          {!isLoading ? (
            <div className="flex flex-wrap items-center justify-between gap-2 text-xs text-text-secondary">
              <span>{copy.dashboard.levelCatalogSummary}</span>
              <span className="font-medium text-text-primary">
                {formatCopy(copy.dashboard.levelProgress, {
                  completed: levelCompletedCount,
                  loaded: levelCourses.length,
                })}
              </span>
            </div>
          ) : null}

          <h3 className="text-xs font-semibold text-text-primary">
            {copy.dashboard.sectionFilterTitle}
          </h3>
          {isLoading ? (
            <div
              role="group"
              aria-label={copy.dashboard.filterSection}
              className="grid grid-cols-2 gap-2 sm:grid-cols-4 lg:grid-cols-5"
            >
              {SECTION_FILTERS.map((value) => (
                <Skeleton
                  key={value}
                  className={[
                    'h-[52px] w-full',
                    value === 'all' ? 'col-span-2 sm:col-span-4 lg:col-span-1' : '',
                  ]
                    .filter(Boolean)
                    .join(' ')}
                />
              ))}
            </div>
          ) : (
            <div
              role="group"
              aria-label={copy.dashboard.filterSection}
              className="grid grid-cols-2 gap-2 sm:grid-cols-4 lg:grid-cols-5"
            >
              {SECTION_FILTERS.map((value) => {
                const Icon = value === 'all' ? LayoutGrid : SECTION_ICONS[value];
                const count = value === 'all' ? levelCourses.length : levelSectionCounts[value];
                const selected = selectedSection === value;
                return (
                  <button
                    key={value}
                    type="button"
                    aria-pressed={selected}
                    onClick={() => setSelectedSection(value)}
                    className={[
                      sectionCardClass(selected),
                      value === 'all' ? 'col-span-2 sm:col-span-4 lg:col-span-1' : '',
                    ]
                      .filter(Boolean)
                      .join(' ')}
                  >
                    <Icon className="h-4 w-4 shrink-0" strokeWidth={1.75} aria-hidden="true" />
                    <span className="min-w-0 flex-1 leading-[1.3]">{sectionLabel(value)}</span>
                    <span className="font-mono text-xs font-semibold">{count}</span>
                  </button>
                );
              })}
            </div>
          )}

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
                      : isSelectedLevelEmpty
                        ? formatCopy(copy.dashboard.emptyLevelTitle, { level: selectedLevel })
                      : isSelectedSectionEmpty
                          ? formatCopy(copy.dashboard.emptyLevelSectionTitle, {
                              section: selectedSectionName,
                              level: selectedLevelName,
                            })
                          : copy.dashboard.emptyFilterTitle
                  }
                  description={
                    courses.length === 0
                      ? copy.dashboard.emptyNoCoursesDescription
                      : isSelectedLevelEmpty
                        ? formatCopy(copy.dashboard.emptyLevelDescription, { level: selectedLevel })
                        : isSelectedSectionEmpty
                          ? formatCopy(copy.dashboard.emptyLevelSectionDescription, {
                              section: selectedSectionName,
                              level: selectedLevelName,
                            })
                          : copy.dashboard.emptyFilterDescription
                  }
                  ctaLabel={
                    courses.length === 0 && onRetry
                      ? copy.dashboard.reloadCourses
                      : isSelectedLevelEmpty
                        ? copy.dashboard.showAllLevels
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
                <div
                  className="dashboard-course-list flex flex-col divide-y divide-border-subtle"
                  role="region"
                  aria-label={copy.dashboard.catalogListLabel}
                  tabIndex={0}
                >
                  {groupedCourses.map((group) => {
                    const Icon = group.section ? SECTION_ICONS[group.section] : null;
                    return (
                      <div key={group.key}>
                        <div className="dashboard-course-group-heading flex items-center justify-between gap-2 border-b border-border-subtle bg-glass-surface-hover px-4 py-3">
                          <div className="flex items-center gap-2">
                            {Icon ? (
                              <Icon
                                className="h-4 w-4 text-accent-text"
                                strokeWidth={1.75}
                                aria-hidden="true"
                              />
                            ) : null}
                            <h3 className="text-sm font-semibold text-text-primary">
                              {group.label}
                            </h3>
                          </div>
                          <span className="font-mono text-xs font-semibold text-text-secondary">
                            {group.items.length === 1
                              ? copy.dashboard.catalogGroupCountOne
                              : formatCopy(copy.dashboard.catalogGroupCount, { count: group.items.length })}
                          </span>
                        </div>
                        <ul className="divide-y divide-border-subtle">
                          {group.items.map((course) => (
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

        <aside className="dashboard-side">
          <div className="min-w-0">
            {isLoading ? (
              <GlassCard
                className="flex flex-col gap-3.5"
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

          <StudyProgressCard summary={gamification} isLoading={isLoading} />
        </aside>
      </div>
    </div>
  );
}
