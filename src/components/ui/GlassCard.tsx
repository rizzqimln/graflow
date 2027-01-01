import { type HTMLAttributes, forwardRef } from 'react';

export interface GlassCardProps extends HTMLAttributes<HTMLDivElement> {
  interactive?: boolean;
  noPadding?: boolean;
}

export const GlassCard = forwardRef<HTMLDivElement, GlassCardProps>(
  ({ interactive = false, noPadding = false, className = '', children, ...props }, ref) => {
    const classes = [
      'min-w-0',
      interactive ? 'glass-card-interactive' : 'glass-card',
      noPadding ? '' : 'p-[18px]',
      className,
    ]
      .filter(Boolean)
      .join(' ');

    return (
      <div ref={ref} className={classes} {...props}>
        {children}
      </div>
    );
  }
);

GlassCard.displayName = 'GlassCard';
