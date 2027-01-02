import { type ButtonHTMLAttributes, forwardRef } from 'react';

export interface IconButtonProps extends ButtonHTMLAttributes<HTMLButtonElement> {
  label: string;
}

export const IconButton = forwardRef<HTMLButtonElement, IconButtonProps>(
  ({ label, className = '', type = 'button', children, ...props }, ref) => {
    const classes = [
      'btn-glass-default inline-flex h-[44px] w-[44px] shrink-0 items-center justify-center rounded-[6px] md:h-[34px] md:w-[34px]',
      className,
    ]
      .filter(Boolean)
      .join(' ');

    return (
      <button ref={ref} type={type} aria-label={label} className={classes} {...props}>
        {children}
      </button>
    );
  }
);

IconButton.displayName = 'IconButton';
