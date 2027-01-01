import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import type { Session } from '@supabase/supabase-js';
import { AppShell } from './components/layout/AppShell';
import { Skeleton, SkeletonCard } from './components/ui/Skeleton';
import { calculateProficiency, getCompletedTaskIdsForQuiz } from './lib/proficiency';
import { isSupabaseConfigured, supabase, supabaseConfigError } from './lib/supabase';
import { type AuthMode, AuthPage } from './pages/AuthPage';
import { DashboardPage } from './pages/DashboardPage';
import { LandingPage } from './pages/LandingPage';
import { LessonPage } from './pages/LessonPage';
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

export function App() {
  const [route, setRoute] = useState<AppRoute>('landing');
  const [authMode, setAuthMode] = useState<AuthMode>('signup');
  const [session, setSession] = useState<Session | null>(null);
  const [isCheckingAuth, setIsCheckingAuth] = useState(true);
  const [isLoadingData, setIsLoadingData] = useState(false);
  const [dataError, setDataError] = useState<string | null>(null);

  const [user, setUser] = useState<UserProfile | null>(null);
  const [courses, setCourses] = useState<Course[]>([]);
  const [activeCourseId, setActiveCourseId] = useState<string | null>(null);
  const [progressByCourseId, setProgressByCourseId] = useState<Record<string, DoingCourse>>({});
  const [tasks, setTasks] = useState<DailyTask[]>([]);
  const [reminderEnabled, setReminderEnabled] = useState(false);
  const [reminderTime, setReminderTime] = useState('19:30');
  const loadedUserIdRef = useRef<string | null>(null);
  const progressRef = useRef<Record<string, DoingCourse>>({});
  const tasksRef = useRef<DailyTask[]>([]);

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
    () => courses.find((course) => course.id === activeCourseId) ?? null,
    [courses, activeCourseId]
  );

  const activeCourseIndex = useMemo(
    () => courses.findIndex((course) => course.id === activeCourseId),
    [courses, activeCourseId]
  );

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
      setDataError(
        err instanceof Error ? err.message : 'Could not load your learning data from Supabase.'
      );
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

    const { data: listener } = supabase.auth.onAuthStateChange((_event, nextSession) => {
      if (!isMounted) return;
      setSession(nextSession);
      setIsCheckingAuth(false);

      if (nextSession) {
        setRoute((prev) => (prev === 'auth' || prev === 'landing' ? 'dashboard' : prev));
        void loadWorkspaceData(nextSession);
      } else {
        loadedUserIdRef.current = null;
        setUser(null);
        setCourses([]);
        setProgressByCourseId({});
        setTasks([]);
        setActiveCourseId(null);
        setDataError(null);
        setRoute((prev) => (prev === 'dashboard' || prev === 'lesson' ? 'auth' : prev));
      }
    });

    return () => {
      isMounted = false;
      listener.subscription.unsubscribe();
    };
  }, [loadWorkspaceData]);

  // Guard protected routes (Main Menu Dashboard & Lesson views)
  useEffect(() => {
    if (!isCheckingAuth && !session && (route === 'dashboard' || route === 'lesson')) {
      setAuthMode('login');
      setRoute('auth');
    }
  }, [isCheckingAuth, session, route]);

  const openAuth = (mode: AuthMode) => {
    setAuthMode(mode);
    setRoute('auth');
  };

  const handleAuthSuccess = () => {
    setRoute('dashboard');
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
      setDataError(err instanceof Error ? err.message : 'Unable to sign out right now.');
      return;
    }

    loadedUserIdRef.current = null;
    setUser(null);
    setCourses([]);
    setProgressByCourseId({});
    setTasks([]);
    setActiveCourseId(null);
    setDataError(null);
    setRoute('landing');
  };

  const handleOpenCourse = (courseId: string) => {
    const existing = progressByCourseId[courseId];
    setActiveCourseId(courseId);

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
          setDataError(err instanceof Error ? err.message : 'Failed to save course start.');
        });
      }
    }

    setRoute('lesson');
  };

  const handleQuizComplete = async (courseId: string, score: number) => {
    if (!session) {
      throw new Error('You must be signed in to save your quiz score.');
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
            ? `Quiz saved, but daily task update failed: ${err.message}`
            : 'Quiz saved, but daily task progress could not be updated.'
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
        setDataError(err instanceof Error ? err.message : 'Failed to update task.');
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
        setDataError(err instanceof Error ? err.message : 'Failed to update reminder setting.');
      });
    }
  };

  const handleChangeReminderTime = (time: string) => {
    const previousTime = reminderTime;
    setReminderTime(time);

    if (session) {
      void updateReminderSettings(session.user.id, reminderEnabled, time).catch((err) => {
        setReminderTime(previousTime);
        setDataError(err instanceof Error ? err.message : 'Failed to update reminder time.');
      });
    }
  };

  const handleNextCourse = () => {
    const nextCourse = courses[activeCourseIndex + 1];
    if (nextCourse) {
      handleOpenCourse(nextCourse.id);
    } else {
      setRoute('dashboard');
    }
  };

  const handleNavigate = (navId: string) => {
    if (navId === 'signup') {
      openAuth('signup');
      return;
    }
    if (!session) {
      setRoute('landing');
      return;
    }
    setRoute('dashboard');
    if (navId === 'catalog') {
      window.setTimeout(() => {
        document.getElementById('course-catalog')?.scrollIntoView({ behavior: 'smooth' });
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
              { id: 'dashboard', label: 'Dashboard' },
              { id: 'catalog', label: 'Courses' },
            ]
          : []
      }
    >
      {!isSupabaseConfigured || !supabase ? (
        <div
          role="alert"
          className="rounded-[8px] border border-[#F59E0B]/45 bg-[#F59E0B]/12 px-[16px] py-[12px] text-[13px] leading-[1.45] text-[#FDE68A]"
        >
          <span className="font-semibold text-[#F4F4F6]">Setup required: </span>
          {supabaseConfigError ??
            'Supabase environment variables are missing. Add VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY to .env and restart npm run dev.'}
        </div>
      ) : null}

      {isCheckingAuth ? (
        <div role="status" aria-label="Loading session" className="flex flex-col gap-[24px]">
          <Skeleton className="h-[36px] w-[260px]" />
          <div className="grid grid-cols-1 gap-[18px] md:grid-cols-2 lg:grid-cols-3">
            <SkeletonCard />
            <SkeletonCard />
            <SkeletonCard />
          </div>
          <span className="sr-only">Checking session...</span>
        </div>
      ) : null}

      {!isCheckingAuth && route === 'landing' ? (
        <LandingPage onStartFree={() => openAuth('signup')} onLogin={() => openAuth('login')} />
      ) : null}

      {!isCheckingAuth && route === 'auth' ? (
        <AuthPage
          initialMode={authMode}
          onSuccess={handleAuthSuccess}
          onBack={() => setRoute('landing')}
        />
      ) : null}

      {!isCheckingAuth && route === 'dashboard' && session ? (
        <DashboardPage
          userName={displayName}
          courses={courses}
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

      {!isCheckingAuth && route === 'lesson' && session && activeCourse ? (
        <LessonPage
          key={activeCourse.id}
          course={activeCourse}
          previousBestScore={progressByCourseId[activeCourse.id]?.best_quiz_score ?? null}
          hasNextCourse={activeCourseIndex >= 0 && activeCourseIndex + 1 < courses.length}
          errorMessage={dataError}
          onDismissError={() => setDataError(null)}
          onBackToDashboard={() => setRoute('dashboard')}
          onQuizComplete={handleQuizComplete}
          onNextCourse={handleNextCourse}
        />
      ) : null}
    </AppShell>
  );
}

export default App;
