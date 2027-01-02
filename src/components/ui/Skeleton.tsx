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
      className="glass-card flex flex-col gap-3 p-4"
    >
      <div className="flex items-center justify-between gap-2">
        <Skeleton className="h-3.5 w-1/3" />
        <Skeleton className="h-5 w-[52px]" />
      </div>
      <Skeleton className="h-3 w-full" />
      <Skeleton className="h-3 w-4/5" />
      <Skeleton className="mt-1 h-1.5 w-full" />
      <span className="sr-only">Loading...</span>
    </div>
  );
}
