import type { ReactNode } from 'react';

export interface SectionHeadingProps {
  title: string;
  description?: string;
  eyebrow?: string;
  action?: ReactNode;
  as?: 'h2' | 'h3';
  className?: string;
}

export function SectionHeading({
  title,
  description,
  eyebrow,
  action,
  as: Heading = 'h2',
  className = '',
}: SectionHeadingProps) {
  return (
    <div className={`flex flex-col gap-3 lg:flex-row lg:items-end lg:justify-between ${className}`.trim()}>
      <div className="flex min-w-0 flex-col gap-1">
        {eyebrow ? (
          <span className="font-mono text-xs font-semibold text-accent-text">{eyebrow}</span>
        ) : null}
        <Heading className="text-[22px] font-semibold leading-[1.3] tracking-tight text-text-primary">
          {title}
        </Heading>
        {description ? (
          <p className="max-w-[560px] text-sm leading-[1.55] text-text-secondary">{description}</p>
        ) : null}
      </div>
      {action ? <div className="max-w-full shrink-0">{action}</div> : null}
    </div>
  );
}
