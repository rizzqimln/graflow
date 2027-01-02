// @ts-ignore -- Node.js built-in test runner (@types/node is intentionally not installed)
import { describe, it } from 'node:test';
// @ts-ignore -- Node.js built-in assertion module (@types/node is intentionally not installed)
import assert from 'node:assert/strict';
import { parseRoute, routeToPath } from './router.ts';

describe('parseRoute', () => {
  it('maps public and private paths to app routes', () => {
    assert.deepEqual(parseRoute('/'), { route: 'landing', courseId: null, authMode: null });
    assert.deepEqual(parseRoute('/auth'), { route: 'auth', courseId: null, authMode: null });
    assert.deepEqual(parseRoute('/auth', '?mode=login'), {
      route: 'auth',
      courseId: null,
      authMode: 'login',
    });
    assert.deepEqual(parseRoute('/auth', '?mode=forgot'), {
      route: 'auth',
      courseId: null,
      authMode: 'forgot',
    });
    assert.deepEqual(parseRoute('/auth', '?mode=reset'), {
      route: 'auth',
      courseId: null,
      authMode: 'reset',
    });
    assert.deepEqual(parseRoute('/auth', '?mode=unknown'), {
      route: 'auth',
      courseId: null,
      authMode: null,
    });
    assert.deepEqual(parseRoute('/dashboard/'), {
      route: 'dashboard',
      courseId: null,
      authMode: null,
    });
  });

  it('decodes lesson ids and handles missing ids', () => {
    assert.deepEqual(parseRoute('/lesson/course%201'), {
      route: 'lesson',
      courseId: 'course 1',
      authMode: null,
    });
    assert.deepEqual(parseRoute('/lesson'), {
      route: 'lesson',
      courseId: null,
      authMode: null,
    });
  });

  it('falls back to landing for unknown paths', () => {
    assert.deepEqual(parseRoute('/missing/page'), {
      route: 'landing',
      courseId: null,
      authMode: null,
    });
  });
});

describe('routeToPath', () => {
  it('builds encoded lesson paths and safe fallbacks', () => {
    assert.equal(routeToPath('landing'), '/');
    assert.equal(routeToPath('auth'), '/auth');
    assert.equal(routeToPath('dashboard'), '/dashboard');
    assert.equal(routeToPath('lesson', 'course 1'), '/lesson/course%201');
    assert.equal(routeToPath('lesson', null), '/dashboard');
  });
});
