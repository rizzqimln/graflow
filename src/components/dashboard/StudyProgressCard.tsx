import { useState } from 'react';
import { Award, CalendarCheck2, CheckCircle2, Compass, Layers, Target } from 'lucide-react';
import type { GamificationSummary, MilestoneId } from '../../lib/gamification';
import { useLanguage } from '../../lib/i18nContext';
import { formatCopy } from '../../lib/i18nHelpers';
import { Badge } from '../ui/Badge';
import { Button } from '../ui/Button';
import { GlassCard } from '../ui/GlassCard';
import { ProgressBar } from '../ui/ProgressBar';
import { Skeleton } from '../ui/Skeleton';

const MILESTONE_ICONS: Record<MilestoneId, typeof Award> = {
  'first-step': Compass,
  'sharp-recall': Target,
  'perfect-score': Award,
  'daily-habit': CalendarCheck2,
  'streak-3': CheckCircle2,
  'balanced-learner': Layers,
};

export interface StudyProgressCardProps {
  summary: GamificationSummary;
  isLoading?: boolean;
}

export function StudyProgressCard({ summary, isLoading = false }: StudyProgressCardProps) {
  const { copy } = useLanguage();
  const [showAllMilestones, setShowAllMilestones] = useState(false);

  if (isLoading) {
    return (
      <GlassCard
        className="flex flex-col gap-4"
        role="status"
        aria-label={copy.gamification.loadingLabel}
      >
        <Skeleton className="h-5 w-36" />
        <Skeleton className="h-10 w-full" />
        <Skeleton className="h-14 w-full" />
        <div className="grid grid-cols-2 gap-2">
          {[0, 1, 2, 3].map((idx) => (
            <Skeleton key={idx} className="h-16 w-full" />
          ))}
        </div>
        <span className="sr-only">{copy.gamification.loadingLabel}</span>
      </GlassCard>
    );
  }

  const streakLabel =
    summary.currentStreak === 1
      ? formatCopy(copy.gamification.streakDaysOne, { count: summary.currentStreak })
      : formatCopy(copy.gamification.streakDays, { count: summary.currentStreak });

  const hasHiddenMilestones = summary.earnedMilestonesCount === 0 && summary.milestones.length > 2;
  const visibleMilestones =
    hasHiddenMilestones && !showAllMilestones
      ? summary.milestones.filter((item) => item.id === 'first-step' || item.id === 'daily-habit')
      : summary.milestones;

  return (
    <GlassCard className="flex flex-col gap-4">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <h2 className="text-base font-semibold leading-[1.4] text-text-primary">
          {copy.gamification.title}
        </h2>
        <Badge tone="accent" mono>
          {formatCopy(copy.gamification.levelLabel, { level: summary.level })}
        </Badge>
      </div>

      <div className="flex flex-col gap-2">
        <div className="flex flex-wrap items-baseline justify-between gap-2">
          <span className="font-mono text-sm font-semibold tabular-nums text-text-primary">
            {formatCopy(copy.gamification.xpSummary, { xp: summary.totalXp })}
          </span>
          <span className="text-xs tabular-nums text-text-secondary">
            {formatCopy(copy.gamification.nextLevel, {
              remaining: summary.xpToNextLevel,
              level: summary.level + 1,
            })}
          </span>
        </div>
        <ProgressBar
          value={summary.levelProgressPct}
          label={copy.gamification.levelProgressAria}
        />
      </div>

      <div className="flex flex-wrap items-center justify-between gap-2 rounded-[6px] bg-bg-main/80 px-3 py-2.5">
        <div className="flex min-w-0 flex-col gap-0.5">
          <span className="text-xs font-medium text-text-secondary">
            {copy.gamification.streakTitle}
          </span>
          <span className="font-mono text-sm font-semibold text-text-primary">{streakLabel}</span>
          <span className="text-xs text-text-secondary">
            {summary.studiedToday ? copy.gamification.studiedToday : copy.gamification.streakHint}
          </span>
        </div>
        <Badge tone={summary.studiedToday ? 'success' : 'neutral'} mono>
          {formatCopy(copy.gamification.bestStreak, { count: summary.bestStreak })}
        </Badge>
      </div>

      <div className="flex flex-col gap-2">
        <div className="flex items-center justify-between gap-2">
          <h3 className="text-xs font-semibold text-text-primary">
            {copy.gamification.milestonesTitle}
          </h3>
          <span className="font-mono text-xs text-text-secondary">
            {formatCopy(copy.gamification.milestonesCount, {
              earned: summary.earnedMilestonesCount,
              total: summary.milestones.length,
            })}
          </span>
        </div>

        <ul className="grid grid-cols-1 gap-2 sm:grid-cols-2">
          {visibleMilestones.map((item) => {
            const Icon = MILESTONE_ICONS[item.id];
            const text = copy.gamification.badges[item.id];
            return (
              <li
                key={item.id}
                className={[
                  'flex min-w-0 items-start gap-2 rounded-[6px] border px-2.5 py-2 transition-colors',
                  item.earned
                    ? 'border-status-correct/40 bg-status-correct/10'
                    : 'border-border-subtle bg-glass-surface',
                ].join(' ')}
              >
                <Icon
                  className={[
                    'mt-0.5 h-4 w-4 shrink-0',
                    item.earned ? 'text-status-correct' : 'text-text-secondary',
                  ].join(' ')}
                  strokeWidth={1.75}
                  aria-hidden="true"
                />
                <div className="flex min-w-0 flex-col gap-0.5">
                  <span className="text-xs font-semibold leading-[1.3] text-text-primary">
                    {text.title}
                  </span>
                  <span className="text-[11px] leading-[1.35] text-text-secondary">
                    {text.description}
                  </span>
                  <span
                    className={[
                      'font-mono text-[11px] font-medium tabular-nums',
                      item.earned ? 'text-status-correct' : 'text-text-secondary',
                    ].join(' ')}
                  >
                    {item.earned
                      ? copy.gamification.earned
                      : formatCopy(copy.gamification.lockedProgress, {
                          progress: item.progress,
                          target: item.target,
                        })}
                  </span>
                </div>
              </li>
            );
          })}
        </ul>
        {hasHiddenMilestones ? (
          <Button
            variant="default"
            onClick={() => setShowAllMilestones((prev) => !prev)}
            className="w-full"
          >
            {showAllMilestones
              ? copy.gamification.showFewerMilestones
              : formatCopy(copy.gamification.showAllMilestones, {
                  count: summary.milestones.length,
                })}
          </Button>
        ) : null}
      </div>

      <p className="text-xs leading-[1.35] text-text-secondary">{copy.gamification.note}</p>
    </GlassCard>
  );
}
