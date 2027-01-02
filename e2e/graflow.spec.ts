import { expect, test, type Page } from '@playwright/test';
import { mkdir } from 'node:fs/promises';
import AxeBuilder from '@axe-core/playwright';

const TEST_USER_ID = '11111111-1111-4111-8111-111111111111';
const TEST_COURSE_ID = '22222222-2222-4222-8222-222222222222';

const TEST_QUESTIONS = [
  {
    id: 'main-q1',
    prompt: 'Which sentence best states the main idea?',
    options: ['The library extended its evening hours to help students study.', 'The library has several windows.'],
    correctIndex: 0,
    explanation: 'The first sentence summarizes the central change and its purpose.',
  },
  {
    id: 'main-q2',
    prompt: 'Which detail supports the main idea?',
    options: ['More students can use the study rooms after class.', 'The building was painted years ago.'],
    correctIndex: 0,
    explanation: 'This detail explains how the schedule change helps students.',
  },
  {
    id: 'main-q3',
    prompt: 'What is the passage mainly about?',
    options: ['A campus library changing its hours for students.', 'A new list of books for the library.'],
    correctIndex: 0,
    explanation: 'The passage focuses on the library schedule and student access.',
  },
  {
    id: 'main-q4',
    prompt: 'Why did the library extend its evening hours?',
    options: ['To give students more time to study.', 'To close the study rooms earlier.'],
    correctIndex: 0,
    explanation: 'The stated reason is to make study space available for longer.',
  },
  {
    id: 'main-q5',
    prompt: 'Which title best fits the passage?',
    options: ['More Evening Study Time at the Library', 'A Tour of the Campus Garden'],
    correctIndex: 0,
    explanation: 'The title captures the passage’s main point.',
  },
];

const TEST_COURSE = {
  id: TEST_COURSE_ID,
  slug: 'cefr-a1-reading-01',
  sort_order: 46,
  title: 'Reading Labels and Short Forms',
  description: 'Scan labels and forms for names, dates, locations, and required fields before reading small print.',
  section: 'reading',
  difficulty_level: 'Beginner',
  difficulty_weight: 1,
  cefr_band: 'A1',
  estimated_minutes: 8,
  grammar_tags: ['Main idea', 'Supporting details'],
  content_body: [
    {
      heading: 'Reading Labels and Short Forms',
      body: 'Scan labels and forms for names, dates, locations, and required fields before reading small print.',
      tag: 'A1 reading',
      examples: [
        {
          correct: 'The form asks for a name, student number, and contact email.',
          incorrect: 'The form asks only for a favorite book.',
          note: 'Scan for names, dates, locations, and required fields before reading small print.',
        },
      ],
      passage: 'The form asks for a name, student number, and contact email.',
      keyPoints: ['Scan for the fields the form requests.'],
    },
  ],
  quiz_data: TEST_QUESTIONS,
  created_at: '2027-01-01T00:00:00.000Z',
};

async function installAuthenticatedSession(page: Page) {
  await page.addInitScript(({ userId }) => {
    const expiresAt = Math.floor(Date.now() / 1000) + 86400;
    const payload = btoa(
      JSON.stringify({ sub: userId, role: 'authenticated', aud: 'authenticated', exp: expiresAt })
    );
    const accessToken = `eyJhbGciOiJub25lIiwidHlwIjoiSldUIn0.${payload}.test`;
    localStorage.setItem(
      'sb-etuvxfbycvllgkbvikof-auth-token',
      JSON.stringify({
        access_token: accessToken,
        refresh_token: 'graflow-e2e-refresh-token',
        token_type: 'bearer',
        expires_in: 86400,
        expires_at: expiresAt,
        user: {
          id: userId,
          email: 'learner@example.test',
          aud: 'authenticated',
          role: 'authenticated',
          app_metadata: { provider: 'email', providers: ['email'] },
          user_metadata: { full_name: 'Test Learner' },
          created_at: '2027-01-01T00:00:00.000Z',
        },
      })
    );
  }, { userId: TEST_USER_ID });
}

async function installSupabaseFixtures(page: Page) {
  const user = {
    id: TEST_USER_ID,
    full_name: 'Test Learner',
    proficiency_score: 0,
    estimated_cefr: 'A1',
    estimated_toefl: '310 – 399',
    reminder_enabled: false,
    reminder_time: '19:30:00',
    created_at: '2027-01-01T00:00:00.000Z',
  };
  let progress: Record<string, unknown>[] = [];
  const today = new Date().toISOString().slice(0, 10);
  let tasks = [
    {
      id: '33333333-3333-4333-8333-333333333333',
      user_id: TEST_USER_ID,
      title: 'Complete 1 English lesson',
      description: 'Read a bite-sized module and finish its end-of-lesson mini quiz.',
      is_completed: false,
      reminder_time: '19:30:00',
      due_date: today,
      created_at: `${today}T00:00:00.000Z`,
    },
    {
      id: '44444444-4444-4444-8444-444444444444',
      user_id: TEST_USER_ID,
      title: 'Score 80%+ on a mini quiz',
      description: 'Reinforce active recall and update your estimated CEFR score.',
      is_completed: false,
      reminder_time: '19:30:00',
      due_date: today,
      created_at: `${today}T00:00:01.000Z`,
    },
  ];

  await page.route('**/rest/v1/**', async (route) => {
    const request = route.request();
    const url = new URL(request.url());
    const table = url.pathname.split('/').pop();
    const headers = {
      'access-control-allow-origin': '*',
      'access-control-allow-methods': 'GET, POST, PATCH, OPTIONS',
      'access-control-allow-headers': 'authorization, apikey, x-client-info, content-type, accept-profile, content-profile, prefer, range',
      'access-control-expose-headers': 'content-range, content-profile, preference-applied',
      'content-type': 'application/json',
    };

    if (request.method() === 'OPTIONS') {
      await route.fulfill({ status: 204, headers });
      return;
    }

    let data: unknown = [];
    if (table === 'courses' && request.method() === 'GET') {
      data = [TEST_COURSE];
    } else if (table === 'users' && request.method() === 'GET') {
      data = [user];
    } else if (table === 'users' && request.method() === 'PATCH') {
      Object.assign(user, request.postDataJSON());
      data = [user];
    } else if (table === 'doing_courses' && request.method() === 'GET') {
      data = progress;
    } else if (table === 'doing_courses' && request.method() === 'POST') {
      const incoming = request.postDataJSON() as Record<string, unknown>;
      const existingIndex = progress.findIndex((row) => row.course_id === incoming.course_id);
      const saved = {
        id: '55555555-5555-4555-8555-555555555555',
        user_id: TEST_USER_ID,
        status: 'in_progress',
        best_quiz_score: 0,
        updated_at: new Date().toISOString(),
        ...incoming,
      };
      if (existingIndex >= 0) progress[existingIndex] = saved;
      else progress = [...progress, saved];
      data = [saved];
    } else if (table === 'tasks_reminders' && request.method() === 'GET') {
      data = tasks;
    } else if (table === 'tasks_reminders' && request.method() === 'PATCH') {
      const changes = request.postDataJSON() as Record<string, unknown>;
      tasks = tasks.map((task) => ({ ...task, ...changes }));
      data = tasks;
    }

    const single = request.headers()['accept']?.includes('application/vnd.pgrst.object+json');
    await route.fulfill({
      status: 200,
      headers,
      body: JSON.stringify(single && Array.isArray(data) ? data[0] ?? null : data),
    });
  });
}

async function captureResponsiveScreenshots(
  page: Page,
  name: string
) {
  await mkdir('anti-slop/screenshots', { recursive: true });
  for (const width of [375, 768, 1280, 1440]) {
    await page.setViewportSize({ width, height: width < 640 ? 812 : 960 });
    await expect
      .poll(() => page.evaluate(() => document.documentElement.scrollWidth <= window.innerWidth))
      .toBe(true);
    const accessibility = await new AxeBuilder({ page })
      .withTags(['wcag2a', 'wcag2aa', 'wcag21a', 'wcag21aa'])
      .analyze();
    expect(
      accessibility.violations,
      `${name} at ${width}px: ${accessibility.violations.map((violation) => violation.id).join(', ')}`
    ).toEqual([]);
    await page.screenshot({
      path: `anti-slop/screenshots/${name}-${width}.png`,
      fullPage: true,
    });
  }
}

test.describe('Graflow public E2E flows', () => {
  test('landing page loads styled, survives reload, and has zero console or network errors', async ({
    page,
  }) => {
    const consoleErrors: string[] = [];
    const failedResponses: string[] = [];

    page.on('console', (msg) => {
      if (msg.type() === 'error') consoleErrors.push(msg.text());
    });
    page.on('response', (res) => {
      if (res.status() >= 400 && !res.url().includes('fonts.googleapis.com')) {
        failedResponses.push(`${res.status()} ${res.url()}`);
      }
    });

    await page.goto('/');
    await expect(
      page.getByRole('heading', {
        level: 1,
        name: /Learn why English sentences work/i,
      })
    ).toBeVisible();
    await expect(page).toHaveTitle('Graflow: Free English Lessons and Practice');
    await expect(page.locator('meta[name="description"]')).toHaveAttribute(
      'content',
      /120 free English modules across grammar, reading, vocabulary, and writing/
    );
    await expect(page.locator('meta[name="twitter:card"]')).toHaveAttribute(
      'content',
      'summary_large_image'
    );
    await expect(page.locator('meta[property="og:image"]')).toHaveAttribute(
      'content',
      /\/graflow-social\.png$/
    );
    await expect(page.locator('meta[name="twitter:image"]')).toHaveAttribute(
      'content',
      /\/graflow-social\.png$/
    );
    const socialImageUrl = await page.locator('meta[property="og:image"]').getAttribute('content');
    const socialImagePath = new URL(socialImageUrl!, page.url()).pathname;
    const socialImageResponse = await page.request.get(new URL(socialImagePath, page.url()).toString());
    expect(socialImageResponse.ok()).toBe(true);
    expect(socialImageResponse.headers()['content-type']).toContain('image/png');

    const styles = await page.evaluate(() => {
      const body = getComputedStyle(document.body);
      const rootHtml = document.getElementById('root')?.innerHTML.length ?? 0;
      return { bg: body.backgroundColor, rootHtml };
    });
    expect(styles.bg).toBe('rgb(245, 245, 245)');
    expect(styles.rootHtml).toBeGreaterThan(100);

    await page.reload();
    await expect(
      page.getByRole('heading', {
        level: 1,
        name: /Learn why English sentences work/i,
      })
    ).toBeVisible();

    const afterReloadBg = await page.evaluate(
      () => getComputedStyle(document.body).backgroundColor
    );
    expect(afterReloadBg).toBe('rgb(245, 245, 245)');
    expect(consoleErrors).toEqual([]);
    expect(failedResponses).toEqual([]);
    await captureResponsiveScreenshots(page, 'landing-default');
  });

  test('curriculum section filters and sample lesson switcher update content', async ({ page }) => {
    await page.goto('/');

    const sampleGroup = page.getByRole('group', { name: /Sample lesson track/i });
    await sampleGroup.getByRole('button', { name: 'Beginner' }).click();
    await expect(page.getByText('She bought a blue notebook.')).toBeVisible();

    const curriculumSection = page.locator('#curriculum');
    const curriculumGroup = curriculumSection.getByRole('group', {
      name: /Filter curriculum by section/i,
    });
    await curriculumGroup.getByRole('button', { name: /Reading/i }).click();
    await expect(curriculumSection.getByText('Reading for Main Ideas')).toBeVisible();

    await curriculumGroup.getByRole('button', { name: /Vocabulary/i }).click();
    await expect(curriculumSection.getByText('Everyday Academic Words')).toBeVisible();

    await curriculumGroup.getByRole('button', { name: /Writing/i }).click();
    await expect(curriculumSection.getByText('Building Clear Paragraphs')).toBeVisible();
  });

  test('language switcher translates EN to ID and persists across reload', async ({ page }) => {
    await page.goto('/');

    await page.getByRole('button', { name: 'ID', exact: true }).click();
    await expect(page.getByRole('button', { name: 'ID', exact: true })).toHaveAttribute(
      'aria-pressed',
      'true'
    );
    await expect(page.locator('html')).toHaveAttribute('lang', 'id');

    await page.reload();
    await expect(page.locator('html')).toHaveAttribute('lang', 'id');

    await page.getByRole('button', { name: 'EN', exact: true }).click();
    await expect(page.locator('html')).toHaveAttribute('lang', 'en');
  });

  test('auth signup and login routes render with client validation', async ({ page }) => {
    await page.goto('/auth?mode=signup');
    await expect(
      page.getByRole('heading', { level: 1, name: /Create your free account/i })
    ).toBeVisible();

    await page.getByRole('button', { name: /Start Learning for Free/i }).click();
    await expect(page.getByText(/Please enter your full name/i)).toBeVisible();
    await expect(page.getByText(/Please enter a valid email address/i)).toBeVisible();

    await page.goto('/auth?mode=login');
    await expect(page.getByRole('heading', { level: 1, name: /Welcome back/i })).toBeVisible();
    await captureResponsiveScreenshots(page, 'auth-login');
  });

  test('mobile 375px layout has no horizontal overflow and mobile menu closes on Escape', async ({
    page,
  }) => {
    await page.setViewportSize({ width: 375, height: 812 });
    await page.goto('/');

    const overflow = await page.evaluate(
      () => document.documentElement.scrollWidth - window.innerWidth
    );
    expect(overflow).toBeLessThanOrEqual(0);

    const menuButton = page.getByRole('button', { name: /Open navigation menu/i });
    await menuButton.click();
    await expect(page.locator('#mobile-nav')).toBeVisible();

    await page.keyboard.press('Escape');
    await expect(page.locator('#mobile-nav')).toBeHidden();
  });
});

test('authenticated dashboard, lesson, and quiz work at four viewport widths', async ({ page }) => {
  await installSupabaseFixtures(page);
  await installAuthenticatedSession(page);
  await page.goto('/dashboard');

  await expect(page.getByRole('heading', { level: 1, name: /Welcome/ })).toBeVisible();
  await expect(page.getByText('Reading Labels and Short Forms').first()).toBeVisible();
  const levelFilters = page.getByRole('group', { name: 'Filter materials by CEFR level' });
  await expect(levelFilters.getByRole('button', { name: 'All levels' })).toHaveAttribute(
    'aria-pressed',
    'true'
  );
  await expect(levelFilters.getByRole('button', { name: /A1.*Beginner/ })).toBeVisible();

  const rankCard = page.locator('.dashboard-rank');
  await expect(rankCard).toContainText(
    /next, focus on Reading at A1, where you have the most unfinished lessons/i
  );
  await expect(rankCard.getByRole('button', { name: 'Browse Reading at A1' })).toBeVisible();

  const incompleteNotice = page.getByText(/Only 1 of 120 materials are available right now/);
  await expect(incompleteNotice).toContainText('Reload Courses to check again.');
  await expect(incompleteNotice).not.toContainText(/supabase|schema\.sql|seed\.sql/i);
  const retryRequest = page.waitForRequest(
    (request) =>
      request.method() === 'GET' && new URL(request.url()).pathname.endsWith('/courses')
  );
  await page.getByRole('button', { name: 'Reload Courses' }).click();
  await retryRequest;
  await expect(incompleteNotice).toBeVisible();

  await captureResponsiveScreenshots(page, 'dashboard-default');

  await page.getByRole('button', { name: 'ID', exact: true }).click();
  await expect(rankCard).toContainText(
    /selanjutnya, fokus pada bagian Membaca level A1, tempat Anda masih memiliki materi paling banyak untuk diselesaikan/
  );
  await expect(page.getByText(/Saat ini hanya 1 dari 120 materi yang tersedia/)).toContainText(
    'Muat Ulang Pelajaran untuk memeriksa kembali.'
  );
  await page.getByRole('button', { name: 'EN', exact: true }).click();

  await page.setViewportSize({ width: 375, height: 812 });
  const mobileMenu = page.getByRole('button', { name: 'Open navigation menu' });
  await expect(page.locator('.app-desktop-rail')).toBeHidden();
  await mobileMenu.click();
  const mobileDrawer = page.getByRole('dialog', { name: 'Navigation' });
  await expect(mobileDrawer).toBeVisible();
  await expect(mobileDrawer.getByRole('link', { name: 'Dashboard' })).toBeVisible();
  await page.keyboard.press('Escape');
  await expect(mobileDrawer).toBeHidden();
  await expect(mobileMenu).toBeFocused();
  await page.setViewportSize({ width: 1280, height: 960 });

  const desktopMenu = page.getByRole('button', { name: 'Open navigation menu' });
  await expect(desktopMenu).toHaveAttribute('aria-expanded', 'false');
  await desktopMenu.click();
  await expect(page.locator('#desktop-nav')).toBeVisible();
  await expect(page.getByRole('link', { name: 'Dashboard', exact: true })).toBeVisible();
  await expect(page.getByRole('link', { name: 'Dashboard', exact: true })).toHaveAttribute(
    'aria-current',
    'page'
  );
  await page.getByRole('button', { name: 'Close navigation menu' }).click();

  const generator = page.getByRole('region', { name: 'Quick practice generator' });
  await expect(generator).toBeVisible();
  const generatorBox = await generator.boundingBox();
  const catalogBox = await page.locator('#course-catalog').boundingBox();
  expect(generatorBox).not.toBeNull();
  expect(catalogBox).not.toBeNull();
  expect(generatorBox!.y).toBeLessThan(catalogBox!.y);
  const dashboardSideBox = await page.locator('.dashboard-side').boundingBox();
  expect(dashboardSideBox).not.toBeNull();
  expect(catalogBox!.x).toBeLessThan(dashboardSideBox!.x);
  const courseList = page.getByRole('region', { name: 'Scrollable course list' });
  const courseListStyle = await courseList.evaluate((element) => ({
    maxHeight: Number.parseFloat(getComputedStyle(element).maxHeight),
    overflowY: getComputedStyle(element).overflowY,
  }));
  expect(courseListStyle.maxHeight).toBeLessThan(page.viewportSize()!.height);
  expect(courseListStyle.overflowY).toBe('auto');
  await levelFilters.getByRole('button', { name: 'All levels' }).click();
  await expect(page.locator('#course-catalog').getByRole('heading', { level: 3, name: 'A1' })).toBeVisible();
  await levelFilters.getByRole('button', { name: /A2/ }).click();
  await expect(page.locator('#course-catalog').getByText('Reading Labels and Short Forms')).toBeHidden();
  await levelFilters.getByRole('button', { name: /^A1\b/ }).click();
  const sectionFilters = page.getByRole('group', { name: 'Filter courses by section' });
  const sectionFiltersBox = await sectionFilters.boundingBox();
  const courseListBox = await courseList.boundingBox();
  expect(sectionFiltersBox).not.toBeNull();
  expect(courseListBox).not.toBeNull();
  expect(sectionFiltersBox!.y).toBeLessThan(courseListBox!.y);
  await sectionFilters.getByRole('button', { name: /Reading/ }).click();
  await expect(page.locator('#course-catalog').getByText('Reading Labels and Short Forms')).toBeVisible();
  await sectionFilters.getByRole('button', { name: /^All/ }).click();

  await rankCard.getByRole('button', { name: 'Browse Reading at A1' }).click();
  await expect(levelFilters.getByRole('button', { name: /^A1\b/ })).toHaveAttribute(
    'aria-pressed',
    'true'
  );
  await expect(sectionFilters.getByRole('button', { name: /Reading/ })).toHaveAttribute(
    'aria-pressed',
    'true'
  );
  await levelFilters.getByRole('button', { name: 'All levels' }).click();

  await generator.getByLabel('CEFR level').selectOption('A1');
  await generator.getByLabel('Section').selectOption('reading');
  await generator.getByRole('group', { name: 'Format' }).getByRole('button', { name: 'True or false' }).click();
  await generator.getByRole('group', { name: 'Questions' }).getByRole('button', { name: '3' }).click();
  await generator.getByRole('button', { name: 'Generate practice' }).click();
  await expect(generator.getByText('Question 1 of 1')).toBeVisible();
  await expect(generator.getByText(/Does this sentence follow the lesson\?/)).toBeVisible();
  await generator.getByRole('button', { name: 'True', exact: true }).click();
  await expect(generator.getByRole('button', { name: 'View score' })).toBeVisible();
  await captureResponsiveScreenshots(page, 'authenticated-dashboard');

  await page.locator('#course-catalog').getByRole('button', { name: 'Start Lesson' }).click();
  await expect(page.getByRole('heading', { level: 1, name: 'Reading Labels and Short Forms' })).toBeVisible();
  await expect(page.getByRole('heading', { level: 2, name: 'What this lesson covers' })).toBeVisible();
  await expect(page.getByRole('heading', { level: 2, name: 'Reading Labels and Short Forms' })).toBeVisible();
  await expect(page.getByRole('group', { name: /Lesson view/i })).toHaveCount(0);
  await expect(page.getByRole('heading', { level: 2, name: 'Practice exercise' })).toBeVisible();
  await expect(page.getByRole('heading', { name: TEST_QUESTIONS[0].prompt })).toBeVisible();
  await captureResponsiveScreenshots(page, 'authenticated-lesson');

  await page.setViewportSize({ width: 1280, height: 960 });
  await page.locator('#mini-quiz').scrollIntoViewIfNeeded();
  await captureResponsiveScreenshots(page, 'authenticated-quiz');

  for (const question of TEST_QUESTIONS) {
    await page.getByRole('button', { name: question.options[question.correctIndex], exact: true }).click();
    const nextLabel = question === TEST_QUESTIONS.at(-1) ? 'View Score Summary' : 'Next Question';
    await page.getByRole('button', { name: nextLabel }).click();
  }

  await expect(page.getByText('100%', { exact: false }).first()).toBeVisible();
  await expect(page.getByText(/estimated reference for self-learning/i)).toBeVisible();
  await captureResponsiveScreenshots(page, 'authenticated-quiz-summary');

  await page.getByRole('button', { name: 'Back to Dashboard' }).click();
  await page.getByRole('button', { name: 'ID', exact: true }).click();
  await expect(page.getByRole('heading', { name: 'Pembuat latihan otomatis' })).toBeVisible();
  await expect(page.getByText('Membaca Label dan Formulir Singkat').first()).toBeVisible();
  await page.getByRole('button', { name: 'Buat latihan' }).click();
  await expect(page.getByText(/Pertanyaan 1 dari/)).toBeVisible();
});
