import type { AppRoute } from '../types/curriculum';

export type AuthMode = 'signup' | 'login' | 'forgot' | 'reset';

const AUTH_MODES: AuthMode[] = ['signup', 'login', 'forgot', 'reset'];

export interface ParsedRoute {
  route: AppRoute;
  courseId: string | null;
  authMode: AuthMode | null;
}

export function parseRoute(pathname: string, search = ''): ParsedRoute {
  const path = pathname.replace(/\/+$/, '') || '/';
  const params = new URLSearchParams(search);
  const modeParam = params.get('mode');
  const authMode = AUTH_MODES.find((mode) => mode === modeParam) ?? null;

  if (path === '/auth') {
    return { route: 'auth', courseId: null, authMode };
  }

  if (path === '/dashboard') {
    return { route: 'dashboard', courseId: null, authMode: null };
  }

  if (path === '/lesson' || path.startsWith('/lesson/')) {
    const rawId = path.slice('/lesson/'.length);
    return {
      route: 'lesson',
      courseId: rawId ? decodeURIComponent(rawId) : null,
      authMode: null,
    };
  }

  return { route: 'landing', courseId: null, authMode: null };
}

export function routeToPath(route: AppRoute, courseId?: string | null): string {
  if (route === 'auth') return '/auth';
  if (route === 'dashboard') return '/dashboard';
  if (route === 'lesson' && courseId) return `/lesson/${encodeURIComponent(courseId)}`;
  if (route === 'lesson') return '/dashboard';
  return '/';
}
