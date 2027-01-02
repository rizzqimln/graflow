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
  headingLevel?: 'h2' | 'h3';
  plain?: boolean;
}

export function EmptyState({
  title,
  description,
  ctaLabel = 'Browse Course Catalog',
  onCtaClick,
  ctaHref,
  icon,
  headingLevel: Heading = 'h3',
  plain = false,
}: EmptyStateProps) {
  const content = (
    <>
      <div className="flex h-9 w-9 items-center justify-center rounded-[8px] border border-border-subtle bg-accent-action/20 text-accent-text">
        {icon ?? <BookOpen className="h-[18px] w-[18px]" strokeWidth={1.75} aria-hidden="true" />}
      </div>
      <div className="flex max-w-[360px] flex-col gap-1">
        <Heading className="text-base font-semibold leading-[1.4] text-text-primary">{title}</Heading>
        <p className="text-[13px] leading-[1.45] text-text-secondary">{description}</p>
      </div>
      {ctaHref ? (
        <a
          href={ctaHref}
          className="btn-glass-primary inline-flex min-h-[44px] items-center justify-center rounded-[6px] px-3.5 py-2 text-[13px] font-medium md:min-h-[34px]"
        >
          {ctaLabel}
        </a>
      ) : (
        <Button variant="primary" onClick={onCtaClick} className="w-full sm:w-auto">
          {ctaLabel}
        </Button>
      )}
    </>
  );

  if (plain) {
    return (
      <div className="flex flex-col items-center justify-center gap-3 py-4 text-center">
        {content}
      </div>
    );
  }

  return (
    <GlassCard className="flex flex-col items-center justify-center gap-3 py-7 text-center">
      {content}
    </GlassCard>
  );
}
