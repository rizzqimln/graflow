import { type MouseEvent, type ReactNode, useEffect, useRef, useState } from 'react';
import { BookOpen, LayoutDashboard, LogOut, Menu, PanelLeftClose, PanelLeftOpen, X } from 'lucide-react';
import { useLanguage } from '../../lib/i18nContext';
import { formatCopy } from '../../lib/i18nHelpers';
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
  const [sidebarExpanded, setSidebarExpanded] = useState(false);
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [legalModal, setLegalModal] = useState<'privacy' | 'terms' | null>(null);
  const dialogRef = useRef<HTMLDialogElement>(null);
  const mobileNavDialogRef = useRef<HTMLDialogElement>(null);
  const lastTriggerRef = useRef<HTMLButtonElement | null>(null);
  const navigationButtonRef = useRef<HTMLButtonElement>(null);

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
      if (!dialog.open) dialog.showModal();
    } else if (dialog.open) {
      dialog.close();
      lastTriggerRef.current?.focus();
    }
  }, [legalModal]);

  useEffect(() => {
    const dialog = mobileNavDialogRef.current;
    if (!dialog) return;

    if (mobileMenuOpen) {
      if (!dialog.open) dialog.showModal();
    } else if (dialog.open) {
      dialog.close();
    }
  }, [isAuthenticated, mobileMenuOpen]);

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

  const handleLogout = () => {
    setMobileMenuOpen(false);
    onLogoutClick?.();
  };

  const renderIcon = (id: string) => {
    if (id === 'catalog') {
      return <BookOpen className="h-[18px] w-[18px] shrink-0" strokeWidth={1.75} aria-hidden="true" />;
    }
    return <LayoutDashboard className="h-[18px] w-[18px] shrink-0" strokeWidth={1.75} aria-hidden="true" />;
  };

  const navLinkClass = (isActive: boolean, compact = false) =>
    [
      'flex min-h-[44px] w-full items-center rounded-[6px] border text-[13px] font-medium transition-colors',
      compact ? 'justify-center px-2' : 'justify-start gap-2.5 px-3',
      isActive
        ? 'border-border-strong bg-glass-accent font-semibold text-text-primary'
        : 'border-transparent text-text-secondary hover:border-border-subtle hover:bg-glass-surface-hover hover:text-text-primary',
    ].join(' ');

  const renderNavigation = (mobile = false) => (
    <nav aria-label={mobile ? copy.nav.mobile : copy.nav.primary} className="flex flex-col gap-1.5">
      {items.map((item) => {
        const isActive = isAuthenticated && item.id === activeNavId;
        const current = isActive ? (item.href.includes('#') ? 'location' : 'page') : undefined;
        return (
          <a
            key={item.id}
            href={item.href}
            aria-current={current}
            aria-label={mobile ? undefined : item.label}
            title={mobile ? undefined : item.label}
            onClick={(event) => handleNavClick(event, item.id)}
            className={navLinkClass(isActive, !mobile && !sidebarExpanded)}
          >
            {renderIcon(item.id)}
            {mobile || sidebarExpanded ? <span>{item.label}</span> : null}
          </a>
        );
      })}
    </nav>
  );

  return (
    <div className="study-grid-bg flex min-h-screen flex-col text-text-primary">
      <a
        href="#main-content"
        className="sr-only fixed left-3 top-3 z-50 rounded-[6px] bg-accent-action px-3 py-2 text-[13px] font-semibold text-text-primary focus:not-sr-only"
      >
        {copy.common.skipToContent}
      </a>

      <header className="sticky top-0 z-30 w-full px-3 pt-3 pointer-events-none sm:px-4 lg:px-6">
        <div className="floating-nav-bar pointer-events-auto mx-auto flex h-[56px] w-full max-w-[1440px] items-center justify-between gap-4 px-3.5 lg:px-5">
          <div className="flex min-w-0 items-center gap-3">
            <a
              href={isAuthenticated ? '/dashboard' : '/'}
              onClick={(event) => handleNavClick(event, isAuthenticated ? 'dashboard' : 'top')}
              className="flex min-h-[44px] shrink-0 items-center gap-2 rounded-[6px] py-1"
            >
              <span className="flex h-7 w-7 items-center justify-center rounded-[6px] border border-border-strong bg-accent-action/25 font-mono text-[13px] font-bold text-text-primary">
                G
              </span>
              <span className="text-[15px] font-semibold tracking-tight text-text-primary">Graflow</span>
            </a>

            {!isAuthenticated ? (
              <nav aria-label={copy.nav.primary} className="hidden items-center gap-1 md:flex">
                {items.map((item) => (
                  <a
                    key={item.id}
                    href={item.href}
                    onClick={(event) => handleNavClick(event, item.id)}
                    className="nav-link-quiet inline-flex h-[34px] items-center rounded-[6px] px-2.5 text-[13px] font-medium"
                  >
                    {item.label}
                  </a>
                ))}
              </nav>
            ) : null}
          </div>

          {!isAuthenticated ? (
            <div className="hidden items-center gap-2.5 md:flex">
              <LanguageSwitcher />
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
            </div>
          ) : null}

          <Button
            ref={navigationButtonRef}
            aria-label={mobileMenuOpen ? copy.nav.closeMenu : copy.nav.openMenu}
            aria-controls="mobile-nav"
            aria-expanded={mobileMenuOpen}
            onClick={() => setMobileMenuOpen((open) => !open)}
            variant="default"
            className={isAuthenticated ? 'app-menu-auth lg:hidden' : 'app-menu-guest'}
          >
            {mobileMenuOpen ? (
              <X className="h-4 w-4" aria-hidden="true" />
            ) : (
              <Menu className="h-4 w-4" strokeWidth={1.75} aria-hidden="true" />
            )}
            <span>{mobileMenuOpen ? copy.nav.closeButton : copy.nav.menuButton}</span>
          </Button>
        </div>
      </header>

      <div className={isAuthenticated ? 'mx-auto flex min-h-0 w-full max-w-[1440px] flex-1' : 'flex flex-1 flex-col'}>
        {isAuthenticated ? (
          <aside
            id="desktop-nav"
            className={`app-desktop-rail sticky top-[80px] h-fit max-h-[calc(100dvh-96px)] shrink-0 self-start overflow-y-auto py-2 pl-3 transition-[width] duration-200 ${sidebarExpanded ? 'w-[232px]' : 'w-[76px]'}`}
          >
            <div className="flex flex-col gap-3 rounded-[8px] border border-border-subtle bg-glass-surface p-2">
              <div className={sidebarExpanded ? 'flex items-center justify-between gap-2 px-1' : 'flex justify-center'}>
                {sidebarExpanded ? (
                  <p className="truncate px-1 text-xs font-semibold text-text-secondary">{copy.nav.workspace}</p>
                ) : null}
                <IconButton
                  label={sidebarExpanded ? copy.nav.closeMenu : copy.nav.openMenu}
                  title={sidebarExpanded ? copy.nav.closeMenu : copy.nav.openMenu}
                  aria-controls="desktop-nav"
                  aria-expanded={sidebarExpanded}
                  onClick={() => setSidebarExpanded((expanded) => !expanded)}
                >
                  {sidebarExpanded ? (
                    <PanelLeftClose className="h-4 w-4" strokeWidth={1.75} aria-hidden="true" />
                  ) : (
                    <PanelLeftOpen className="h-4 w-4" strokeWidth={1.75} aria-hidden="true" />
                  )}
                </IconButton>
              </div>
              {renderNavigation()}

              <div className="flex flex-col gap-3 border-t border-border-subtle pt-3">
                <div className={sidebarExpanded ? 'flex flex-col gap-2 px-1' : 'flex justify-center px-0'}>
                  {sidebarExpanded ? (
                    <span className="px-1 text-xs font-medium text-text-secondary">{copy.common.language}</span>
                  ) : null}
                  <LanguageSwitcher className={sidebarExpanded ? '' : 'flex-col'} />
                </div>
                <div className="flex justify-center">
                  {sidebarExpanded ? (
                    <RankBadge cefr={cefrLevel} toeflRange={toeflRange} compact />
                  ) : (
                    <span
                      title={formatCopy(copy.nav.currentRank, { cefr: cefrLevel, range: toeflRange })}
                      aria-label={formatCopy(copy.nav.currentRank, { cefr: cefrLevel, range: toeflRange })}
                      className="inline-flex min-h-[36px] min-w-[36px] items-center justify-center rounded-[6px] border border-border-subtle bg-glass-accent px-2 font-mono text-xs font-semibold text-accent-text"
                    >
                      {cefrLevel}
                    </span>
                  )}
                </div>
                {sidebarExpanded ? (
                  <Button variant="default" fullWidth onClick={handleLogout}>
                    <LogOut className="h-3.5 w-3.5" aria-hidden="true" />
                    <span>{copy.nav.logout}</span>
                  </Button>
                ) : (
                  <div className="flex justify-center">
                    <IconButton label={copy.nav.logout} title={copy.nav.logout} onClick={handleLogout}>
                      <LogOut className="h-4 w-4" aria-hidden="true" />
                    </IconButton>
                  </div>
                )}
              </div>
            </div>
          </aside>
        ) : null}

        <main
          id="main-content"
          tabIndex={-1}
          className="mx-auto flex w-full max-w-[1440px] min-w-0 flex-1 flex-col gap-6 px-4 py-6 focus:outline-none sm:px-6 lg:px-6"
        >
          {children}
        </main>
      </div>

      <footer className="mt-auto border-t border-border-subtle bg-bg-main/80">
        <div className="mx-auto flex w-full max-w-[1440px] flex-col gap-2 px-4 py-6 text-xs text-text-secondary sm:flex-row sm:items-center sm:justify-between sm:px-6 lg:px-6">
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
        ref={mobileNavDialogRef}
        id="mobile-nav"
        aria-label={copy.nav.menuTitle}
        className="mobile-nav-drawer"
        onCancel={(event) => {
          event.preventDefault();
          setMobileMenuOpen(false);
        }}
        onClose={() => {
          setMobileMenuOpen(false);
          navigationButtonRef.current?.focus();
        }}
        onClick={(event) => {
          if (event.target === event.currentTarget) setMobileMenuOpen(false);
        }}
      >
        <div className="flex h-full flex-col gap-5">
          <div className="flex items-center justify-between gap-3">
            <a
              href={isAuthenticated ? '/dashboard' : '/'}
              onClick={(event) => handleNavClick(event, isAuthenticated ? 'dashboard' : 'top')}
              className="flex min-h-[44px] items-center gap-2 rounded-[6px]"
            >
              <span className="flex h-7 w-7 items-center justify-center rounded-[6px] border border-border-strong bg-accent-action/25 font-mono text-[13px] font-bold text-text-primary">G</span>
              <span className="text-[15px] font-semibold text-text-primary">Graflow</span>
            </a>
            <IconButton label={copy.nav.closeMenu} onClick={() => setMobileMenuOpen(false)}>
              <X className="h-4 w-4" aria-hidden="true" />
            </IconButton>
          </div>

          <div className="flex min-h-0 flex-1 flex-col gap-5 overflow-y-auto">
            <div className="flex flex-col gap-2">
              <span className="px-1 text-xs font-semibold text-text-secondary">{copy.nav.workspace}</span>
              {renderNavigation(true)}
            </div>
            <div className="flex flex-col gap-2 border-t border-border-subtle pt-4">
              <span className="px-1 text-xs font-medium text-text-secondary">{copy.common.language}</span>
              <LanguageSwitcher />
            </div>
            {isAuthenticated ? (
              <div className="flex flex-col gap-3 border-t border-border-subtle pt-4">
                <RankBadge cefr={cefrLevel} toeflRange={toeflRange} compact />
                <Button variant="default" fullWidth onClick={handleLogout}>
                  <LogOut className="h-3.5 w-3.5" aria-hidden="true" />
                  <span>{copy.nav.logout}</span>
                </Button>
              </div>
            ) : (
              <div className="flex flex-col gap-2 border-t border-border-subtle pt-4">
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
              </div>
            )}
          </div>
        </div>
      </dialog>

      <dialog
        ref={dialogRef}
        aria-labelledby="legal-modal-title"
        className="legal-dialog m-auto w-[calc(100%-36px)] max-w-[460px] p-4 text-text-primary"
        onCancel={(event) => {
          event.preventDefault();
          setLegalModal(null);
        }}
        onClick={(event) => {
          if (event.target === event.currentTarget) setLegalModal(null);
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
            <p className="text-[13px] leading-[1.55] text-text-secondary">{copy.legal.privacyBody}</p>
          ) : (
            <p className="text-[13px] leading-[1.55] text-text-secondary">{copy.legal.termsBody}</p>
          )}
          <Button variant="primary" onClick={() => setLegalModal(null)} className="w-full sm:w-auto sm:self-end">
            {copy.common.close}
          </Button>
        </div>
      </dialog>
    </div>
  );
}
