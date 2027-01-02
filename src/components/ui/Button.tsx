import { type AnchorHTMLAttributes, type ButtonHTMLAttributes, forwardRef } from 'react';

export type ButtonVariant = 'default' | 'primary' | 'active' | 'inverse';

export interface ButtonProps extends ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: ButtonVariant;
  fullWidth?: boolean;
}

const variantClassMap: Record<ButtonVariant, string> = {
  default: 'btn-glass-default',
  primary: 'btn-glass-primary',
  active: 'btn-glass-active',
  inverse: 'btn-glass-inverse',
};

function buttonClasses(variant: ButtonVariant, fullWidth: boolean, className: string) {
  return [
    'inline-flex items-center justify-center gap-2',
    'rounded-[6px] px-3.5 py-2',
    'min-h-[44px] lg:min-h-[34px]',
    'text-[13px] font-medium leading-[1.45]',
    'select-none',
    'disabled:opacity-45 disabled:cursor-not-allowed disabled:shadow-none',
    variantClassMap[variant],
    fullWidth ? 'w-full' : '',
    className,
  ]
    .filter(Boolean)
    .join(' ');
}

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
    return (
      <button
        ref={ref}
        type={type}
        disabled={disabled}
        className={buttonClasses(variant, fullWidth, className)}
        {...props}
      >
        {children}
      </button>
    );
  }
);

Button.displayName = 'Button';

export interface ButtonLinkProps extends AnchorHTMLAttributes<HTMLAnchorElement> {
  variant?: ButtonVariant;
  fullWidth?: boolean;
}

export const ButtonLink = forwardRef<HTMLAnchorElement, ButtonLinkProps>(
  ({ variant = 'default', fullWidth = false, className = '', children, ...props }, ref) => {
    return (
      <a ref={ref} className={buttonClasses(variant, fullWidth, className)} {...props}>
        {children}
      </a>
    );
  }
);

ButtonLink.displayName = 'ButtonLink';
