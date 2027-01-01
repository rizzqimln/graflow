import { Bell, CheckCircle2, Circle } from 'lucide-react';
import type { DailyTask } from '../../types/curriculum';
import { EmptyState } from '../ui/EmptyState';
import { GlassCard } from '../ui/GlassCard';

export interface TaskWidgetProps {
  tasks: DailyTask[];
  reminderEnabled: boolean;
  reminderTime: string;
  onToggleTask: (taskId: string) => void;
  onToggleReminder: () => void;
  onChangeReminderTime: (time: string) => void;
  onBrowseCourses: () => void;
}

export function TaskWidget({
  tasks,
  reminderEnabled,
  reminderTime,
  onToggleTask,
  onToggleReminder,
  onChangeReminderTime,
  onBrowseCourses,
}: TaskWidgetProps) {
  const completedCount = tasks.filter((task) => task.is_completed).length;

  return (
    <GlassCard className="flex h-full flex-col justify-between gap-[16px]">
      <div className="flex flex-col gap-[12px]">
        <div className="flex items-center justify-between gap-[8px]">
          <h2 className="text-[16px] font-semibold leading-[1.4] text-[#F4F4F6]">Daily Tasks</h2>
          <span className="rounded-[6px] border border-white/10 bg-[#363636]/50 px-[8px] py-[2px] font-mono text-[12px] font-semibold text-[#F4F4F6]">
            {completedCount}/{tasks.length} done
          </span>
        </div>

        {tasks.length === 0 ? (
          <EmptyState
            title="No daily tasks scheduled"
            description="Jump into a grammar module to keep your daily practice habit active."
            ctaLabel="Browse Courses"
            onCtaClick={onBrowseCourses}
          />
        ) : (
          <div className="flex flex-col gap-[8px]">
            {tasks.map((task) => (
              <button
                key={task.id}
                type="button"
                onClick={() => onToggleTask(task.id)}
                className={[
                  'flex w-full items-start gap-[10px] rounded-[6px] border px-[12px] py-[10px] text-left transition-colors',
                  'focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#CB58DB]/40',
                  task.is_completed
                    ? 'border-[#22C55E]/35 bg-[#22C55E]/10'
                    : 'border-white/10 bg-[#363636]/30 hover:border-white/20 hover:bg-[#363636]/50',
                ].join(' ')}
              >
                {task.is_completed ? (
                  <CheckCircle2 className="mt-[2px] h-[16px] w-[16px] shrink-0 text-[#22C55E]" />
                ) : (
                  <Circle className="mt-[2px] h-[16px] w-[16px] shrink-0 text-[#71717A]" />
                )}
                <div className="flex flex-col gap-[2px]">
                  <span
                    className={`text-[13px] font-medium leading-[1.35] ${
                      task.is_completed ? 'text-[#A1A1AA] line-through' : 'text-[#F4F4F6]'
                    }`}
                  >
                    {task.title}
                  </span>
                  <span className="text-[12px] leading-[1.35] text-[#71717A]">
                    {task.description}
                  </span>
                </div>
              </button>
            ))}
          </div>
        )}
      </div>

      <div className="flex flex-wrap items-center justify-between gap-[8px] border-t border-white/10 pt-[12px]">
        <button
          type="button"
          onClick={onToggleReminder}
          className="inline-flex min-h-[40px] items-center gap-[6px] rounded-[6px] px-[4px] text-[12px] font-medium text-[#A1A1AA] transition-colors hover:text-[#F4F4F6] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#CB58DB]/40 md:min-h-[34px]"
        >
          <Bell className={`h-[14px] w-[14px] ${reminderEnabled ? 'text-[#CB58DB]' : 'text-[#71717A]'}`} />
          <span>{reminderEnabled ? 'Daily reminder on' : 'Daily reminder off'}</span>
        </button>

        <input
          type="time"
          aria-label="Preferred daily reminder time"
          value={reminderTime}
          disabled={!reminderEnabled}
          onChange={(e) => onChangeReminderTime(e.target.value)}
          className="input-glass h-[40px] w-[116px] px-[8px] font-mono text-[12px] disabled:opacity-45 md:h-[34px]"
        />
      </div>
    </GlassCard>
  );
}
