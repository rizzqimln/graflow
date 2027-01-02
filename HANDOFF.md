# Graflow Handoff

## Project & Stack
- **Graflow:** Free, UX-first English learning web app across Grammar, Reading, Vocabulary, and Writing sections (Landing -> Auth -> Dashboard -> Lesson -> Mini Quiz -> CEFR/TOEFL reference rank and daily tasks).
- **Curriculum:** 30 modules total: 15 Grammar, 5 Reading, 5 Vocabulary, 5 Writing. Each section includes 2 everyday study-case modules (ordering food, making plans, notices and chat, travel bookings, food and shopping words, appointments and email words, chats and notes, everyday emails). Interface supports English and Indonesian (`EN` / `ID`). In Indonesian mode, course titles, descriptions, explanations, example notes, vocabulary meanings, key points, and quiz prompts/feedback are Indonesian; English example sentences, reading passages, vocabulary terms, grammar tags, and quiz answer options stay English.
- **Stack:** TypeScript, React 19, Vite 6, Tailwind CSS v4, Lucide icons, Supabase (`@supabase/supabase-js`, PostgreSQL + Auth + RLS). CLI `supabase` is in devDependencies.

## Latest Session (Jan 2, 2027)
- **`DESIGN.md` rewritten to version 2.0.** Every token, type size, spacing value, radius, motion value, component rule, shell rule, and breakpoint now matches `src/index.css` and the React primitives. The old HTML sticker-sheet component list was replaced by a code map of real files.
- **Raw white fills replaced with design tokens.** `bg-white/*` in `InlineAlert.tsx`, `AppShell.tsx`, `DashboardPage.tsx`, `LessonPage.tsx`, `LandingPage.tsx`, `CourseRow.tsx`, and `MiniQuiz.tsx` now uses `bg-glass-surface` for fills and `bg-glass-surface-hover` for hover. No raw white/black color classes remain in `src`.
- **Indonesian lesson content added.**
  - `Course` now has a required `slug` field (`src/types/curriculum.ts`, mapped in `src/services/supabaseData.ts`, and set in `proficiency.test.ts`).
  - New files: `src/lib/courseTranslations.ts` (lookup and `localizeCourse` / `localizeCatalogModule` helpers) and `src/lib/idContent/` (`types.ts`, `grammar.ts`, `skills.ts`, `everyday.ts`, `catalog.ts`). Translations are keyed by slug, English section heading, vocabulary term, example sentence, quiz question id, and catalog module number, with English fallback when a key is missing.
  - All 30 modules and all 30 landing catalog entries are translated. A key-alignment check against `supabase/seed.sql` found 0 missing or extra keys.
  - `App.tsx` localizes courses for the Dashboard and Lesson pages; `LandingPage.tsx` localizes the curriculum list, everyday section samples, and the sample lesson card notes/title.
  - Verified live in a signed-in browser with language `ID`: Dashboard titles/descriptions/labels, Lesson 03 material and example notes, and Mini Quiz feedback all show Indonesian. Landing catalog lookup returns Indonesian for `id`, English for `en`, and falls back safely for unknown modules.
- **Remaining question states with English test items are intentional.** Quiz prompts and explanations are Indonesian, but the answer options and the English sentences being judged stay English.
- **Design-system check:** token fills measured in the browser as `rgba(255, 255, 255, 0.86)` and hover `rgba(255, 255, 255, 0.96)`; quiz option hover border `rgba(31, 35, 40, 0.28)`. Landing page was reviewed in a browser screenshot.
- **Last verification (`npm run typecheck && npm test && npm run build`):** `tsc --noEmit` 0 errors, `26/26` tests passing, `vite build` passed (main JS now `~648 kB`, non-blocking chunk warning).
- **Export:** `graflow-export.zip` contains the clean project source for another agent (no `node_modules`, `dist`, `.env`, `.git`, `qa`, `freebuff-sites-build`, or the zip itself). It includes `.env.example`, `AGENTS.md`, `HANDOFF.md`, `DESIGN.md`, `PRD.md`, source, `public`, Supabase SQL, and config files.

## Completed & Verified
- Full UX/accessibility/SEO/relayout pass implemented:
  - Atomic UI primitives added: `Badge`, `InlineAlert`, `SegmentedControl`, `IconButton`, `SectionHeading`, `ProgressBar`; updated `Button`, `Input`, `GlassCard`, `EmptyState`, `Skeleton`, `RankBadge`.
  - Landing, Dashboard, Lesson, Auth, and AppShell relayouted for desktop and `375px` mobile.
  - URL routing added with history, route guards, refresh/deep-link handling, and hash scrolling (`src/lib/router.ts`).
  - SEO metadata, JSON-LD, favicon, dynamic route titles/descriptions/robots/canonical/Open Graph/Twitter updates, plus generated `robots.txt` and `sitemap.xml`.
  - Skip link, visible labels, keyboard focus rings, semantic controls, skeleton loaders, and honest real-data states.
  - Removed fake CourseCard progress and Dashboard fallback counts.
- Latest visual audit fixes applied:
  - SegmentedControl selected options use solid accent fill; inactive options use quiet outlined surfaces.
  - Course cards use plain metadata, status-only badges, compact desktop actions, and accent tone for `In Progress`.
  - Dashboard rank badge no longer stretches; rank score and progress grouped together; Daily Tasks flattened into divided rows; headings standardized to sentence case.
  - Authenticated AppShell width raised to `1240px`; landing stays at `1120px`.
  - Landing curriculum list and scoring table sit on `GlassCard` surfaces; duplicate track header removed.
  - Landing scoring table is mobile-safe at `375px`: no `min-w` on the table, `px-1.5` cell padding on mobile, `whitespace-nowrap` on headers and numeric cells, and profile labels wrap. Browser check at `375px` showed no page or inner table overflow.
  - `DESIGN.md` updated for the segmented-control active state and current token usage.
- Last verification (`npm run typecheck && npm test && npm run build`): `tsc --noEmit` 0 errors, `26/26` tests passing across `11` suites (`proficiency.test.ts`, `router.test.ts`, `courseSections.test.ts`, `i18nHelpers.test.ts`), `vite build` succeeded. Build emits a non-blocking chunk-size warning for the main JS bundle (`~585 kB`).
- **Sections, extra modules, and language support added:**
  - Added `section` field to courses (`grammar`, `reading`, `vocabulary`, `writing`) with legacy rows defaulting to `grammar` in `src/services/supabaseData.ts`.
  - Added 17 modules to `supabase/seed.sql` (9 skill modules plus 8 everyday study-case modules with 5 quiz questions each) on top of the original 13 Grammar modules. Total is now 30 modules: 15 Grammar, 5 Reading, 5 Vocabulary, 5 Writing.
  - Dashboard catalog now shows five section menu cards (All, Grammar, Reading, Vocabulary, Writing), each with an icon and live module count. Every course row and the Next lesson panel also show the matching section icon; shared map lives in `src/components/dashboard/sectionIcons.ts`.
  - Landing page shows four section cards with the same icons, section-aware curriculum filter, and everyday study-case samples derived from modules whose title starts with `Everyday`.
  - `src/lib/curriculumCatalog.ts` holds the 30-module catalog and counts; `src/lib/courseSections.test.ts` checks the 15/5/5/5 split and total 30.
  - Added `supabase/schema.sql` migration for the `section` column on existing projects.
  - Landing page now has a sections overview and section-aware curriculum filter; Dashboard has section and level filters.
  - Lesson content supports optional `passage`, `keyPoints`, and `vocabulary` blocks for non-grammar lessons.
  - Added `src/lib/i18n.tsx` and `LanguageSwitcher`; UI strings, labels, errors, tasks, and page metadata translate between English and Indonesian. Language is stored in `localStorage` as `graflow.language`.
  - Browser checks passed for the landing page and Dashboard at `375px`: no horizontal overflow, all visible controls are at least `44px`, and EN/ID switching works with persisted state. All 60 JSON blocks in `supabase/seed.sql` parse correctly.
- Contrast checks: primary text on accent fill `9.88:1`, secondary text `5.90:1`, control border `3.55:1` (passes non-text contrast).
- No raw hex/rgba or em dashes introduced in touched TSX files.
- Fixed mobile tap targets: `Input`, `IconButton`, and the brand link in `AppShell` now use explicit `44px` heights at mobile widths because the `14px` root font size made Tailwind `h-11` compute to `38.5px`.
- Password recovery: login has a Forgot password link, `/auth?mode=login` and `/auth?mode=forgot` request reset emails, `/auth?mode=reset` handles Supabase recovery sessions with a new password form, and `App` keeps `PASSWORD_RECOVERY` sessions on the reset route. Signup now shows a dedicated Check your email view with the address, steps, resend button, and unconfirmed-login recovery.
- **Live Supabase verified** on `npm run dev` with the hosted project `etuvxfbycvllgkbvikof`:
  - `courses` read returns HTTP 200 with the anon key (grants applied in the live DB).
  - Sign-up works and asks for email confirmation. Login works with a confirmed account and redirects to `/dashboard`.
  - Dashboard loads the real user profile, 13 courses, daily tasks, and rank data.
  - Lesson loads, mini quiz accepts 5 answers, saves the best score, recalculates rank, and completes daily tasks. Dashboard reload shows persisted progress (`1/13 completed`, `5.4/100`, `2/2` tasks done, `Best quiz score 100%`).
  - No browser console errors during the quiz flow.
- **Visual pass:** Real browser checks at `375px`, `768px`, `1280px`, and `1440px` on `/` and `/auth?mode=signup` show no horizontal overflow, no sub-`44px` controls at `375px`, and screenshots were reviewed.
- **Not verified:** authenticated Dashboard/Lesson/quiz pages were checked by browser text and state, not screenshots at each breakpoint. Lighthouse and axe audits were not run.

## Active Constraints
- **Palette (60/30/10):** `#F5F5F5` main canvas, `#8CE329` accent, `#363636` surface. Text: `#1F2328` primary, `#5A5F66` secondary, `#3F6B0A` accent text. Borders use semi-transparent ink (`rgba(31, 35, 40, 0.12 / 0.28 / 0.55)`).
- **Canvas motif:** static `32px` study grid (`.study-grid-bg`), no animation. Design dials: `ENERGY 2 / RHYTHM 2 / MOTION 1`.
- **UI rules:** `DM Sans` (body/UI), `Space Grotesk` (stats/badges); `6px` control radius, `8px` card radius; blur reserved for navigation chrome; compact 4px spacing grid; responsive down to `375px`; `44px` mobile tap targets.
- **Mandatory states:** skeleton loaders only (never circular spinners); actionable empty states with CTA; CEFR/TOEFL must show the estimated-reference disclaimer; best-score rule on quiz retakes.
- **Env/Security:** Client uses only `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` (publishable/anon key, never secret/service_role). RLS enforces `auth.uid()` ownership. Never read or expose `.env`.
- **SEO:** `VITE_SITE_URL` with fallback `https://graflow.app`. No `og:image` asset exists yet.
- **Out of Scope (MVP):** Payments/subscriptions, live tutoring/video, voice/speaking recognition, forums/chat, native mobile apps, official certifications.

## Touched File Map
- `src/App.tsx` - routing, SEO metadata updates, auth/data guards, page composition, Supabase setup banner, localized navigation/meta.
- `src/lib/router.ts` / `src/lib/router.test.ts` - URL parsing/building, route tests.
- `src/lib/i18n.tsx` - English/Indonesian UI copy, language provider, task/profile localization helpers.
- `src/lib/courseTranslations.ts` / `src/lib/idContent/*` - Indonesian course and catalog content lookup, `localizeCourse`, `localizeCatalogModule`.
- `src/lib/site.ts` - site URL constant/helper.
- `src/lib/supabase.ts` - safe client initialization and `supabaseConfigError`.
- `src/lib/proficiency.ts` / `src/lib/proficiency.test.ts` - task completion rules (supports both old “Complete 1 grammar lesson” and new “Complete 1 English lesson” titles).
- `src/components/layout/AppShell.tsx` - responsive header/nav, mobile menu, language switcher, legal dialog, dynamic shell width, footer.
- `src/components/ui/LanguageSwitcher.tsx` - compact EN/ID language control.
- `src/types/curriculum.ts` / `src/types/database.ts` - `CourseSection`, optional lesson blocks, `section` row type.
- `src/components/dashboard/CourseRow.tsx` / `src/components/dashboard/sectionIcons.ts` - catalogue row with section icon, status badge, metadata, best score bar, and action button; shared section icon map.
- `src/components/dashboard/TaskWidget.tsx` - flattened task rows, reminder controls.
- `src/components/ui/*` - shared primitives listed above; `Button`, `Input`, `GlassCard`, `EmptyState`, `Skeleton`, `RankBadge` updated.
- `src/pages/LandingPage.tsx` - landing layout, preview card, icon section cards, everyday samples, section-aware curriculum/scoring sections on `GlassCard` surfaces, mobile-safe scoring table, CTA.
- `src/pages/DashboardPage.tsx` - next-lesson focus panel, daily tasks, rank band, icon section cards, level filter, grouped course list, loading/empty/error states.
- `src/services/supabaseData.ts` - course data mapping with section fallback and user progress persistence.
- `src/lib/curriculumCatalog.ts` / `src/lib/courseSections.test.ts` - landing catalog, section counts, and count tests (15/5/5/5, total 30).
- `supabase/schema.sql` / `supabase/seed.sql` - section column migration and 30 modules (13 original Grammar, 9 Reading/Vocabulary/Writing, 8 everyday study-case modules at sort order 23-30).
- `src/pages/LessonPage.tsx`, `src/pages/AuthPage.tsx`, `src/components/quiz/MiniQuiz.tsx` - lesson/auth/quiz updates.
- `src/index.css` - semantic tokens, static grid, component classes, focus/reduced-motion rules.
- `src/data/mockCurriculum.ts` - deleted and unreferenced.
- `index.html`, `vite.config.ts`, `public/` - SEO base metadata, favicon, generated `robots.txt` and `sitemap.xml`.
- `DESIGN.md` - visual direction, tokens, primitives, accessibility, honesty rules.
- `.env.example` - documents `VITE_SITE_URL`.
- `package.json` / `package-lock.json` - test script and `supabase` CLI devDependency.

## Active Bugs / Decisions
- **Resolved:** Hosted Supabase project (`etuvxfbycvllgkbvikof`) grant blocker is fixed. The grants in `supabase/schema.sql` are applied in the live DB, and live courses read, auth, Dashboard, and quiz writes all work.
- **CLI status:** `npx supabase` is installed but still unauthenticated (`AccessTokenRequiredError`); user must run `npx supabase login` and `npx supabase link --project-ref etuvxfbycvllgkbvikof` before CLI operations.
- **Decision:** Do NOT install `@supabase/server`; Graflow is a client-side Vite SPA using `@supabase/supabase-js` + RLS.
- **Working tree:** Changes are uncommitted. Preserve existing edits and do not reset unrelated files.
- **Remaining items:**
  - **Live SQL setup step (confirmed still pending on Jan 2, 2027 via anon REST check):** The hosted DB still has only the original 13 courses and no `section` column. Run `supabase/schema.sql` then `supabase/seed.sql` in the Supabase SQL Editor to load all 30 modules, the sections, and the 8 everyday study-case modules. Until then, the live app shows 13 Grammar modules; the app falls back to `grammar` for rows without a section. Reading/Vocabulary/Writing counters stay 0 until then. The Indonesian translations for all 30 modules are already in the app and will apply as soon as the seed is loaded.
  - Production `VITE_SITE_URL` value not provided (fallback `https://graflow.app` is used).
  - Supabase Auth Redirect URLs: add `<origin>/auth?mode=login` and `<origin>/auth?mode=reset` in the Supabase dashboard so confirmation and reset emails return to Graflow. If the redirect is not allowlisted, Supabase falls back to the Site URL; `PASSWORD_RECOVERY` still moves the session to the reset route.
  - Supabase CLI is not authenticated; run `npx supabase login` and link the project for CLI operations.
  - Main JS chunk exceeds the `500 kB` warning threshold (`~585 kB`, non-blocking); consider code splitting.
  - No real `og:image` asset.
  - Private SPA routes rely on client-side `noindex` updates (no server-side `X-Robots-Tag`).
  - New Reading/Vocabulary/Writing and everyday modules were not viewed live until the SQL setup step is run.

## Next Single Task
- Run `supabase/schema.sql` then `supabase/seed.sql` in the Supabase SQL Editor, then verify the live Reading, Vocabulary, and Writing lessons, section filters, and quiz score writes. After that, address the remaining items as requested: set production `VITE_SITE_URL`, authenticate/link the Supabase CLI if needed, and reduce the main JS chunk size if desired.
