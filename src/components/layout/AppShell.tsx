import { type ReactNode, useState } from 'react';
import { BookOpen, LayoutDashboard, LogOut, Menu, X } from 'lucide-react';
import type { CefrLevel } from '../../types/curriculum';
import { Button } from '../ui/Button';
import { RankBadge } from '../ui/RankBadge';

export interface NavItem {
  id: string;
  label: string;
  href?: string;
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

const DEFAULT_NAV_ITEMS: NavItem[] = [
  { id: 'dashboard', label: 'Dashboard' },
  { id: 'catalog', label: 'Courses' },
];

export function AppShell({
  children,
  activeNavId = 'dashboard',
  onNavigate,
  navItems = DEFAULT_NAV_ITEMS,
  isAuthenticated = false,
  cefrLevel = 'A1',
  toeflRange = '310 – 399',
  onLoginClick,
  onLogoutClick,
}: AppShellProps) {
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);

  const handleNavClick = (id: string) => {
    setMobileMenuOpen(false);
    onNavigate?.(id);
  };

  const renderIcon = (id: string) => {
    if (id === 'catalog') {
      return <BookOpen className="h-[14px] w-[14px]" strokeWidth={1.75} />;
    }
    return <LayoutDashboard className="h-[14px] w-[14px]" strokeWidth={1.75} />;
  };

  return (
    <div className="flex min-h-screen flex-col bg-[#0F1115] text-[#F4F4F6]">
      <header className="sticky top-0 z-30 border-b border-white/10 bg-[#0F1115]/80 backdrop-blur-[12px]">
        <div className="mx-auto flex h-[56px] w-full max-w-[1120px] items-center justify-between px-[18px] lg:px-[24px]">
          <div className="flex items-center gap-[24px]">
            <a
              href="#dashboard"
              onClick={(e) => {
                e.preventDefault();
                handleNavClick('dashboard');
              }}
              className="flex items-center gap-[8px] rounded-[6px] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#CB58DB]/40"
            >
              <span className="flex h-[24px] w-[24px] items-center justify-center rounded-[6px] border border-white/20 bg-[#CB58DB]/25 font-mono text-[12px] font-bold text-[#F4F4F6]">
                G
              </span>
              <span className="text-[16px] font-bold tracking-tight text-[#F4F4F6]">Graflow</span>
            </a>

            <nav aria-label="Primary" className="hidden items-center gap-[8px] md:flex">
              {navItems.map((item) => {
                const isActive = item.id === activeNavId;
                return (
                  <button
                    key={item.id}
                    type="button"
                    onClick={() => handleNavClick(item.id)}
                    className={[
                      'inline-flex items-center gap-[6px] rounded-[6px] px-[10px] py-[6px] text-[13px] font-medium transition-colors',
                      'focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#CB58DB]/40',
                      isActive
                        ? 'border border-[#CB58DB]/50 bg-[#CB58DB]/20 text-[#F4F4F6]'
                        : 'border border-transparent text-[#A1A1AA] hover:border-white/10 hover:bg-[#363636]/40 hover:text-[#F4F4F6]',
                    ].join(' ')}
                  >
                    {renderIcon(item.id)}
                    <span>{item.label}</span>
                  </button>
                );
              })}
            </nav>
          </div>

          <div className="hidden items-center gap-[8px] md:flex">
            {isAuthenticated ? (
              <>
                <RankBadge cefr={cefrLevel} toeflRange={toeflRange} compact />
                <Button variant="default" onClick={onLogoutClick}>
                  <LogOut className="h-[14px] w-[14px]" />
                  <span>Log out</span>
                </Button>
              </>
            ) : (
              <>
                <Button variant="default" onClick={onLoginClick}>
                  Login
                </Button>
                <Button variant="primary" onClick={() => handleNavClick('signup')}>
                  Start Free
                </Button>
              </>
            )}
          </div>

          <button
            type="button"
            aria-label={mobileMenuOpen ? 'Close navigation menu' : 'Open navigation menu'}
            aria-expanded={mobileMenuOpen}
            onClick={() => setMobileMenuOpen((prev) => !prev)}
            className="btn-glass-default inline-flex h-[40px] w-[40px] items-center justify-center rounded-[6px] md:hidden"
          >
            {mobileMenuOpen ? (
              <X className="h-[16px] w-[16px]" />
            ) : (
              <Menu className="h-[16px] w-[16px]" />
            )}
          </button>
        </div>

        {mobileMenuOpen ? (
          <div className="border-t border-white/10 bg-[#0F1115]/95 px-[18px] py-[12px] backdrop-blur-[12px] md:hidden">
            <nav aria-label="Mobile" className="flex flex-col gap-[8px]">
              {navItems.map((item) => {
                const isActive = item.id === activeNavId;
                return (
                  <button
                    key={item.id}
                    type="button"
                    onClick={() => handleNavClick(item.id)}
                    className={[
                      'flex min-h-[40px] w-full items-center gap-[8px] rounded-[6px] px-[12px] py-[8px] text-left text-[13px] font-medium',
                      isActive
                        ? 'border border-[#CB58DB]/50 bg-[#CB58DB]/20 text-[#F4F4F6]'
                        : 'border border-white/10 bg-[#363636]/30 text-[#A1A1AA]',
                    ].join(' ')}
                  >
                    {renderIcon(item.id)}
                    <span>{item.label}</span>
                  </button>
                );
              })}
              {isAuthenticated ? (
                <>
                  <div className="py-[4px]">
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
                    <LogOut className="h-[14px] w-[14px]" />
                    <span>Log out</span>
                  </Button>
                </>
              ) : (
                <>
                  <Button
                    variant="default"
                    fullWidth
                    onClick={() => {
                      setMobileMenuOpen(false);
                      onLoginClick?.();
                    }}
                  >
                    Login
                  </Button>
                  <Button variant="primary" fullWidth onClick={() => handleNavClick('signup')}>
                    Start Free
                  </Button>
                </>
              )}
            </nav>
          </div>
        ) : null}
      </header>

      <main className="mx-auto flex w-full max-w-[1120px] flex-1 flex-col gap-[24px] px-[18px] py-[24px] lg:px-[24px]">
        {children}
      </main>

      <footer className="border-t border-white/10">
        <div className="mx-auto flex w-full max-w-[1120px] flex-col gap-[4px] px-[18px] py-[16px] text-[12px] text-[#71717A] sm:flex-row sm:items-center sm:justify-between lg:px-[24px]">
          <p>Graflow — Free UX-first English &amp; grammar learning.</p>
          <p>CEFR &amp; TOEFL ITP scores are estimated references for self-learning, not official certifications.</p>
        </div>
      </footer>
    </div>
  );
}
