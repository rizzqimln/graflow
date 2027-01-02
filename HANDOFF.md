# Graflow Handoff

**Last updated:** Jan 2, 2027
**Current source of truth:** this file for session status; `PRD.md` for product requirements; `DESIGN.md` for UI rules. Audit reports in `anti-slop/` are historical snapshots and may describe superseded states.

## Current State

- Graflow is a responsive English learning web app with Grammar, Reading, Vocabulary, and Writing sections. The UI supports English and Indonesian.
- Stack: React 19, TypeScript, Vite 6, Tailwind CSS v4, Lucide icons, Supabase Auth/Postgres/RLS.
- Curriculum source and linked production database contain **120 materials**: 20 at each CEFR level A1–C2, 30 in each section, and five in each CEFR/section pair. A read-only production SQL audit (Jan 2, 2027) confirmed 120 distinct slugs and sort orders, 0 missing titles/descriptions/content bodies, 0 quizzes under 5 questions, 0 malformed quiz questions, and 0 weight/band mismatches. All 5 original Reading lessons (`read-1`, `read-2`, `read-3`, `reading-everyday-1`, `reading-everyday-2`) carry `passage` and `keyPoints` without `examples`, and all 3 original Vocabulary lessons (`vocab-1`, `vocabulary-everyday-1`, `vocabulary-everyday-2`) carry `vocabulary` in section 1 and `examples` in section 2.
- Authorized signed-in production browser session was **not available** in this environment, so live browser-level Dashboard → Lesson → Quiz progress persistence checks against production Auth were not executed (no credentials sought or invented).
- Email/password authentication, password reset, dashboard, lessons, mini quizzes, progress, daily tasks, and estimated CEFR/TOEFL reference scores are implemented. Google OAuth and optional placement assessment are not implemented.
- The working tree already has uncommitted work. Preserve it; do not reset or clean unrelated files.

## Latest UI Behavior

- **Floating rounded navigation bar (`src/components/layout/AppShell.tsx`, `src/index.css`):** Both guest pages (Landing/Auth) and signed-in pages (Dashboard/Lesson) share a floating rounded `.floating-nav-bar` (`14px` radius, `border-strong`, subtle elevation shadow, translucent `bg-bg-main` with `backdrop-filter: blur(12px)`) anchored at the top of the viewport.
- **Desktop width alignment (`src/components/layout/AppShell.tsx`, `src/pages/LandingPage.tsx`):** Guest header, main content, and footer now use `max-w-[1440px]` to match the signed-in dashboard and eliminate oversized desktop side margins on the landing page.
- **Structured linear learning flow (`src/lib/lessonGuide.ts`, `src/pages/LessonPage.tsx`, `src/lib/i18n.tsx`):** Removed the `1. Lesson Material` / `2. Mini Quiz` tab toggle from the top of lessons. Every lesson now flows top-to-bottom: **What this lesson covers** (CEFR- and section-aware overview, *Why it matters*, and *What to check*), reading sections with a 3-step *How to read and apply it* guide for concise DB entries (hiding duplicated summary bullets/notes), and **Practice exercise** (`MiniQuiz`) directly below. Both English and Indonesian copy are aligned. The sticky desktop outline links to Overview, each section, and Exercise (`#mini-quiz`).
- **Critique fixes (`src/components/layout/AppShell.tsx`, `src/pages/DashboardPage.tsx`, `src/components/dashboard/StudyProgressCard.tsx`, `src/index.css`, `DESIGN.md`):** Moved the desktop rail toggle directly into the top of the compact `h-fit` left rail (`aria-controls="desktop-nav"`), leaving the top-right `Menu` button strictly for mobile/tablet (`lg:hidden`, `aria-controls="mobile-nav"`). Moved `#course-catalog` before `.dashboard-side` in the DOM so desktop keyboard Tab order matches visual reading order (Left → Right), and added independent scrolling (`max-height: calc(100dvh - 96px); overflow-y: auto; overscroll-behavior: contain;`) on `.dashboard-side`. On first run (`0` earned milestones), `StudyProgressCard` shows the 2 next reachable milestones (`First step` and `Daily habit`) at full WCAG AA contrast (removed `opacity-75`) with a localized toggle to reveal all 6. Updated `DESIGN.md` to document the floating rounded header (`14px` radius, `56px` height) and compact left rail.
- **Dashboard spacing & alignment polish (`src/index.css`, `src/pages/DashboardPage.tsx`, `src/components/dashboard/QuestionGeneratorPrototype.tsx`, `src/components/dashboard/TaskWidget.tsx`):** Unified desktop control heights to `38px` across the Quick practice generator preference row, the catalog search/status row, and the Daily reminder toggle/time input row. Standardized spotlight and generator card padding to `p-[18px]`, unified `.dashboard-spotlight` and `.dashboard-workspace` column gaps to `20px`, added `padding-top: 68px` on desktop `.dashboard-side` so **Daily tasks** aligns flush with the top edge of the catalog notice/controls, set uniform `min-h-[84px]` across all 7 CEFR cards, and stacked the **Estimated English rank** profile/weighted-score text left-aligned below `xl` for clean tablet spacing.
- Honest gamification (`src/lib/gamification.ts`, `src/components/dashboard/StudyProgressCard.tsx`, `src/components/dashboard/CourseRow.tsx`, `src/pages/LessonPage.tsx`, `src/components/quiz/MiniQuiz.tsx`): computes real Study XP (`round(50 × W) + round(score × 0.5 × W)` per completed module + `20 XP` per completed daily task), Study Level (`200 XP`/level), consecutive day streaks, 6 real milestones with non-color-only `Earned` / `Locked · progress/target` labels, per-lesson XP rewards in the catalog and lesson header, smooth scroll into the quiz on start, `1–4` / `Enter` quiz keyboard shortcuts, and live in-quiz answer combos (`2+ in a row`) with XP summary. Requires no production Supabase schema changes.
- CEFR and icon-led section filters use orphan-free responsive grids with matching loading skeletons. The catalog opens on All levels, and each CEFR card pairs its code with a plain-language proficiency description. The signed-in main shell caps at `max-w-[1440px]` for desktop readability.
- The estimated rank card explains that saved best quiz scores are weighted by lesson difficulty, then recommends the nearest available CEFR level and its section with the most unfinished loaded lessons. Its button filters the catalog to that level and section; the separate Next lesson action still opens a single lesson.
- Incomplete-catalog and empty states use learner-facing copy with a retry or catalog-filter path. Dashboard copy no longer asks learners to run Supabase setup files.
- Auth errors map common Supabase failure categories to localized recovery copy instead of showing provider messages directly.

## Latest Verification

After tightening dashboard card spacing and alignment on Jan 2, 2027:

- `npm run typecheck`: passed, 0 TypeScript errors.
- `npm test`: passed, 32/32 tests across 14 suites.
- `npm run build`: passed (1,666 modules).
- `npm run test:e2e`: passed, 6/6 Playwright tests (0 axe violations, 0 horizontal overflow at 375, 768, 1280, and 1440px).
- Visually inspected `dashboard-default-1440.png`, `dashboard-default-1280.png`, and `dashboard-default-768.png` under `anti-slop/screenshots/`.

## Product and Data Rules

- Keep 20 materials at each CEFR level and five materials in every section/level pair. Source curriculum is in `src/lib/curriculumCatalog.ts` and `src/lib/curriculumExpansion.json`; the reproducible seed generator is `scripts/generate-curriculum-seed.mjs`.
- Each lesson has structured content and at least five quiz questions. Indonesian lesson localization is keyed to curriculum slugs under `src/lib/idContent/`; English examples, terms, and answer options remain in English as study material.
- Quiz retakes only replace a stored best score when the new result is higher. CEFR and TOEFL values are estimates for self-learning, never official certifications; display the disclaimer anywhere they appear.
- Keep generated practice drafts local. Do not persist them or mutate `quiz_data`.
- Client-side Supabase config uses only `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`. RLS protects user-owned records. Never read or expose `.env` or service-role credentials.

## Developer Database Setup

- For a local development project, apply `supabase/schema.sql`, then `supabase/seed.sql`, to the intended development database. After editing the curriculum source, regenerate the seed with `node scripts/generate-curriculum-seed.mjs` and review the generated SQL before applying it.
- Database setup is a developer task. Dashboard recovery stays learner-facing and does not apply schema or seed changes to production.

## Next Agent: Suggested First Task

1. Review `AGENTS.md`, `PRD.md`, and `DESIGN.md`, then inspect the current diff before editing.
2. If continuing product QA, do a signed-in browser pass against the live 120-material catalog, especially Reading, Vocabulary, Writing, and all six CEFR filters. Previous automated E2E uses local Supabase fixtures; the aggregate production check confirms data counts, not every live signed-in interaction.
3. Do not apply production schema/seed changes as part of that QA. The live 120-material data was already applied and verified.
4. The production site origin is still not configured in this workspace; `VITE_SITE_URL` falls back to `https://graflow.app`. Supabase Auth redirect allowlists also need the real deployment origin configured when known. Do not read `.env`; make environment changes only through the intended deployment/Supabase settings workflow.
5. Private SPA routes currently use client-side `noindex`; there is no server-side `X-Robots-Tag` configured.

## Workspace Safety and Verification

- Do not read, print, copy, or commit `.env`. Do not read or modify generated output in `dist/`, `supabase/.temp/`, `test-results/`, or `playwright-report/`.
- Preserve pre-existing changes. Do not deploy, alter production data, or perform other external writes unless explicitly requested.
- For application-code changes, run `npm run typecheck`, `npm test`, `npm run build`, and `npm run test:e2e`; report exact results. For documentation-only edits, run `git diff --check` unless the user asks for the full suite.
- Audit reports `anti-slop/audit-001-2027-01-02.md` through `audit-004-followup.md` are kept as historical records. Check their status notes and this handoff before treating an old finding as open.

## Key Files

- `src/components/layout/AppShell.tsx` — responsive signed-in rail/drawer, language control, legal dialog, footer.
- `src/pages/DashboardPage.tsx` — CEFR/section filtering, grouped and independently scrollable catalog, dashboard tools.
- `src/components/dashboard/QuestionGeneratorPrototype.tsx` — editable local question draft prototype.
- `src/components/dashboard/sectionIcons.ts` — shared section icon map.
- `src/lib/curriculumCatalog.ts`, `src/lib/curriculumExpansion.json`, `supabase/seed.sql` — source curriculum and seed data.
- `src/lib/i18n.tsx`, `src/lib/idContent/` — UI strings and Indonesian lesson content.
- `src/index.css` — tokens, component classes, responsive layout rules.
- `e2e/graflow.spec.ts`, `playwright.config.ts` — browser flows, accessibility checks, responsive screenshots.
