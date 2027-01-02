import { useLanguage } from '../../lib/i18nContext';

export interface ProgressBarProps {
  value: number;
  label?: string;
}

export function ProgressBar({ value, label }: ProgressBarProps) {
  const { copy } = useLanguage();
  const clamped = Math.max(0, Math.min(100, Math.round(value)));

  return (
    <div className="flex flex-col gap-1">
      {label ? (
        <div className="flex items-center justify-between text-xs">
          <span className="text-text-secondary">{label}</span>
          <span className="font-mono font-semibold text-text-primary">{clamped}%</span>
        </div>
      ) : null}
      <div
        role="progressbar"
        aria-valuenow={clamped}
        aria-valuemin={0}
        aria-valuemax={100}
        aria-label={label ?? copy.common.progressLabel}
        className="h-1.5 w-full overflow-hidden rounded-[6px] bg-text-primary/10"
      >
        <div
          className="h-full rounded-[6px] bg-accent-action"
          style={{ width: `${clamped}%` }}
        />
      </div>
    </div>
  );
}
