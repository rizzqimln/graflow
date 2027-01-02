import type { ReactNode } from 'react';

export type BadgeTone = 'neutral' | 'accent' | 'success' | 'warning' | 'danger';

export interface BadgeProps {
  tone?: BadgeTone;
  mono?: boolean;
  className?: string;
  children: ReactNode;
}

const TONE_CLASSES: Record<BadgeTone, string> = {
  neutral: 'border-border-subtle bg-surface-third/5 text-text-secondary',
  accent: 'border-accent-text/30 bg-accent-action/20 text-accent-text',
  success: 'border-status-correct/40 bg-status-correct/10 text-status-correct',
  warning: 'border-status-warning/40 bg-status-warning/10 text-status-warning',
  danger: 'border-status-incorrect/40 bg-status-incorrect/10 text-status-incorrect-text',
};

export function Badge({ tone = 'neutral', mono = false, className = '', children }: BadgeProps) {
  const classes = [
    'inline-flex w-fit items-center gap-1 rounded-[6px] border px-1.5 py-0.5 text-xs font-medium leading-[1.35]',
    mono ? 'font-mono font-semibold' : '',
    TONE_CLASSES[tone],
    className,
  ]
    .filter(Boolean)
    .join(' ');

  return <span className={classes}>{children}</span>;
}
