import { ArrowRight, CheckCircle2, Clock } from 'lucide-react';
import type { Course, CourseStatus, DoingCourse } from '../../types/curriculum';
import { Button } from '../ui/Button';
import { GlassCard } from '../ui/GlassCard';
import { ProgressBar } from '../ui/RankBadge';

export interface CourseCardProps {
  course: Course;
  progress?: DoingCourse;
  onOpen: (courseId: string) => void;
}

const STATUS_META: Record<CourseStatus, { label: string; className: string }> = {
  not_started: {
    label: 'Not Started',
    className: 'border-white/10 bg-[#363636]/40 text-[#A1A1AA]',
  },
  in_progress: {
    label: 'In Progress',
    className: 'border-[#F59E0B]/40 bg-[#F59E0B]/12 text-[#F59E0B]',
  },
  completed: {
    label: 'Completed',
    className: 'border-[#22C55E]/40 bg-[#22C55E]/12 text-[#22C55E]',
  },
};

export function CourseCard({ course, progress, onOpen }: CourseCardProps) {
  const status: CourseStatus = progress?.status ?? 'not_started';
  const bestScore = progress?.best_quiz_score ?? 0;
  const statusMeta = STATUS_META[status];
  const progressValue = status === 'completed' ? bestScore : status === 'in_progress' ? 35 : 0;

  return (
    <GlassCard interactive className="flex h-full flex-col justify-between gap-[16px]">
      <div className="flex flex-col gap-[10px]">
        <div className="flex flex-wrap items-center justify-between gap-[8px]">
          <div className="flex items-center gap-[6px]">
            <span className="rounded-[6px] border border-white/10 bg-[#363636]/60 px-[6px] py-[2px] font-mono text-[11px] font-semibold text-[#F4F4F6]">
              {String(course.order).padStart(2, '0')}
            </span>
            <span className="rounded-[6px] border border-[#CB58DB]/30 bg-[#CB58DB]/15 px-[6px] py-[2px] font-mono text-[11px] font-semibold text-[#CB58DB]">
              {course.difficulty_level} · {course.cefr_band}
            </span>
          </div>
          <span
            className={`inline-flex items-center gap-[4px] rounded-[6px] border px-[6px] py-[2px] text-[11px] font-medium ${statusMeta.className}`}
          >
            {status === 'completed' ? <CheckCircle2 className="h-[12px] w-[12px]" /> : null}
            {statusMeta.label}
          </span>
        </div>

        <div className="flex flex-col gap-[4px]">
          <h3 className="text-[16px] font-semibold leading-[1.35] text-[#F4F4F6]">
            {course.title}
          </h3>
          <p className="text-[13px] leading-[1.45] text-[#A1A1AA]">{course.description}</p>
        </div>

        <div className="flex flex-wrap items-center gap-[6px]">
          {course.grammar_tags.map((tag) => (
            <span
              key={tag}
              className="rounded-[4px] border border-white/10 bg-white/5 px-[6px] py-[2px] font-mono text-[10px] font-medium text-[#A1A1AA]"
            >
              {tag}
            </span>
          ))}
          <span className="ml-auto inline-flex items-center gap-[4px] text-[11px] text-[#71717A]">
            <Clock className="h-[12px] w-[12px]" />
            {course.estimated_minutes} min
          </span>
        </div>
      </div>

      <div className="flex flex-col gap-[12px]">
        <ProgressBar
          value={progressValue}
          label={status === 'completed' ? 'Best quiz score' : status === 'in_progress' ? 'Lesson progress' : 'Ready to start'}
        />
        <Button
          variant={status === 'in_progress' ? 'primary' : 'default'}
          fullWidth
          onClick={() => onOpen(course.id)}
        >
          <span>{status === 'completed' ? 'Review Lesson' : status === 'in_progress' ? 'Continue Lesson' : 'Start Lesson'}</span>
          <ArrowRight className="h-[14px] w-[14px]" />
        </Button>
      </div>
    </GlassCard>
  );
}
