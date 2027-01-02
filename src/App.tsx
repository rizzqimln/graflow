import { lazy, Suspense, useCallback, useEffect, useMemo, useRef, useState } from 'react';
import type { Session } from '@supabase/supabase-js';
import { AppShell } from './components/layout/AppShell';
import { InlineAlert } from './components/ui/InlineAlert';
import { Skeleton, SkeletonCard } from './components/ui/Skeleton';
import { localizeCourse } from './lib/courseTranslations';
import { useLanguage } from './lib/i18nContext';
import { calculateProficiency, getCompletedTaskIdsForQuiz } from './lib/proficiency';
import { parseRoute, routeToPath, type ParsedRoute } from './lib/router';
import { SITE_URL } from './lib/site';
import { isSupabaseConfigured, supabase, supabaseConfigError } from './lib/supabase';
import type { AuthMode } from './pages/AuthPage';
import {
  completeDailyTasks,
  ensureDefaultDailyTasks,
  fetchCourses,
  fetchDoingCourses,
  getUserProfile,
  markCourseInProgress,
  saveQuizResultAndRecalculateRank,
  toggleDailyTask,
  updateReminderSettings,
} from './services/supabaseData';
import type { AppRoute, Course, DailyTask, DoingCourse, UserProfile } from './types/curriculum';

const AuthPage = lazy(() => import('./pages/AuthPage').then((module) => ({ default: module.AuthPage })));
const DashboardPage = lazy(() =>
  import('./pages/DashboardPage').then((module) => ({ default: module.DashboardPage }))
);
const LandingPage = lazy(() =>
  import('./pages/LandingPage').then((module) => ({ default: module.LandingPage }))
);
const LessonPage = lazy(() =>
  import('./pages/LessonPage').then((module) => ({ default: module.LessonPage }))
);


function getMeta(attribute: 'name' | 'property', key: string): HTMLMetaElement {
  let element = document.querySelector<HTMLMetaElement>(`meta[${attribute}="${key}"]`);
  if (!element) {
    element = document.createElement('meta');
    element.setAttribute(attribute, key);
    document.head.appendChild(element);
  }
  return element;
}

function getScrollBehavior(): ScrollBehavior {
  return window.matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth';
}

export function App() {
  const { copy, language } = useLanguage();
  const copyRef = useRef(copy);
  copyRef.current = copy;
  const initialRoute = useMemo(
    () => parseRoute(window.location.pathname, window.location.search),
    []
  );
  const [routeState, setRouteState] = useState<ParsedRoute>(initialRoute);
  const [authMode, setAuthMode] = useState<AuthMode>(initialRoute.authMode ?? 'signup');
  const [session, setSession] = useState<Session | null>(null);
  const [isCheckingAuth, setIsCheckingAuth] = useState(true);
  const [isLoadingData, setIsLoadingData] = useState(false);
  const [dataError, setDataError] = useState<string | null>(null);

  const [user, setUser] = useState<UserProfile | null>(null);
  const [courses, setCourses] = useState<Course[]>([]);
  const [progressByCourseId, setProgressByCourseId] = useState<Record<string, DoingCourse>>({});
  const [tasks, setTasks] = useState<DailyTask[]>([]);
  const [reminderEnabled, setReminderEnabled] = useState(false);
  const [reminderTime, setReminderTime] = useState('19:30');
  const loadedUserIdRef = useRef<string | null>(null);
  const progressRef = useRef<Record<string, DoingCourse>>({});
  const tasksRef = useRef<DailyTask[]>([]);

  const route = routeState.route;
  const activeCourseId = routeState.courseId;

  const localizedCourses = useMemo(
    () => courses.map((course) => localizeCourse(course, language)),
    [courses, language]
  );

  const routeMeta = useMemo<
    Record<AppRoute, { title: string; description: string; robots: string }>
  >(
    () => ({
      landing: {
        title: copy.meta.landingTitle,
        description: copy.meta.landingDescription,
        robots: 'index,follow',
      },
      auth: {
        title: copy.meta.authTitle,
        description: copy.meta.authDescription,
        robots: 'noindex,nofollow',
      },
      dashboard: {
        title: copy.meta.dashboardTitle,
        description: copy.meta.dashboardDescription,
        robots: 'noindex,nofollow',
      },
      lesson: {
        title: `${copy.meta.lessonTitle}`,
        description: copy.meta.lessonDescription,
        robots: 'noindex,nofollow',
      },
    }),
    [copy]
  );

  const navigate = useCallback((path: string, options?: { replace?: boolean }) => {
    const url = new URL(path, window.location.origin);
    const nextUrl = url.pathname + url.search + url.hash;
    if (options?.replace) {
      window.history.replaceState({}, '', nextUrl);
    } else if (nextUrl !== window.location.pathname + window.location.search + window.location.hash) {
      window.history.pushState({}, '', nextUrl);
    }
    setRouteState(parseRoute(url.pathname, url.search));
  }, []);

  useEffect(() => {
    const onPopState = () => {
      const next = parseRoute(window.location.pathname, window.location.search);
      setRouteState(next);
      if (next.authMode) {
        setAuthMode(next.authMode);
      }
    };
    window.addEventListener('popstate', onPopState);
    return () => window.removeEventListener('popstate', onPopState);
  }, []);

  useEffect(() => {
    const hash = window.location.hash.slice(1);
    if (hash) {
      const timeout = window.setTimeout(() => {
        document
          .getElementById(decodeURIComponent(hash))
          ?.scrollIntoView({ behavior: getScrollBehavior() });
      }, 60);
      return () => window.clearTimeout(timeout);
    }
    window.scrollTo({ top: 0, behavior: 'auto' });
  }, [routeState.route, routeState.courseId]);

  useEffect(() => {
    progressRef.current = progressByCourseId;
  }, [progressByCourseId]);

  useEffect(() => {
    tasksRef.current = tasks;
  }, [tasks]);

  const proficiency = useMemo(
    () => calculateProficiency(courses, progressByCourseId),
    [courses, progressByCourseId]
  );

  const activeCourse = useMemo(
    () => localizedCourses.find((course) => course.id === activeCourseId) ?? null,
    [localizedCourses, activeCourseId]
  );

  const activeCourseIndex = useMemo(
    () => courses.findIndex((course) => course.id === activeCourseId),
    [courses, activeCourseId]
  );

  useEffect(() => {
    const meta = routeMeta[route];
    const pageTitle =
      route === 'lesson' && activeCourse ? `${activeCourse.title} | Graflow` : meta.title;
    const canonicalPath = routeToPath(route, routeState.courseId);
    const pageUrl = `${SITE_URL}${canonicalPath}`;

    document.title = pageTitle;
    getMeta('name', 'description').content = meta.description;
    getMeta('name', 'robots').content = meta.robots;
    getMeta('property', 'og:title').content = pageTitle;
    getMeta('property', 'og:description').content = meta.description;
    getMeta('property', 'og:url').content = pageUrl;
    getMeta('name', 'twitter:title').content = pageTitle;
    getMeta('name', 'twitter:description').content = meta.description;

    const canonical = document.querySelector<HTMLLinkElement>('link[rel="canonical"]');
    if (canonical) {
      canonical.href = pageUrl;
    }
  }, [route, routeState.courseId, activeCourse, routeMeta]);

  const loadWorkspaceData = useCallback(async (activeSession: Session, force = false) => {
    const userId = activeSession.user.id;
    const email = activeSession.user.email ?? '';

    if (!force && loadedUserIdRef.current === userId) {
      return;
    }
    loadedUserIdRef.current = userId;

    setIsLoadingData(true);
    setDataError(null);

    try {
      const [profileData, coursesData, progressData] = await Promise.all([
        getUserProfile(userId, email),
        fetchCourses(),
        fetchDoingCourses(userId),
      ]);

      const tasksData = await ensureDefaultDailyTasks(userId, profileData.reminder_time);

      setUser(profileData);
      setCourses(coursesData);
      setProgressByCourseId(progressData);
      setTasks(tasksData);
      setReminderEnabled(profileData.reminder_enabled);
      setReminderTime(profileData.reminder_time);
    } catch (err) {
      loadedUserIdRef.current = null;
      setDataError(err instanceof Error ? err.message : copyRef.current.app.genericLoadError);
    } finally {
      setIsLoadingData(false);
    }
  }, []);

  useEffect(() => {
    if (!supabase || !isSupabaseConfigured) {
      setIsCheckingAuth(false);
      return;
    }

    let isMounted = true;

    const { data: listener } = supabase.auth.onAuthStateChange((event, nextSession) => {
      if (!isMounted) return;
      setSession(nextSession);
      setIsCheckingAuth(false);

      const current = parseRoute(window.location.pathname, window.location.search);
      if (nextSession) {
        void loadWorkspaceData(nextSession);
        if (event === 'PASSWORD_RECOVERY') {
          setAuthMode('reset');
          window.history.replaceState({}, '', '/auth?mode=reset');
          setRouteState(parseRoute('/auth', '?mode=reset'));
          return;
        }
        if (
          (current.route === 'auth' && current.authMode !== 'reset') ||
          current.route === 'landing'
        ) {
          window.history.replaceState({}, '', '/dashboard');
          setRouteState(parseRoute('/dashboard'));
        }
      } else {
        loadedUserIdRef.current = null;
        setUser(null);
        setCourses([]);
        setProgressByCourseId({});
        setTasks([]);
        setDataError(null);
        if (current.route === 'dashboard' || current.route === 'lesson') {
          setAuthMode('login');
          window.history.replaceState({}, '', '/auth?mode=login');
          setRouteState(parseRoute('/auth', '?mode=login'));
        }
      }
    });

    return () => {
      isMounted = false;
      listener.subscription.unsubscribe();
    };
  }, [loadWorkspaceData]);

  useEffect(() => {
    if (isCheckingAuth) return;

    if (!session && (route === 'dashboard' || route === 'lesson')) {
      setAuthMode('login');
      navigate('/auth?mode=login', { replace: true });
      return;
    }

    if (session && route === 'auth' && routeState.authMode !== 'reset') {
      navigate('/dashboard', { replace: true });
      return;
    }

    if (session && route === 'lesson' && !isLoadingData && !activeCourse) {
      navigate('/dashboard', { replace: true });
    }
  }, [isCheckingAuth, session, route, routeState.authMode, isLoadingData, activeCourse, navigate]);

  const openAuth = (mode: AuthMode) => {
    setAuthMode(mode);
    navigate(`/auth?mode=${mode}`);
  };

  const handleAuthSuccess = () => {
    navigate('/dashboard');
  };

  const handleLogout = async () => {
    try {
      if (supabase) {
        const { error } = await supabase.auth.signOut();
        if (error) {
          setDataError(error.message);
          return;
        }
      }
    } catch (err) {
      setDataError(err instanceof Error ? err.message : copy.app.signOutError);
      return;
    }

    loadedUserIdRef.current = null;
    setUser(null);
    setCourses([]);
    setProgressByCourseId({});
    setTasks([]);
    setDataError(null);
    navigate('/');
  };

  const handleOpenCourse = (courseId: string) => {
    const existing = progressByCourseId[courseId];

    if (!existing) {
      setProgressByCourseId((prev) => ({
        ...prev,
        [courseId]: {
          course_id: courseId,
          status: 'in_progress',
          best_quiz_score: 0,
          updated_at: new Date().toISOString(),
        },
      }));

      if (session) {
        void markCourseInProgress(session.user.id, courseId, existing).catch((err) => {
          setDataError(err instanceof Error ? err.message : copy.app.saveStartError);
        });
      }
    }

    navigate(routeToPath('lesson', courseId));
  };

  const handleQuizComplete = async (courseId: string, score: number) => {
    if (!session) {
      throw new Error(copy.app.signInRequired);
    }

    const result = await saveQuizResultAndRecalculateRank({
      userId: session.user.id,
      courseId,
      quizScore: score,
      courses,
      currentProgress: progressRef.current,
    });

    progressRef.current = result.progressByCourseId;
    setProgressByCourseId(result.progressByCourseId);
    setUser((prev) =>
      prev
        ? {
            ...prev,
            proficiency_score: result.proficiency.score,
            estimated_cefr: result.proficiency.cefr,
            estimated_toefl: result.proficiency.toeflRange,
          }
        : null
    );

    const currentTasks = tasksRef.current;
    const taskIdsToComplete = getCompletedTaskIdsForQuiz(currentTasks, score);
    let completedTaskTitles: string[] = [];

    if (taskIdsToComplete.length > 0) {
      try {
        const updatedRows = await completeDailyTasks(session.user.id, taskIdsToComplete);
        const updatedById = new Map(updatedRows.map((row) => [row.id, row]));
        const nextTasks = currentTasks.map((task) => updatedById.get(task.id) ?? task);
        tasksRef.current = nextTasks;
        setTasks(nextTasks);
        completedTaskTitles = updatedRows.map((row) => row.title);
      } catch (err) {
        setDataError(
          err instanceof Error
            ? `${copy.app.taskUpdateFailed} (${err.message})`
            : copy.app.taskUpdateFailed
        );
      }
    }

    return {
      updatedProficiency: result.proficiency,
      isNewBest: result.isNewBest,
      bestScore: result.record.best_quiz_score,
      completedTaskTitles,
    };
  };

  const handleToggleTask = (taskId: string) => {
    const target = tasks.find((task) => task.id === taskId);
    if (!target) return;

    const nextCompleted = !target.is_completed;
    setTasks((prev) =>
      prev.map((task) =>
        task.id === taskId ? { ...task, is_completed: nextCompleted } : task
      )
    );

    if (session) {
      void toggleDailyTask(session.user.id, taskId, nextCompleted).catch((err) => {
        setTasks((prev) =>
          prev.map((task) =>
            task.id === taskId ? { ...task, is_completed: target.is_completed } : task
          )
        );
        setDataError(err instanceof Error ? err.message : copy.app.taskToggleError);
      });
    }
  };

  const handleToggleReminder = () => {
    const previousEnabled = reminderEnabled;
    const nextEnabled = !previousEnabled;
    setReminderEnabled(nextEnabled);

    if (session) {
      void updateReminderSettings(session.user.id, nextEnabled, reminderTime).catch((err) => {
        setReminderEnabled(previousEnabled);
        setDataError(err instanceof Error ? err.message : copy.app.reminderError);
      });
    }
  };

  const handleChangeReminderTime = (time: string) => {
    const previousTime = reminderTime;
    setReminderTime(time);

    if (session) {
      void updateReminderSettings(session.user.id, reminderEnabled, time).catch((err) => {
        setReminderTime(previousTime);
        setDataError(err instanceof Error ? err.message : copy.app.reminderTimeError);
      });
    }
  };

  const handleNextCourse = () => {
    const nextCourse = courses[activeCourseIndex + 1];
    if (nextCourse) {
      handleOpenCourse(nextCourse.id);
    } else {
      navigate('/dashboard');
    }
  };

  const handleNavigate = (navId: string) => {
    if (navId === 'signup') {
      openAuth('signup');
      return;
    }
    if (navId === 'login') {
      openAuth('login');
      return;
    }

    if (!session) {
      if (navId === 'top') {
        navigate('/');
        window.scrollTo({ top: 0, behavior: getScrollBehavior() });
        return;
      }
      if (navId === 'why' || navId === 'sections' || navId === 'curriculum' || navId === 'scoring') {
        navigate('/');
        window.setTimeout(() => {
          document.getElementById(navId)?.scrollIntoView({ behavior: getScrollBehavior() });
        }, 60);
      }
      return;
    }

    if (navId === 'dashboard' || navId === 'top') {
      navigate('/dashboard');
      return;
    }
    if (navId === 'catalog') {
      navigate('/dashboard');
      window.setTimeout(() => {
        document.getElementById('course-catalog')?.scrollIntoView({
          behavior: getScrollBehavior(),
        });
      }, 60);
    }
  };

  const displayName =
    user?.full_name ||
    (session?.user.user_metadata?.full_name as string | undefined) ||
    session?.user.email?.split('@')[0] ||
    'Learner';

  return (
    <AppShell
      activeNavId={route === 'lesson' ? 'catalog' : 'dashboard'}
      onNavigate={handleNavigate}
      isAuthenticated={Boolean(session)}
      cefrLevel={proficiency.cefr}
      toeflRange={proficiency.toeflRange}
      onLoginClick={() => openAuth('login')}
      onLogoutClick={() => void handleLogout()}
      navItems={
        session
          ? [
              { id: 'dashboard', label: copy.nav.dashboard, href: '/dashboard' },
              { id: 'catalog', label: copy.nav.courses, href: '/dashboard#course-catalog' },
            ]
          : [
              { id: 'why', label: copy.nav.why, href: '/#why' },
              { id: 'sections', label: copy.nav.sections, href: '/#sections' },
              { id: 'curriculum', label: copy.nav.curriculum, href: '/#curriculum' },
              { id: 'scoring', label: copy.nav.scoring, href: '/#scoring' },
            ]
      }
    >
      {!isSupabaseConfigured || !supabase ? (
        <InlineAlert tone="warning">
          <span className="font-semibold text-text-primary">{copy.app.setupRequired}</span>
          {supabaseConfigError ?? copy.app.setupMissing}
        </InlineAlert>
      ) : null}

      {isCheckingAuth ? (
        <div role="status" aria-label={copy.app.loadingSession} className="flex flex-col gap-6">
          <Skeleton className="h-9 w-[260px]" />
          <div className="grid grid-cols-1 gap-4 md:grid-cols-2 lg:grid-cols-3">
            <SkeletonCard />
            <SkeletonCard />
            <SkeletonCard />
          </div>
          <span className="sr-only">{copy.app.checkingSession}</span>
        </div>
      ) : null}

      {!isCheckingAuth ? (
        <Suspense
          fallback={
            <div role="status" aria-label={copy.app.loadingPage} className="flex flex-col gap-4">
              <Skeleton className="h-8 w-2/3" />
              <Skeleton className="h-4 w-full" />
              <div className="grid grid-cols-1 gap-4 lg:grid-cols-12">
                <div className="flex flex-col gap-4 lg:col-span-7">
                  <Skeleton className="h-40 w-full" radius="card" />
                  <Skeleton className="h-32 w-full" radius="card" />
                </div>
                <div className="flex flex-col gap-4 lg:col-span-5">
                  <Skeleton className="h-40 w-full" radius="card" />
                  <Skeleton className="h-32 w-full" radius="card" />
                </div>
              </div>
              <span className="sr-only">{copy.app.loadingPage}</span>
            </div>
          }
        >
          {route === 'landing' ? (
            <LandingPage onStartFree={() => openAuth('signup')} onLogin={() => openAuth('login')} />
          ) : null}

          {route === 'auth' ? (
            <AuthPage
              initialMode={authMode}
              hasSession={Boolean(session)}
              onSuccess={handleAuthSuccess}
              onBack={() => navigate('/')}
            />
          ) : null}

          {route === 'dashboard' && session ? (
            <DashboardPage
              userName={displayName}
              courses={localizedCourses}
              progressByCourseId={progressByCourseId}
              proficiency={proficiency}
              tasks={tasks}
              reminderEnabled={reminderEnabled}
              reminderTime={reminderTime}
              isLoading={isLoadingData}
              errorMessage={dataError}
              onRetry={() => void loadWorkspaceData(session, true)}
              onOpenCourse={handleOpenCourse}
              onToggleTask={handleToggleTask}
              onToggleReminder={handleToggleReminder}
              onChangeReminderTime={handleChangeReminderTime}
            />
          ) : null}

          {route === 'lesson' && session && activeCourse ? (
            <LessonPage
              key={activeCourse.id}
              course={activeCourse}
              previousBestScore={progressByCourseId[activeCourse.id]?.best_quiz_score ?? null}
              hasNextCourse={activeCourseIndex >= 0 && activeCourseIndex + 1 < courses.length}
              errorMessage={dataError}
              onDismissError={() => setDataError(null)}
              onBackToDashboard={() => navigate('/dashboard')}
              onQuizComplete={handleQuizComplete}
              onNextCourse={handleNextCourse}
            />
          ) : null}
        </Suspense>
      ) : null}

      {!isCheckingAuth && route === 'lesson' && session && !activeCourse && isLoadingData ? (
        <div role="status" aria-label={copy.app.loadingLesson} className="mx-auto flex w-full max-w-[820px] flex-col gap-4">
          <Skeleton className="h-8 w-2/3" />
          <Skeleton className="h-4 w-full" />
          <Skeleton className="h-4 w-4/5" />
          <Skeleton className="h-40 w-full" radius="card" />
          <span className="sr-only">{copy.app.loadingLessonText}</span>
        </div>
      ) : null}
    </AppShell>
  );
}

export default App;
