import { type HTMLAttributes } from 'react';

export interface SkeletonProps extends HTMLAttributes<HTMLDivElement> {
  radius?: 'control' | 'card';
}

export function Skeleton({ radius = 'control', className = '', ...props }: SkeletonProps) {
  const radiusClass = radius === 'card' ? 'rounded-[8px]' : 'rounded-[6px]';

  return (
    <div
      aria-hidden="true"
      className={`skeleton-shimmer ${radiusClass} ${className}`.trim()}
      {...props}
    />
  );
}

export function SkeletonCard() {
  return (
    <div
      role="status"
      aria-label="Loading content"
      className="glass-card flex flex-col gap-[12px] p-[18px]"
    >
      <div className="flex items-center justify-between gap-2">
        <Skeleton className="h-[14px] w-1/3" />
        <Skeleton className="h-[20px] w-[52px]" />
      </div>
      <Skeleton className="h-[12px] w-full" />
      <Skeleton className="h-[12px] w-4/5" />
      <Skeleton className="mt-1 h-[6px] w-full" />
      <span className="sr-only">Loading...</span>
    </div>
  );
}
