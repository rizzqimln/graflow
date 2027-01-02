import { CheckCircle2, Clock } from 'lucide-react';
import { useLanguage } from '../../lib/i18nContext';
import { formatCopy } from '../../lib/i18nHelpers';
import { getCourseCefrLevel } from '../../lib/curriculumCatalog';
import { calculateLessonXp } from '../../lib/gamification';
import type { Course, CourseStatus, DoingCourse } from '../../types/curriculum';
import { SECTION_ICONS } from './sectionIcons';
import { Badge, type BadgeTone } from '../ui/Badge';
import { Button } from '../ui/Button';
import { ProgressBar } from '../ui/ProgressBar';

export interface CourseRowProps {
  course: Course;
  progress?: DoingCourse;
  onOpen: (courseId: string) => void;
}

export function CourseRow({ course, progress, onOpen }: CourseRowProps) {
  const { copy } = useLanguage();
  const status: CourseStatus = progress?.status ?? 'not_started';
  const bestScore = progress?.best_quiz_score ?? 0;

  const statusMeta: Record<CourseStatus, { label: string; tone: BadgeTone }> = {
    not_started: { label: copy.courseCard.notStarted, tone: 'neutral' },
    in_progress: { label: copy.courseCard.inProgress, tone: 'accent' },
    completed: { label: copy.courseCard.completed, tone: 'success' },
  };
  const currentStatus = statusMeta[status];
  const SectionIcon = SECTION_ICONS[course.section];
  const cefrLevel = getCourseCefrLevel(course) ?? course.cefr_band;
  const maxXp = calculateLessonXp(100, course.difficulty_weight);
  const earnedXp = calculateLessonXp(bestScore, course.difficulty_weight);

  return (
    <li className="grid grid-cols-1 gap-3 px-4 py-4 transition-colors hover:bg-glass-surface-hover sm:px-5 md:grid-cols-[52px_minmax(0,1fr)_auto] md:items-center md:gap-4">
      <div className="flex items-center gap-2.5 md:flex-col md:items-center md:gap-1">
        <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-[8px] border border-border-subtle bg-accent-action/20 text-accent-text">
          <SectionIcon className="h-5 w-5" strokeWidth={1.75} aria-hidden="true" />
        </span>
        <span className="font-mono text-[11px] font-semibold tabular-nums text-text-secondary">
          {String(course.order).padStart(2, '0')}
        </span>
      </div>

      <div className="flex min-w-0 flex-col gap-1.5">
        <div className="flex flex-wrap items-center gap-2">
          <h4 className="text-sm font-semibold leading-[1.4] text-text-primary">{course.title}</h4>
          <Badge tone={currentStatus.tone}>
            {status === 'completed' ? (
              <CheckCircle2 className="h-3 w-3" aria-hidden="true" />
            ) : null}
            {currentStatus.label}
          </Badge>
        </div>
        <p className="text-[13px] leading-[1.45] text-text-secondary">{course.description}</p>
        <div className="flex flex-wrap items-center gap-x-3 gap-y-1 text-xs text-text-secondary">
          <span className="font-mono font-medium text-accent-text">
            {copy.tracks[course.difficulty_level]} · {cefrLevel}
          </span>
          <span className="inline-flex items-center gap-1">
            <Clock className="h-3 w-3" aria-hidden="true" />
            {formatCopy(copy.courseCard.min, { count: course.estimated_minutes })}
          </span>
          <span className="font-mono font-medium tabular-nums text-accent-text">
            {status === 'completed'
              ? formatCopy(copy.courseCard.xpEarned, { xp: earnedXp })
              : formatCopy(copy.courseCard.xpUpTo, { xp: maxXp })}
          </span>
          {course.grammar_tags.map((tag) => (
            <span key={tag} className="font-mono font-medium">
              {tag}
            </span>
          ))}
        </div>
        {status === 'completed' ? (
          <div className="mt-1 max-w-[220px]">
            <ProgressBar value={bestScore} label={copy.courseCard.bestScore} />
          </div>
        ) : null}
        {status === 'in_progress' ? (
          <p className="text-xs leading-[1.4] text-text-secondary">{copy.courseCard.openedHint}</p>
        ) : null}
      </div>

      <Button
        variant={status === 'in_progress' ? 'primary' : 'default'}
        onClick={() => onOpen(course.id)}
        className="w-full md:w-auto"
      >
        {status === 'completed'
          ? copy.courseCard.review
          : status === 'in_progress'
            ? copy.courseCard.continue
            : copy.courseCard.start}
      </Button>
    </li>
  );
}
