export interface SegmentedOption<T extends string> {
  value: T;
  label: string;
}

export interface SegmentedControlProps<T extends string> {
  options: SegmentedOption<T>[];
  value: T;
  onChange: (value: T) => void;
  ariaLabel: string;
  size?: 'compact' | 'default';
  fullWidth?: boolean;
  className?: string;
}

export function SegmentedControl<T extends string>({
  options,
  value,
  onChange,
  ariaLabel,
  size = 'default',
  fullWidth = false,
  className = '',
}: SegmentedControlProps<T>) {
  return (
    <div
      role="group"
      aria-label={ariaLabel}
      className={`flex flex-wrap items-center gap-1.5 ${fullWidth ? 'w-full' : ''} ${className}`.trim()}
    >
      {options.map((option) => {
        const selected = option.value === value;
        return (
          <button
            key={option.value}
            type="button"
            aria-pressed={selected}
            onClick={() => onChange(option.value)}
            className={[
              'min-h-[44px] rounded-[6px] px-3 py-1.5 text-[13px] font-medium transition-colors md:min-h-[34px]',
              fullWidth ? 'flex-1' : '',
              size === 'compact' ? 'md:min-h-[30px] md:px-2.5 md:text-xs' : '',
              selected
                ? 'btn-glass-active'
                : 'border border-border-control bg-glass-surface text-text-secondary hover:border-text-primary hover:bg-glass-surface-hover hover:text-text-primary',
            ]
              .filter(Boolean)
              .join(' ')}
          >
            {option.label}
          </button>
        );
      })}
    </div>
  );
}
