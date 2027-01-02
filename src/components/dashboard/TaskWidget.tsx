import { Bell, CheckCircle2, Circle } from 'lucide-react';
import { useLanguage } from '../../lib/i18nContext';
import {
  formatCopy,
  localizeTaskDescription,
  localizeTaskTitle,
} from '../../lib/i18nHelpers';
import type { DailyTask } from '../../types/curriculum';
import { Badge } from '../ui/Badge';
import { EmptyState } from '../ui/EmptyState';
import { GlassCard } from '../ui/GlassCard';
import { Input } from '../ui/Input';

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
  const { copy } = useLanguage();
  const completedCount = tasks.filter((task) => task.is_completed).length;

  return (
    <GlassCard className="flex h-full flex-col justify-between gap-4">
      <div className="flex flex-col gap-3">
        <div className="flex items-center justify-between gap-2">
          <h2 className="text-base font-semibold leading-[1.4] text-text-primary">
            {copy.tasks.title}
          </h2>
          <Badge tone="neutral" mono>
            {tasks.length > 0
              ? formatCopy(copy.tasks.done, { done: completedCount, total: tasks.length })
              : copy.tasks.noTasks}
          </Badge>
        </div>

        {tasks.length === 0 ? (
          <EmptyState
            plain
            title={copy.tasks.emptyTitle}
            description={copy.tasks.emptyDescription}
            ctaLabel={copy.tasks.browse}
            onCtaClick={onBrowseCourses}
          />
        ) : (
          <div className="flex flex-col divide-y divide-border-subtle">
            {tasks.map((task) => (
              <button
                key={task.id}
                type="button"
                aria-pressed={task.is_completed}
                onClick={() => onToggleTask(task.id)}
                className="flex min-h-[44px] w-full items-start gap-2.5 rounded-[6px] py-2.5 text-left transition-colors hover:bg-surface-third/5"
              >
                {task.is_completed ? (
                  <CheckCircle2 className="mt-0.5 h-4 w-4 shrink-0 text-status-correct" aria-hidden="true" />
                ) : (
                  <Circle className="mt-0.5 h-4 w-4 shrink-0 text-text-secondary" aria-hidden="true" />
                )}
                <div className="flex flex-col gap-0.5">
                  <span
                    className={`text-[13px] font-medium leading-[1.35] ${
                      task.is_completed ? 'text-text-secondary line-through' : 'text-text-primary'
                    }`}
                  >
                    {localizeTaskTitle(copy, task.title)}
                  </span>
                  <span className="text-xs leading-[1.35] text-text-secondary">
                    {localizeTaskDescription(copy, task.description)}
                  </span>
                </div>
              </button>
            ))}
          </div>
        )}
      </div>

      <div className="flex flex-wrap items-end justify-between gap-3 border-t border-border-subtle pt-3">
        <button
          type="button"
          aria-pressed={reminderEnabled}
          onClick={onToggleReminder}
          className={[
            'inline-flex min-h-[44px] items-center gap-2 rounded-[6px] border px-3 py-1.5 text-xs font-medium transition-colors md:h-[38px] md:min-h-[38px]',
            reminderEnabled
              ? 'border-border-strong bg-glass-accent text-text-primary'
              : 'border-border-control bg-glass-surface text-text-primary hover:border-text-primary hover:bg-glass-surface-hover',
          ].join(' ')}
        >
          <Bell
            className={`h-3.5 w-3.5 shrink-0 ${reminderEnabled ? 'text-accent-text' : 'text-text-secondary'}`}
            strokeWidth={1.75}
            aria-hidden="true"
          />
          <span>{reminderEnabled ? copy.tasks.reminderOn : copy.tasks.reminderOff}</span>
        </button>

        <Input
          label={copy.tasks.reminderTime}
          type="time"
          value={reminderTime}
          disabled={!reminderEnabled}
          onChange={(event) => onChangeReminderTime(event.target.value)}
          className="w-[132px] font-mono"
        />
      </div>
    </GlassCard>
  );
}
