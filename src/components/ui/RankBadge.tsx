import type { CefrLevel } from '../../types/curriculum';

export interface RankBadgeProps {
  cefr: CefrLevel;
  toeflRange: string;
  compact?: boolean;
}

export function RankBadge({ cefr, toeflRange, compact = false }: RankBadgeProps) {
  if (compact) {
    return (
      <span className="inline-flex w-fit max-w-full flex-wrap items-center gap-1.5 rounded-[6px] border border-border-subtle bg-glass-accent px-2 py-1 font-mono text-xs font-semibold text-text-primary">
        <span className="text-accent-text">{cefr}</span>
        <span className="text-text-secondary" aria-hidden="true">·</span>
        <span className="text-text-secondary">{toeflRange}</span>
      </span>
    );
  }

  return (
    <div className="inline-flex w-fit max-w-full flex-wrap items-baseline gap-2 self-start rounded-[6px] border border-border-subtle bg-glass-accent px-3 py-1.5">
      <span className="font-mono text-2xl font-semibold leading-none text-accent-text">
        {cefr}
      </span>
      <span className="font-mono text-[13px] font-medium leading-none text-text-primary">
        TOEFL {toeflRange}
      </span>
    </div>
  );
}
