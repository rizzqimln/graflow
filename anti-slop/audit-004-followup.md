# Audit Follow-Up 004 — Jan 2, 2027

> **Historical snapshot:** This follow-up records resolved findings and remaining context at the time it was written. The dashboard navigation changed afterward; see [HANDOFF.md](../HANDOFF.md) for current behavior and verification.

## Resolved Findings

- Audit 002 #2: Static HTML and React-managed EN/ID landing metadata consistently describe 30 free modules across Grammar, Reading, Vocabulary, and Writing.
- Audit 002 #3: Added a 1200×630 social card and configured Open Graph and Twitter image metadata.
- Audit 002 #4: Documented why Graflow uses Lucide's consistent stroke style and named tree-shakeable imports.
- Audit 002 #5: Removed the redundant section-description ternary and empty `formatCopy` argument.
- Audit 002 #6: Updated the legal-dialog description to match its flat translucent scrim.
- Audit 002 #7: Corrected `Pararel` to `Paralel` in the Indonesian landing and catalog copy.
- Audit 002 #8: Replaced component-rule color literals with named CSS theme tokens and named shadow recipes.
- Audit 002 #9: Added fixture-authenticated Dashboard, Lesson, Quiz, and score-summary browser checks. Axe ran at 375px, 768px, 1280px, and 1440px for each state with 0 reported violations. The run saved 16 screenshots in `anti-slop/screenshots/`.
- Audit 003 #5: Replaced the inline font-link `onload` handler with a standard stylesheet link.
- Optional bundle polish: Lazy-loaded route pages and split React, Supabase, and Lucide chunks. The largest JavaScript chunk is 232.82 kB; Vite no longer warns about chunk size.

## Verification

- `npm run typecheck`: passed, 0 errors.
- `npm test`: passed, 26/26 cases across 4 test files.
- `npm run build`: passed; 13 JavaScript chunks, largest 232.82 kB, no chunk warning.
- `npm run test:e2e`: passed, 6/6 Playwright tests.
- Lighthouse on the Vite development server: Performance 74, Accessibility 100, Best Practices 100, SEO 92. Metrics: FCP 1.4s, LCP 22.2s, TBT 80ms, CLS 0.039. The SEO result includes the dev server's invalid `robots.txt` response; Vite emits `robots.txt` during a production build. The Lighthouse run was not against a production deployment.

## Remaining Context

- `VITE_SITE_URL` still uses its `https://graflow.app` fallback because the production origin is not set in this workspace.
- The current authenticated Playwright fixtures use local Supabase responses. A live signed-in browser pass for the new Reading, Vocabulary, and Writing modules remains separate work.
- Private SPA routes use client-side `noindex`; no server-side `X-Robots-Tag` is configured.
