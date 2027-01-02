# antislop Audit 003 Follow-Up — 2027-01-02

> **Historical snapshot:** This follow-up records the resolution state at the time it was written. For current implementation and verification, see [HANDOFF.md](../HANDOFF.md).

Approved items: **#1, #2, #3, #4** (Finding #5 left untouched).

## Resolved

1. **[HIGH] Unstyled static HTML fallback inside `<div id="root">` — `R-27` / `R-35` — FIXED**
   - Emptied `<div id="root"></div>` in `index.html` and moved concise, accurate 30-module fallback copy into `<noscript>`.
   - Added minimal critical inline styles for the `#F5F5F5` canvas and `#1F2328` text in `<head>`.

2. **[HIGH] CSS imported only via JS in `src/main.tsx` — `R-40` / `R-27` — FIXED**
   - Moved `src/index.css` to `<link rel="stylesheet" href="/src/index.css" />` in `index.html` and removed the duplicate JS import from `src/main.tsx`.
   - Verified Vite bundles it cleanly into `dist/assets/index-B4C4cKRS.css`.

3. **[MEDIUM] No React ErrorBoundary around `<App />` — `R-27` — FIXED**
   - Added `src/components/ui/ErrorBoundary.tsx` using `DESIGN.md` tokens (`study-grid-bg`, `glass-card`, `btn-glass-primary`, `btn-glass-default`, `44px` mobile tap targets, no spinners, no em dashes) with working **Reload Page** and **Return Home** actions.
   - Wrapped `<App />` inside `<ErrorBoundary>` in `src/main.tsx`.

4. **[MEDIUM] `src/lib/i18n.tsx` broke Vite Fast Refresh — `R-31` — FIXED**
   - Extracted `LanguageContext` and `useLanguage` into `src/lib/i18nContext.ts`.
   - Removed helper re-exports from `src/lib/i18n.tsx` so it exports only `LanguageProvider` (plus type exports `Language` and `CopyType`).
   - Updated the 11 consumer imports cleanly to use `i18nContext` and `i18nHelpers`.

## Verification

- `npm run typecheck`: 0 errors
- `npm test`: `26/26` tests passed across `11` suites
- `npm run build`: succeeded (`dist/index.html` `3.34 kB`, `dist/assets/index-B4C4cKRS.css` `36.57 kB`, `dist/assets/index-D3C_Xink.js` `650.80 kB`)
- Live dev server check: `http://localhost:5173/` serves `<link rel="stylesheet" href="/src/index.css" />` and `<div id="root"></div>`.

## Remaining (Not Approved / Untouched)

- Finding **#5** (inline `onload` font preload in `index.html`) remains open.
