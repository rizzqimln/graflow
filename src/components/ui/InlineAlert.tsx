import type { ReactNode } from 'react';

export type AlertTone = 'error' | 'warning' | 'success' | 'info';

export interface InlineAlertProps {
  tone?: AlertTone;
  role?: 'alert' | 'status';
  className?: string;
  children: ReactNode;
}

const TONE_CLASSES: Record<AlertTone, string> = {
  error: 'border-status-incorrect/40 bg-status-incorrect/10 text-status-incorrect-text',
  warning: 'border-status-warning/45 bg-status-warning/10 text-status-warning',
  success: 'border-status-correct/40 bg-status-correct/10 text-status-correct',
  info: 'border-border-subtle bg-glass-surface text-text-primary',
};

export function InlineAlert({ tone = 'error', role = 'alert', className = '', children }: InlineAlertProps) {
  return (
    <div
      role={role}
      className={`rounded-[6px] border px-3 py-2.5 text-[13px] leading-[1.45] ${TONE_CLASSES[tone]} ${className}`.trim()}
    >
      {children}
    </div>
  );
}
