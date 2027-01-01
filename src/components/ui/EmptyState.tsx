import { type ReactNode } from 'react';
import { BookOpen } from 'lucide-react';
import { Button } from './Button';
import { GlassCard } from './GlassCard';

export interface EmptyStateProps {
  title: string;
  description: string;
  ctaLabel?: string;
  onCtaClick?: () => void;
  ctaHref?: string;
  icon?: ReactNode;
}

export function EmptyState({
  title,
  description,
  ctaLabel = 'Browse Course Catalog',
  onCtaClick,
  ctaHref,
  icon,
}: EmptyStateProps) {
  return (
    <GlassCard className="flex flex-col items-center justify-center gap-[12px] py-[28px] text-center">
      <div className="flex h-[36px] w-[36px] items-center justify-center rounded-[8px] border border-white/10 bg-[#363636]/50 text-[#CB58DB]">
        {icon ?? <BookOpen className="h-[18px] w-[18px]" strokeWidth={1.75} />}
      </div>
      <div className="flex max-w-[360px] flex-col gap-[4px]">
        <h3 className="text-[16px] font-semibold leading-[1.4] text-[#F4F4F6]">{title}</h3>
        <p className="text-[13px] leading-[1.45] text-[#A1A1AA]">{description}</p>
      </div>
      {ctaHref ? (
        <a
          href={ctaHref}
          className="btn-glass-primary inline-flex min-h-[40px] items-center justify-center rounded-[6px] px-[14px] py-[8px] text-[13px] font-medium md:min-h-[34px]"
        >
          {ctaLabel}
        </a>
      ) : (
        <Button variant="primary" onClick={onCtaClick} className="w-full sm:w-auto">
          {ctaLabel}
        </Button>
      )}
    </GlassCard>
  );
}
