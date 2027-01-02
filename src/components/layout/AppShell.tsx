import {
  type MouseEvent,
  type ReactNode,
  useEffect,
  useRef,
  useState,
} from 'react';
import { BookOpen, LayoutDashboard, LogOut, Menu, X } from 'lucide-react';
import { useLanguage } from '../../lib/i18n';
import type { CefrLevel } from '../../types/curriculum';
import { Button, ButtonLink } from '../ui/Button';
import { IconButton } from '../ui/IconButton';
import { LanguageSwitcher } from '../ui/LanguageSwitcher';
import { RankBadge } from '../ui/RankBadge';

export interface NavItem {
  id: string;
  label: string;
  href: string;
}

export interface AppShellProps {
  children: ReactNode;
  activeNavId?: string;
  onNavigate?: (id: string) => void;
  navItems?: NavItem[];
  isAuthenticated?: boolean;
  cefrLevel?: CefrLevel;
  toeflRange?: string;
  onLoginClick?: () => void;
  onLogoutClick?: () => void;
}

export function AppShell({
  children,
  activeNavId = 'dashboard',
  onNavigate,
  navItems,
  isAuthenticated = false,
  cefrLevel = 'A1',
  toeflRange = '310 – 399',
  onLoginClick,
  onLogoutClick,
}: AppShellProps) {
  const { copy } = useLanguage();
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [legalModal, setLegalModal] = useState<'privacy' | 'terms' | null>(null);
  const dialogRef = useRef<HTMLDialogElement>(null);
  const lastTriggerRef = useRef<HTMLButtonElement | null>(null);
  const menuButtonRef = useRef<HTMLButtonElement>(null);

  const items: NavItem[] =
    navItems ??
    [
      { id: 'dashboard', label: copy.nav.dashboard, href: '/dashboard' },
      { id: 'catalog', label: copy.nav.courses, href: '/dashboard#course-catalog' },
    ];

  useEffect(() => {
    const dialog = dialogRef.current;
    if (!dialog) return;

    if (legalModal) {
      if (!dialog.open) {
        dialog.showModal();
      }
    } else if (dialog.open) {
      dialog.close();
      lastTriggerRef.current?.focus();
    }
  }, [legalModal]);

  useEffect(() => {
    if (!mobileMenuOpen) return;
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === 'Escape') {
        setMobileMenuOpen(false);
        menuButtonRef.current?.focus();
      }
    };
    document.addEventListener('keydown', onKeyDown);
    return () => document.removeEventListener('keydown', onKeyDown);
  }, [mobileMenuOpen]);

  const shellWidthClass = isAuthenticated ? 'max-w-[1240px]' : 'max-w-[1120px]';

  const openLegalModal = (kind: 'privacy' | 'terms', trigger: HTMLButtonElement) => {
    lastTriggerRef.current = trigger;
    setLegalModal(kind);
  };

  const shouldIntercept = (event: MouseEvent<HTMLAnchorElement>) => {
    if (!onNavigate && !onLoginClick) return false;
    return !(
      event.metaKey ||
      event.ctrlKey ||
      event.shiftKey ||
      event.altKey ||
      event.button !== 0
    );
  };

  const handleNavClick = (event: MouseEvent<HTMLAnchorElement>, id: string) => {
    setMobileMenuOpen(false);
    if (!shouldIntercept(event)) return;
    event.preventDefault();
    onNavigate?.(id);
  };

  const renderIcon = (id: string) => {
    if (!isAuthenticated) return null;
    if (id === 'catalog') {
      return <BookOpen className="h-3.5 w-3.5" strokeWidth={1.75} aria-hidden="true" />;
    }
    return <LayoutDashboard className="h-3.5 w-3.5" strokeWidth={1.75} aria-hidden="true" />;
  };

  const navLinkClass = (isActive: boolean) =>
    [
      'inline-flex h-[34px] items-center gap-1.5 rounded-[6px] border px-2.5 text-[13px] font-medium transition-colors',
      isActive
        ? 'border-border-strong bg-glass-accent font-semibold text-text-primary'
        : 'border-transparent nav-link-quiet',
    ].join(' ');

  return (
    <div className="study-grid-bg flex min-h-screen flex-col text-text-primary">
      <a
        href="#main-content"
        className="sr-only fixed left-3 top-3 z-50 rounded-[6px] bg-accent-action px-3 py-2 text-[13px] font-semibold text-text-primary focus:not-sr-only"
      >
        {copy.common.skipToContent}
      </a>

      <header className="sticky top-0 z-30 border-b border-border-subtle bg-bg-main/85 backdrop-blur-[12px]">
        <div className={`mx-auto flex h-[60px] w-full items-center justify-between gap-4 px-4 lg:px-6 ${shellWidthClass}`}>
          <div className="flex items-center gap-5">
            <a
              href={isAuthenticated ? '/dashboard' : '/'}
              onClick={(event) => handleNavClick(event, isAuthenticated ? 'dashboard' : 'top')}
              className="flex min-h-[44px] items-center gap-2 rounded-[6px] py-1 md:min-h-0"
            >
              <span className="flex h-7 w-7 items-center justify-center rounded-[6px] border border-border-strong bg-accent-action/25 font-mono text-[13px] font-bold text-text-primary">
                G
              </span>
              <span className="text-[15px] font-semibold tracking-tight text-text-primary">Graflow</span>
            </a>

            <nav aria-label={copy.nav.primary} className="hidden items-center gap-1 md:flex">
              {items.map((item) => {
                const isActive = isAuthenticated && item.id === activeNavId;
                const current = isActive ? (item.href.includes('#') ? 'location' : 'page') : undefined;
                return (
                  <a
                    key={item.id}
                    href={item.href}
                    aria-current={current}
                    onClick={(event) => handleNavClick(event, item.id)}
                    className={navLinkClass(isActive)}
                  >
                    {renderIcon(item.id)}
                    <span>{item.label}</span>
                  </a>
                );
              })}
            </nav>
          </div>

          <div className="hidden items-center gap-2.5 md:flex">
            <LanguageSwitcher />
            {isAuthenticated ? (
              <>
                <RankBadge cefr={cefrLevel} toeflRange={toeflRange} compact />
                <button
                  type="button"
                  onClick={onLogoutClick}
                  className="nav-link-quiet inline-flex h-[34px] items-center gap-1.5 rounded-[6px] px-2.5 text-[13px] font-medium"
                >
                  <LogOut className="h-3.5 w-3.5" aria-hidden="true" />
                  <span>{copy.nav.logout}</span>
                </button>
              </>
            ) : (
              <>
                <a
                  href="/auth?mode=login"
                  onClick={(event) => {
                    if (!shouldIntercept(event)) return;
                    event.preventDefault();
                    onLoginClick?.();
                  }}
                  className="nav-link-quiet inline-flex h-[34px] items-center rounded-[6px] px-2.5 text-[13px] font-medium"
                >
                  {copy.nav.login}
                </a>
                <ButtonLink
                  href="/auth?mode=signup"
                  variant="primary"
                  onClick={(event) => handleNavClick(event, 'signup')}
                >
                  {copy.nav.startFree}
                </ButtonLink>
              </>
            )}
          </div>

          <IconButton
            ref={menuButtonRef}
            label={mobileMenuOpen ? copy.nav.closeMenu : copy.nav.openMenu}
            aria-controls="mobile-nav"
            aria-expanded={mobileMenuOpen}
            onClick={() => setMobileMenuOpen((prev) => !prev)}
            className="md:hidden"
          >
            {mobileMenuOpen ? (
              <X className="h-4 w-4" aria-hidden="true" />
            ) : (
              <Menu className="h-4 w-4" aria-hidden="true" />
            )}
          </IconButton>
        </div>

        {mobileMenuOpen ? (
          <div
            id="mobile-nav"
            className="border-t border-border-subtle bg-bg-main/95 px-4 py-3 backdrop-blur-[12px] md:hidden"
          >
            <nav aria-label={copy.nav.mobile} className="flex flex-col gap-2">
              <div className="flex items-center justify-between gap-2 pb-1">
                <span className="text-xs font-medium text-text-secondary">{copy.common.language}</span>
                <LanguageSwitcher />
              </div>
              {items.map((item) => {
                const isActive = isAuthenticated && item.id === activeNavId;
                const current = isActive ? (item.href.includes('#') ? 'location' : 'page') : undefined;
                return (
                  <a
                    key={item.id}
                    href={item.href}
                    aria-current={current}
                    onClick={(event) => handleNavClick(event, item.id)}
                    className={[
                      'flex min-h-[44px] w-full items-center gap-2 rounded-[6px] border px-3 py-2 text-left text-[13px] font-medium',
                      isActive
                        ? 'border-border-strong bg-glass-accent font-semibold text-text-primary'
                        : 'border-border-subtle bg-glass-surface text-text-secondary',
                    ].join(' ')}
                  >
                    {renderIcon(item.id)}
                    <span>{item.label}</span>
                  </a>
                );
              })}
              {isAuthenticated ? (
                <>
                  <div className="py-1">
                    <RankBadge cefr={cefrLevel} toeflRange={toeflRange} compact />
                  </div>
                  <Button
                    variant="default"
                    fullWidth
                    onClick={() => {
                      setMobileMenuOpen(false);
                      onLogoutClick?.();
                    }}
                  >
                    <LogOut className="h-3.5 w-3.5" aria-hidden="true" />
                    <span>{copy.nav.logout}</span>
                  </Button>
                </>
              ) : (
                <>
                  <a
                    href="/auth?mode=login"
                    onClick={(event) => {
                      setMobileMenuOpen(false);
                      if (!shouldIntercept(event)) return;
                      event.preventDefault();
                      onLoginClick?.();
                    }}
                    className="btn-glass-default inline-flex min-h-[44px] w-full items-center justify-center rounded-[6px] px-3.5 py-2 text-[13px] font-medium"
                  >
                    {copy.nav.login}
                  </a>
                  <ButtonLink
                    href="/auth?mode=signup"
                    variant="primary"
                    fullWidth
                    onClick={(event) => handleNavClick(event, 'signup')}
                  >
                    {copy.nav.startFree}
                  </ButtonLink>
                </>
              )}
            </nav>
          </div>
        ) : null}
      </header>

      <main
        id="main-content"
        tabIndex={-1}
        className={`mx-auto flex w-full flex-1 flex-col gap-6 px-4 py-6 focus:outline-none lg:px-6 ${shellWidthClass}`}
      >
        {children}
      </main>

      <footer className="mt-auto border-t border-border-subtle bg-bg-main/80">
        <div className={`mx-auto flex w-full flex-col gap-2 px-4 py-6 text-xs text-text-secondary sm:flex-row sm:items-center sm:justify-between lg:px-6 ${shellWidthClass}`}>
          <div className="flex flex-col gap-0.5">
            <p>{copy.footer.tagline}</p>
            <p>{copy.footer.disclaimer}</p>
          </div>
          <div className="flex items-center gap-4">
            <button
              type="button"
              onClick={(event) => openLegalModal('privacy', event.currentTarget)}
              className="min-h-[44px] rounded-[6px] text-xs text-text-secondary transition-colors hover:text-text-primary md:min-h-[34px]"
            >
              {copy.footer.privacy}
            </button>
            <button
              type="button"
              onClick={(event) => openLegalModal('terms', event.currentTarget)}
              className="min-h-[44px] rounded-[6px] text-xs text-text-secondary transition-colors hover:text-text-primary md:min-h-[34px]"
            >
              {copy.footer.terms}
            </button>
          </div>
        </div>
      </footer>

      <dialog
        ref={dialogRef}
        aria-labelledby="legal-modal-title"
        className="legal-dialog m-auto w-[calc(100%-36px)] max-w-[460px] p-4 text-text-primary"
        onCancel={(event) => {
          event.preventDefault();
          setLegalModal(null);
        }}
        onClick={(event) => {
          if (event.target === event.currentTarget) {
            setLegalModal(null);
          }
        }}
      >
        <div className="flex flex-col gap-3">
          <div className="flex items-center justify-between gap-2">
            <h2 id="legal-modal-title" className="text-base font-semibold text-text-primary">
              {legalModal === 'privacy' ? copy.legal.privacyTitle : copy.legal.termsTitle}
            </h2>
            <IconButton label={copy.common.close} onClick={() => setLegalModal(null)}>
              <X className="h-3.5 w-3.5" aria-hidden="true" />
            </IconButton>
          </div>
          {legalModal === 'privacy' ? (
            <p className="text-[13px] leading-[1.55] text-text-secondary">
              {copy.legal.privacyBody}
            </p>
          ) : (
            <p className="text-[13px] leading-[1.55] text-text-secondary">
              {copy.legal.termsBody}
            </p>
          )}
          <Button variant="primary" onClick={() => setLegalModal(null)} className="w-full sm:w-auto sm:self-end">
            {copy.common.close}
          </Button>
        </div>
      </dialog>
    </div>
  );
}
