import { Languages } from 'lucide-react';
import type { Language } from '../../lib/i18n';
import { useLanguage } from '../../lib/i18nContext';

export interface LanguageSwitcherProps {
  className?: string;
}

const OPTIONS: { value: Language; label: string }[] = [
  { value: 'en', label: 'EN' },
  { value: 'id', label: 'ID' },
];

export function LanguageSwitcher({ className = '' }: LanguageSwitcherProps) {
  const { language, setLanguage, copy } = useLanguage();

  return (
    <div
      role="group"
      aria-label={copy.common.language}
      className={`flex items-center gap-1 ${className}`.trim()}
    >
      <Languages className="h-3.5 w-3.5 text-text-secondary" aria-hidden="true" />
      {OPTIONS.map((option) => {
        const selected = language === option.value;
        return (
          <button
            key={option.value}
            type="button"
            aria-pressed={selected}
            onClick={() => setLanguage(option.value)}
            className={[
              'min-h-[44px] min-w-[38px] rounded-[6px] px-2 text-xs font-semibold transition-colors lg:min-h-[34px] lg:min-w-[34px]',
              selected
                ? 'btn-glass-active'
                : 'border border-border-control bg-glass-surface text-text-secondary hover:border-text-primary hover:bg-glass-surface-hover hover:text-text-primary',
            ].join(' ')}
          >
            {option.label}
          </button>
        );
      })}
    </div>
  );
}
