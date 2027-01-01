import type { CefrLevel } from '../../types/curriculum';

export interface RankBadgeProps {
  cefr: CefrLevel;
  toeflRange: string;
  compact?: boolean;
}

export function RankBadge({ cefr, toeflRange, compact = false }: RankBadgeProps) {
  if (compact) {
    return (
      <span className="inline-flex max-w-full flex-wrap items-center gap-[6px] rounded-[6px] border border-[#CB58DB]/35 bg-[#CB58DB]/15 px-[8px] py-[4px] font-mono text-[12px] font-semibold text-[#F4F4F6]">
        <span className="text-[#CB58DB]">{cefr}</span>
        <span className="text-[#71717A]">·</span>
        <span className="text-[#A1A1AA]">{toeflRange}</span>
      </span>
    );
  }

  return (
    <div className="inline-flex max-w-full flex-wrap items-baseline gap-[8px] rounded-[6px] border border-[#CB58DB]/40 bg-[#CB58DB]/18 px-[12px] py-[6px]">
      <span className="font-mono text-[24px] font-semibold leading-[1.1] text-[#CB58DB]">
        {cefr}
      </span>
      <span className="font-mono text-[13px] font-medium leading-[1.1] text-[#F4F4F6]">
        TOEFL {toeflRange}
      </span>
    </div>
  );
}

export interface ProgressBarProps {
  value: number;
  label?: string;
}

export function ProgressBar({ value, label }: ProgressBarProps) {
  const clamped = Math.max(0, Math.min(100, Math.round(value)));

  return (
    <div className="flex flex-col gap-[4px]">
      {label ? (
        <div className="flex items-center justify-between text-[12px]">
          <span className="text-[#A1A1AA]">{label}</span>
          <span className="font-mono font-semibold text-[#F4F4F6]">{clamped}%</span>
        </div>
      ) : null}
      <div
        role="progressbar"
        aria-valuenow={clamped}
        aria-valuemin={0}
        aria-valuemax={100}
        aria-label={label ?? 'Progress'}
        className="h-[6px] w-full overflow-hidden rounded-[6px] bg-white/10"
      >
        <div
          className="h-full rounded-[6px] bg-[#CB58DB] transition-all duration-300"
          style={{ width: `${clamped}%` }}
        />
      </div>
    </div>
  );
}
