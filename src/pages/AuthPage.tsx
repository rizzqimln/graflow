import { type FormEvent, type MouseEvent, useEffect, useState } from 'react';
import { ArrowLeft, CheckCircle2, Mail } from 'lucide-react';
import { Button } from '../components/ui/Button';
import { GlassCard } from '../components/ui/GlassCard';
import { InlineAlert } from '../components/ui/InlineAlert';
import { Input } from '../components/ui/Input';
import { SegmentedControl } from '../components/ui/SegmentedControl';
import { Skeleton } from '../components/ui/Skeleton';
import { TOTAL_MODULES } from '../lib/curriculumCatalog';
import { useLanguage } from '../lib/i18nContext';
import { formatCopy } from '../lib/i18nHelpers';
import type { AuthMode } from '../lib/router';
import { isSupabaseConfigured, supabase } from '../lib/supabase';

export type { AuthMode };

export interface AuthPageProps {
  initialMode?: AuthMode;
  hasSession?: boolean;
  onSuccess: () => void;
  onBack: () => void;
}

type AuthView = AuthMode | 'confirm';

interface FieldErrors {
  fullName?: string;
  email?: string;
  password?: string;
  confirmPassword?: string;
}

const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

function authRedirectUrl(mode: 'login' | 'reset'): string {
  return `${window.location.origin}/auth?mode=${mode}`;
}

function isEmailNotConfirmed(error: { message: string; code?: string }): boolean {
  return error.code === 'email_not_confirmed' || /email not confirmed/i.test(error.message);
}

function getAuthErrorMessage(error: { message: string; code?: string; status?: number }, copy: ReturnType<typeof useLanguage>['copy']) {
  const message = error.message.toLowerCase();
  const code = error.code?.toLowerCase();

  if (code === 'invalid_credentials' || /invalid login credentials|invalid credentials/.test(message)) {
    return copy.auth.invalidCredentials;
  }
  if (code === 'user_already_exists' || /already registered|user already exists/.test(message)) {
    return copy.auth.emailAlreadyRegistered;
  }
  if (code === 'email_address_invalid' || /invalid email/.test(message)) {
    return copy.auth.emailError;
  }
  if (code === 'weak_password' || /password.*(weak|requirements)/.test(message)) {
    return copy.auth.passwordRequirements;
  }
  if (error.status === 429 || /rate.?limit|too many requests/.test(message)) {
    return copy.auth.tooManyRequests;
  }
  return copy.auth.authError;
}

export function AuthPage({
  initialMode = 'signup',
  hasSession = false,
  onSuccess,
  onBack,
}: AuthPageProps) {
  const { copy } = useLanguage();
  const [mode, setMode] = useState<AuthView>(initialMode);
  const [fullName, setFullName] = useState('');
  const [email, setEmail] = useState('');
  const [pendingEmail, setPendingEmail] = useState('');
  const [password, setPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');
  const [errors, setErrors] = useState<FieldErrors>({});
  const [formError, setFormError] = useState<string | null>(null);
  const [infoMessage, setInfoMessage] = useState<string | null>(null);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [isResending, setIsResending] = useState(false);

  useEffect(() => {
    setMode(initialMode);
  }, [initialMode]);

  const switchMode = (nextMode: AuthView) => {
    setMode(nextMode);
    setErrors({});
    setFormError(null);
    setInfoMessage(null);
  };

  const handleBackClick = (event: MouseEvent<HTMLAnchorElement>) => {
    if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey || event.button !== 0) {
      return;
    }
    event.preventDefault();
    onBack();
  };

  const validate = (): boolean => {
    const nextErrors: FieldErrors = {};

    if (mode === 'signup' && fullName.trim().length < 2) {
      nextErrors.fullName = copy.auth.fullNameError;
    }
    if (mode !== 'reset' && !EMAIL_PATTERN.test(email.trim())) {
      nextErrors.email = copy.auth.emailError;
    }
    if (mode !== 'forgot' && password.length < 8) {
      nextErrors.password = copy.auth.passwordError;
    }
    if (mode === 'reset' && password !== confirmPassword) {
      nextErrors.confirmPassword = copy.auth.confirmPasswordError;
    }

    setErrors(nextErrors);
    return Object.keys(nextErrors).length === 0;
  };

  const handleSubmit = async (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setFormError(null);
    setInfoMessage(null);

    if (mode === 'confirm' || !validate()) {
      return;
    }

    if (!supabase || !isSupabaseConfigured) {
      setFormError(copy.auth.supabaseMissing);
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
            emailRedirectTo: authRedirectUrl('login'),
          },
        });

        if (error) {
          setFormError(getAuthErrorMessage(error, copy));
          return;
        }

        if (!data.session) {
          setPendingEmail(normalizedEmail);
          setPassword('');
          setConfirmPassword('');
          setMode('confirm');
          return;
        }

        onSuccess();
      } else if (mode === 'login') {
        const { error } = await supabase.auth.signInWithPassword({
          email: normalizedEmail,
          password,
        });

        if (error) {
          if (isEmailNotConfirmed(error)) {
            setPendingEmail(normalizedEmail);
            setPassword('');
            setMode('confirm');
            setFormError(copy.auth.confirmNeeded);
            return;
          }
          setFormError(getAuthErrorMessage(error, copy));
          return;
        }

        onSuccess();
      } else if (mode === 'forgot') {
        const { error } = await supabase.auth.resetPasswordForEmail(normalizedEmail, {
          redirectTo: authRedirectUrl('reset'),
        });

        if (error) {
          setFormError(getAuthErrorMessage(error, copy));
          return;
        }

        setInfoMessage(copy.auth.forgotSent);
      } else {
        const { error } = await supabase.auth.updateUser({ password });

        if (error) {
          setFormError(getAuthErrorMessage(error, copy));
          return;
        }

        setPassword('');
        setConfirmPassword('');
        onSuccess();
      }
    } catch (err) {
      setFormError(copy.auth.authError);
    } finally {
      setIsSubmitting(false);
    }
  };

  const handleResendConfirmation = async () => {
    setFormError(null);
    setInfoMessage(null);

    if (!supabase || !isSupabaseConfigured) {
      setFormError(copy.auth.supabaseMissing);
      return;
    }

    if (!pendingEmail) {
      switchMode('login');
      return;
    }

    setIsResending(true);
    try {
      const { error } = await supabase.auth.resend({
        type: 'signup',
        email: pendingEmail,
        options: {
          emailRedirectTo: authRedirectUrl('login'),
        },
      });

      if (error) {
        setFormError(copy.auth.resendError);
        return;
      }

      setInfoMessage(copy.auth.resendSent);
    } catch {
      setFormError(copy.auth.resendError);
    } finally {
      setIsResending(false);
    }
  };

  const heading =
    mode === 'reset'
      ? hasSession
        ? { title: copy.auth.titleReset, subtitle: copy.auth.subtitleReset }
        : { title: copy.auth.resetLinkInvalidTitle, subtitle: copy.auth.resetLinkInvalidBody }
      : {
          signup: { title: copy.auth.titleSignup, subtitle: copy.auth.subtitleSignup },
          login: { title: copy.auth.titleLogin, subtitle: copy.auth.subtitleLogin },
          forgot: { title: copy.auth.titleForgot, subtitle: copy.auth.subtitleForgot },
          confirm: {
            title: copy.auth.titleConfirm,
            subtitle: formatCopy(copy.auth.subtitleConfirm, { email: pendingEmail }),
          },
        }[mode];

  const submitLabel =
    mode === 'signup'
      ? copy.auth.submitSignup
      : mode === 'login'
        ? copy.auth.submitLogin
        : mode === 'forgot'
          ? copy.auth.submitForgot
          : copy.auth.submitReset;

  return (
    <div className="flex flex-col gap-4 py-2">
      <a
        href="/"
        onClick={handleBackClick}
        className="inline-flex min-h-[44px] w-fit items-center gap-1.5 rounded-[6px] px-1 text-[13px] font-medium text-text-secondary transition-colors hover:text-text-primary lg:min-h-[34px]"
      >
        <ArrowLeft className="h-3.5 w-3.5" aria-hidden="true" />
        <span>{copy.common.backToHome}</span>
      </a>

      <div className="grid grid-cols-1 items-start gap-6 lg:grid-cols-12 lg:gap-8">
      <div className="mx-auto flex w-full max-w-[420px] flex-col gap-4 lg:order-2 lg:col-span-5 lg:justify-self-end">

        <GlassCard className="flex flex-col gap-4">
          <div className="flex flex-col gap-1">
            <h1 className="text-xl font-semibold leading-[1.3] text-text-primary">
              {heading.title}
            </h1>
            <p className="break-words text-[13px] leading-[1.45] text-text-secondary">
              {heading.subtitle}
            </p>
          </div>

          {mode === 'signup' || mode === 'login' ? (
            <SegmentedControl
              fullWidth
              ariaLabel={copy.auth.accountMode}
              options={[
                { value: 'signup', label: copy.auth.signup },
                { value: 'login', label: copy.auth.login },
              ]}
              value={mode}
              onChange={switchMode}
            />
          ) : null}

          {formError ? <InlineAlert tone="error">{formError}</InlineAlert> : null}

          {infoMessage ? (
            <InlineAlert tone="success" role="status">
              {infoMessage}
            </InlineAlert>
          ) : null}

          {mode === 'confirm' ? (
            <div className="flex flex-col gap-3.5">
              <div className="flex h-10 w-10 items-center justify-center rounded-[8px] border border-border-subtle bg-accent-action/20 text-accent-text">
                <Mail className="h-5 w-5" strokeWidth={1.75} aria-hidden="true" />
              </div>
              <ol className="flex flex-col gap-2">
                {copy.auth.confirmSteps.map((step, index) => (
                  <li
                    key={step}
                    className="flex items-start gap-2 text-[13px] leading-[1.45] text-text-primary"
                  >
                    <span className="mt-px flex h-5 w-5 shrink-0 items-center justify-center rounded-[6px] border border-border-subtle bg-accent-action/20 font-mono text-xs font-semibold text-accent-text">
                      {index + 1}
                    </span>
                    <span>{step}</span>
                  </li>
                ))}
              </ol>
              <Button
                variant="primary"
                fullWidth
                onClick={() => void handleResendConfirmation()}
                disabled={isResending}
              >
                {isResending ? copy.auth.resending : copy.auth.resendConfirmation}
              </Button>
              <div className="flex flex-wrap items-center justify-between gap-2">
                <button
                  type="button"
                  onClick={() => switchMode('login')}
                  className="inline-flex min-h-[44px] items-center rounded-[6px] px-1 text-[13px] font-medium text-accent-text hover:underline md:min-h-[34px]"
                >
                  {copy.auth.backToLogin}
                </button>
                <button
                  type="button"
                  onClick={() => switchMode('signup')}
                  className="inline-flex min-h-[44px] items-center rounded-[6px] px-1 text-xs font-medium text-text-secondary hover:text-text-primary md:min-h-[34px]"
                >
                  {copy.auth.useDifferentEmail}
                </button>
              </div>
            </div>
          ) : mode === 'reset' && !hasSession ? (
            <div className="flex flex-col gap-3">
              <Button variant="primary" fullWidth onClick={() => switchMode('forgot')}>
                {copy.auth.requestNewLink}
              </Button>
              <button
                type="button"
                onClick={() => switchMode('login')}
                className="inline-flex min-h-[44px] w-fit items-center self-center rounded-[6px] px-1 text-xs font-medium text-text-secondary hover:text-text-primary md:min-h-[34px]"
              >
                {copy.auth.backToLogin}
              </button>
            </div>
          ) : isSubmitting ? (
            <div
              role="status"
              aria-label={copy.auth.signingIn}
              className="flex flex-col gap-3 py-2"
            >
              <Skeleton className="h-[44px] w-full" />
              <Skeleton className="h-[44px] w-full" />
              <Skeleton className="h-[44px] w-full" />
              <span className="sr-only">{copy.auth.authenticating}</span>
            </div>
          ) : (
            <form onSubmit={handleSubmit} noValidate className="flex flex-col gap-3.5">
              {mode === 'signup' ? (
                <Input
                  label={copy.auth.fullName}
                  placeholder={copy.auth.fullNamePlaceholder}
                  autoComplete="name"
                  value={fullName}
                  onChange={(event) => setFullName(event.target.value)}
                  error={errors.fullName}
                />
              ) : null}

              {mode !== 'reset' ? (
                <Input
                  label={copy.auth.email}
                  type="email"
                  placeholder={copy.auth.emailPlaceholder}
                  autoComplete="email"
                  value={email}
                  onChange={(event) => setEmail(event.target.value)}
                  error={errors.email}
                />
              ) : null}

              {mode === 'reset' ? (
                <>
                  <Input
                    label={copy.auth.newPassword}
                    type="password"
                    placeholder={copy.auth.passwordPlaceholder}
                    autoComplete="new-password"
                    value={password}
                    onChange={(event) => setPassword(event.target.value)}
                    error={errors.password}
                  />
                  <Input
                    label={copy.auth.confirmPassword}
                    type="password"
                    autoComplete="new-password"
                    value={confirmPassword}
                    onChange={(event) => setConfirmPassword(event.target.value)}
                    error={errors.confirmPassword}
                  />
                </>
              ) : mode === 'forgot' ? null : (
                <>
                  <Input
                    label={copy.auth.password}
                    type="password"
                    placeholder={copy.auth.passwordPlaceholder}
                    autoComplete={mode === 'signup' ? 'new-password' : 'current-password'}
                    value={password}
                    onChange={(event) => setPassword(event.target.value)}
                    error={errors.password}
                  />
                  {mode === 'login' ? (
                    <button
                      type="button"
                      onClick={() => switchMode('forgot')}
                      className="inline-flex min-h-[44px] w-fit items-center self-end rounded-[6px] px-1 text-xs font-medium text-accent-text hover:underline md:min-h-[34px]"
                    >
                      {copy.auth.forgotPassword}
                    </button>
                  ) : null}
                </>
              )}

              <Button type="submit" variant="primary" fullWidth>
                {submitLabel}
              </Button>

              {mode === 'forgot' || mode === 'reset' ? (
                <button
                  type="button"
                  onClick={() => switchMode('login')}
                  className="inline-flex min-h-[44px] w-fit items-center self-center rounded-[6px] px-1 text-xs font-medium text-text-secondary hover:text-text-primary md:min-h-[34px]"
                >
                  {copy.auth.backToLogin}
                </button>
              ) : null}
            </form>
          )}

          {mode === 'signup' || mode === 'login' ? (
            <p className="text-center text-xs leading-[1.4] text-text-secondary">
              {copy.auth.authNote}
            </p>
          ) : null}
        </GlassCard>
      </div>

      <GlassCard className="flex flex-col gap-4 lg:order-1 lg:col-span-7 lg:p-6">
        <div className="flex flex-col gap-2">
          <h2 className="max-w-[520px] text-2xl font-semibold leading-[1.25] tracking-tight text-text-primary">
            {copy.auth.studyTitle}
          </h2>
          <p className="max-w-[520px] text-sm leading-[1.6] text-text-secondary">
            {copy.auth.studyBody}
          </p>
        </div>

        <ul className="flex flex-col gap-2.5">
          {copy.auth.studyPoints.map((point) => (
            <li key={point} className="flex items-start gap-2 text-sm text-text-primary">
              <CheckCircle2 className="mt-0.5 h-4 w-4 shrink-0 text-status-correct" aria-hidden="true" />
              <span>{formatCopy(point, { count: TOTAL_MODULES })}</span>
            </li>
          ))}
        </ul>

        <p className="text-xs leading-[1.5] text-text-secondary">
          {copy.auth.disclaimer}
        </p>
      </GlassCard>
      </div>
    </div>
  );
}
