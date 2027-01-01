import { type ButtonHTMLAttributes, forwardRef } from 'react';

export type ButtonVariant = 'default' | 'primary' | 'active';

export interface ButtonProps extends ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: ButtonVariant;
  fullWidth?: boolean;
}

const variantClassMap: Record<ButtonVariant, string> = {
  default: 'btn-glass-default',
  primary: 'btn-glass-primary',
  active: 'btn-glass-active',
};

export const Button = forwardRef<HTMLButtonElement, ButtonProps>(
  (
    {
      variant = 'default',
      fullWidth = false,
      className = '',
      type = 'button',
      disabled,
      children,
      ...props
    },
    ref
  ) => {
    const classes = [
      'inline-flex items-center justify-center gap-2',
      'rounded-[6px] px-[14px] py-[8px]',
      'min-h-[40px] md:min-h-[34px]',
      'text-[13px] font-medium leading-[1.45]',
      'cursor-pointer select-none',
      'focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#CB58DB]/40',
      'disabled:opacity-45 disabled:cursor-not-allowed disabled:shadow-none',
      variantClassMap[variant],
      fullWidth ? 'w-full' : '',
      className,
    ]
      .filter(Boolean)
      .join(' ');

    return (
      <button ref={ref} type={type} disabled={disabled} className={classes} {...props}>
        {children}
      </button>
    );
  }
);

Button.displayName = 'Button';
