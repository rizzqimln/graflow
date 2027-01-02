import { type InputHTMLAttributes, forwardRef, useId } from 'react';

export interface InputProps extends InputHTMLAttributes<HTMLInputElement> {
  label?: string;
  helperText?: string;
  error?: string;
}

export const Input = forwardRef<HTMLInputElement, InputProps>(
  ({ label, helperText, error, id, className = '', ...props }, ref) => {
    const generatedId = useId();
    const inputId = id ?? generatedId;

    const inputClasses = [
      'input-glass h-[44px] w-full px-3 text-[16px] leading-[1.45] md:h-[38px] md:text-[13px]',
      error ? 'input-glass-error' : '',
      props.disabled ? 'opacity-45' : '',
      className,
    ]
      .filter(Boolean)
      .join(' ');

    return (
      <div className="flex flex-col gap-2">
        {label ? (
          <label
            htmlFor={inputId}
            className="text-xs font-medium leading-[1.35] text-text-primary"
          >
            {label}
          </label>
        ) : null}
        <input
          ref={ref}
          id={inputId}
          aria-invalid={Boolean(error)}
          aria-describedby={error || helperText ? `${inputId}-desc` : undefined}
          className={inputClasses}
          {...props}
        />
        {error ? (
          <p id={`${inputId}-desc`} className="text-xs leading-[1.35] text-status-incorrect-text">
            {error}
          </p>
        ) : helperText ? (
          <p id={`${inputId}-desc`} className="text-xs leading-[1.35] text-text-secondary">
            {helperText}
          </p>
        ) : null}
      </div>
    );
  }
);

Input.displayName = 'Input';
