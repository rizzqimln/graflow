import { type FormEvent, useState } from 'react';
import { ArrowLeft } from 'lucide-react';
import { Button } from '../components/ui/Button';
import { GlassCard } from '../components/ui/GlassCard';
import { Input } from '../components/ui/Input';
import { Skeleton } from '../components/ui/Skeleton';
import { isSupabaseConfigured, supabase } from '../lib/supabase';

export type AuthMode = 'login' | 'signup';

export interface AuthPageProps {
  initialMode?: AuthMode;
  onSuccess: () => void;
  onBack: () => void;
}

interface FieldErrors {
  fullName?: string;
  email?: string;
  password?: string;
}

const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

export function AuthPage({ initialMode = 'signup', onSuccess, onBack }: AuthPageProps) {
  const [mode, setMode] = useState<AuthMode>(initialMode);
  const [fullName, setFullName] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [errors, setErrors] = useState<FieldErrors>({});
  const [formError, setFormError] = useState<string | null>(null);
  const [infoMessage, setInfoMessage] = useState<string | null>(null);
  const [isSubmitting, setIsSubmitting] = useState(false);

  const switchMode = (nextMode: AuthMode) => {
    setMode(nextMode);
    setErrors({});
    setFormError(null);
    setInfoMessage(null);
  };

  const validate = (): boolean => {
    const nextErrors: FieldErrors = {};

    if (mode === 'signup' && fullName.trim().length < 2) {
      nextErrors.fullName = 'Please enter your full name (at least 2 characters).';
    }
    if (!EMAIL_PATTERN.test(email.trim())) {
      nextErrors.email = 'Please enter a valid email address.';
    }
    if (password.length < 8) {
      nextErrors.password = 'Password must be at least 8 characters.';
    }

    setErrors(nextErrors);
    return Object.keys(nextErrors).length === 0;
  };

  const handleSubmit = async (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setFormError(null);
    setInfoMessage(null);

    if (!validate()) {
      return;
    }

    if (!supabase || !isSupabaseConfigured) {
      setFormError(
        'Supabase is not configured. Copy .env.example to .env and add your VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY.'
      );
      return;
    }

    setIsSubmitting(true);
    try {
      const normalizedEmail = email.trim();

      if (mode === 'signup') {
        const { data, error } = await supabase.auth.signUp({
          email: normalizedEmail,
          password,
          options: {
            data: {
              full_name: fullName.trim(),
            },
          },
        });

        if (error) {
          setFormError(error.message);
          return;
        }

        if (!data.session) {
          setInfoMessage(
            'Account created! Please check your email to confirm your address before logging in.'
          );
          setMode('login');
          setPassword('');
          return;
        }

        onSuccess();
      } else {
        const { error } = await supabase.auth.signInWithPassword({
          email: normalizedEmail,
          password,
        });

        if (error) {
          setFormError(error.message);
          return;
        }

        onSuccess();
      }
    } catch (err) {
      setFormError(err instanceof Error ? err.message : 'Unable to authenticate right now.');
    } finally {
      setIsSubmitting(false);
    }
  };

  return (
    <div className="mx-auto flex w-full max-w-[420px] flex-col gap-[16px] py-[12px]">
      <button
        type="button"
        onClick={onBack}
        className="inline-flex min-h-[40px] w-fit items-center gap-[6px] rounded-[6px] px-[4px] text-[13px] font-medium text-[#A1A1AA] transition-colors hover:text-[#F4F4F6] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#CB58DB]/40 md:min-h-[34px]"
      >
        <ArrowLeft className="h-[14px] w-[14px]" />
        <span>Back to home</span>
      </button>

      <GlassCard className="flex flex-col gap-[18px]">
        <div className="flex flex-col gap-[4px]">
          <h1 className="text-[20px] font-semibold leading-[1.3] text-[#F4F4F6]">
            {mode === 'signup' ? 'Create your free account' : 'Welcome back'}
          </h1>
          <p className="text-[13px] leading-[1.45] text-[#A1A1AA]">
            {mode === 'signup'
              ? 'Save your grammar progress and track your estimated CEFR rank.'
              : 'Log in to continue your daily grammar lessons.'}
          </p>
        </div>

        <div className="grid grid-cols-2 gap-[8px] rounded-[6px] border border-white/10 bg-[#0F1115]/60 p-[4px]">
          <button
            type="button"
            onClick={() => switchMode('signup')}
            className={[
              'min-h-[40px] rounded-[6px] text-[13px] font-medium transition-colors md:min-h-[34px]',
              mode === 'signup'
                ? 'border border-[#CB58DB]/50 bg-[#CB58DB]/22 text-[#F4F4F6]'
                : 'text-[#A1A1AA] hover:text-[#F4F4F6]',
            ].join(' ')}
          >
            Sign Up
          </button>
          <button
            type="button"
            onClick={() => switchMode('login')}
            className={[
              'min-h-[40px] rounded-[6px] text-[13px] font-medium transition-colors md:min-h-[34px]',
              mode === 'login'
                ? 'border border-[#CB58DB]/50 bg-[#CB58DB]/22 text-[#F4F4F6]'
                : 'text-[#A1A1AA] hover:text-[#F4F4F6]',
            ].join(' ')}
          >
            Login
          </button>
        </div>

        {formError ? (
          <div
            role="alert"
            className="rounded-[6px] border border-[#EF4444]/40 bg-[#EF4444]/10 px-[12px] py-[10px] text-[12px] leading-[1.4] text-[#FCA5A5]"
          >
            {formError}
          </div>
        ) : null}

        {infoMessage ? (
          <div
            role="status"
            className="rounded-[6px] border border-[#22C55E]/40 bg-[#22C55E]/10 px-[12px] py-[10px] text-[12px] leading-[1.4] text-[#86EFAC]"
          >
            {infoMessage}
          </div>
        ) : null}

        {isSubmitting ? (
          <div role="status" aria-label="Signing in" className="flex flex-col gap-[12px] py-[8px]">
            <Skeleton className="h-[38px] w-full" />
            <Skeleton className="h-[38px] w-full" />
            <Skeleton className="h-[38px] w-full" />
            <span className="sr-only">Authenticating...</span>
          </div>
        ) : (
          <form onSubmit={handleSubmit} noValidate className="flex flex-col gap-[14px]">
            {mode === 'signup' ? (
              <Input
                label="Full name"
                placeholder="Rahma Sari"
                autoComplete="name"
                value={fullName}
                onChange={(e) => setFullName(e.target.value)}
                error={errors.fullName}
              />
            ) : null}

            <Input
              label="Email address"
              type="email"
              placeholder="fajar@university.ac.id"
              autoComplete="email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              error={errors.email}
            />

            <Input
              label="Password"
              type="password"
              placeholder="At least 8 characters"
              autoComplete={mode === 'signup' ? 'new-password' : 'current-password'}
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              error={errors.password}
            />

            <Button type="submit" variant="primary" fullWidth>
              {mode === 'signup' ? 'Start Learning for Free' : 'Login to Dashboard'}
            </Button>
          </form>
        )}

        <p className="text-center text-[11px] leading-[1.35] text-[#71717A]">
          Secured with Supabase Auth. Your progress is saved to your private account.
        </p>
      </GlassCard>
    </div>
  );
}
