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
      'input-glass w-full px-3 text-[13px] leading-[1.45]',
      error ? 'input-glass-error' : '',
      props.disabled ? 'opacity-45 cursor-not-allowed' : '',
      className,
    ]
      .filter(Boolean)
      .join(' ');

    return (
      <div className="flex flex-col gap-[8px]">
        {label ? (
          <label
            htmlFor={inputId}
            className="text-[12px] font-medium leading-[1.35] text-[#F4F4F6]"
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
          <p id={`${inputId}-desc`} className="text-[12px] leading-[1.35] text-[#EF4444]">
            {error}
          </p>
        ) : helperText ? (
          <p id={`${inputId}-desc`} className="text-[12px] leading-[1.35] text-[#71717A]">
            {helperText}
          </p>
        ) : null}
      </div>
    );
  }
);

Input.displayName = 'Input';
