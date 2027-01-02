# Design System Specification — Graflow

**Project Name:** Graflow  
**Document Version:** 2.1
**Status:** Active
**Target:** Responsive Web Application (Desktop-first compact layout, scaling down to `375px` mobile)

> **Source of truth for code:** `src/index.css` (`@theme` tokens and component classes). This document explains those tokens and how to use them. If the two disagree, fix this document to match the code or change both in the same commit.

---

## 1. Visual Direction & Principles

Graflow’s interface is designed to make grammar and English study feel calm, modern, and frictionless. It removes visual clutter so learners can focus on sentence structure and active recall.

* **Style:** Minimalist light-mode canvas with **minor glassmorphism** — translucent card fills, crisp semi-transparent hairlines, and blur reserved for navigation chrome only.
* **Canvas Motif (Static Study Grid):** The `#F5F5F5` canvas carries a static `32px` graph-paper grid drawn in `rgba(31, 35, 40, 0.055)` (`.study-grid-bg`). **Reason:** Graflow is a worksheet and drill product; the grid reads as a study desk and never animates. It is the app's one texture, applied to the shell only, never behind cards or inside cards.
* **Design Dials:** `ENERGY 2 / RHYTHM 2 / MOTION 1` — calm, focused study workspace. Motion is limited to short hover/focus transitions and the skeleton shimmer while content loads. Backgrounds and the study grid never animate.
* **Density:** **Compact.** Built for desktop productivity — more lesson content, quiz options, and dashboard metrics above the fold — and stacks cleanly down to `375px`.
* **Readability:** High contrast for grammar examples and explanations. Accent color marks only active state, progress, and correct/incorrect feedback. It is not used as decoration.
* **Language:** Interface supports English and Indonesian (`EN` / `ID`). Every new UI string must exist in both `src/lib/i18n.tsx` copies. Lesson content is localized in `src/lib/idContent/`: when `ID` is active, course titles, descriptions, section headings, explanations, example notes, vocabulary meanings, key points, and quiz prompts/feedback show Indonesian. English example sentences, reading passages, vocabulary terms, grammar tags, and quiz answer options stay in English because they are the material being studied.

---

## 2. Color Tokens

The palette follows a **60 / 30 / 10** visual hierarchy plus translucent card surfaces and semantic quiz colors. Tokens live in `src/index.css` (`@theme` for Tailwind classes, `:root` for CSS). Components use token classes and CSS variables, never raw hex or rgba values.

### Core Brand & Surface Tokens

| Token Name | Tailwind class | Role / Ratio | Hex / Value | Usage |
| :--- | :--- | :--- | :--- | :--- |
| `--color-bg-main` | `bg-bg-main` | **Main (60%)** | `#F5F5F5` | App canvas, page background |
| `--color-accent-secondary` | `text-accent-secondary` | **Secondary (30%)** | `#8CE329` | Active buttons, progress bars, CEFR/TOEFL badges, active nav marks |
| `--color-surface-third` | `bg-surface-third` | **Third (10%)** | `#363636` | Default buttons, dark panels (Next lesson panel), elevated controls |
| `--color-accent-text` | `text-accent-text` | Accent text | `#3F6B0A` | Small accent text, tinted chips, focus outlines |

### Glass & Action Surfaces

| Token Name | Tailwind class | Value | Usage |
| :--- | :--- | :--- | :--- |
| `--color-glass-surface` | `bg-glass-surface` | `rgba(255, 255, 255, 0.86)` | Cards, modals, quiz containers. Translucent fill **without** blur |
| `--color-glass-surface-hover` | `bg-glass-surface-hover` | `rgba(255, 255, 255, 0.96)` | Interactive card hover fill |
| `--color-glass-accent` | `bg-glass-accent` | `rgba(140, 227, 41, 0.20)` | Rank badge, active nav item tint |
| `--color-accent-action` | `bg-accent-action` | `#8CE329` | Primary CTA fill with `#1F2328` text (9.88:1 WCAG AA) |
| `--color-accent-action-hover` | `bg-accent-action-hover` | `#7CCF1E` | Primary CTA hover with `#1F2328` text (8.13:1 WCAG AA) |

**Blur dose cap:** `backdrop-filter: blur(12px)` appears on the sticky header only. Cards and side panels use flat translucent or solid surfaces.

### Typography & Border Tokens

| Token Name | Tailwind class | Value | Usage |
| :--- | :--- | :--- | :--- |
| `--color-text-primary` | `text-text-primary` | `#1F2328` | Headings, primary lesson text, active labels |
| `--color-text-secondary` | `text-text-secondary` | `#5A5F66` | Descriptions, metadata, inactive nav items |
| `--color-text-muted` | `text-text-muted` | `#5A5F66` | Placeholders, helper text (meets WCAG AA on light surfaces) |
| `--color-text-inverse` | `text-text-inverse` | `#F5F5F5` | Text on `#363636` surfaces and dark panels |
| `--color-border-subtle` | `border-border-subtle` | `rgba(31, 35, 40, 0.12)` | Default card, divider, table row borders |
| `--color-border-strong` | `border-border-strong` | `rgba(31, 35, 40, 0.28)` | Hover borders, active nav item, modal outline |
| `--color-border-control` | `border-border-control` | `rgba(31, 35, 40, 0.55)` | Resting form control borders (non-text contrast 3.55:1) |
| `--color-status-incorrect-text` | `text-status-incorrect-text` | `#B91C1C` | Error text on light surfaces (borders/icons keep `#DC2626`) |

### Semantic Tokens (Quizzes & Validation)

| Token Name | Tailwind class | Value | Usage |
| :--- | :--- | :--- | :--- |
| `--color-status-correct` | `text-status-correct` | `#166534` | Correct quiz answers, completed tasks |
| `--color-status-incorrect` | `text-status-incorrect` | `#DC2626` | Incorrect quiz answers, invalid control borders |
| `--color-status-warning` | `text-status-warning` | `#92400E` | Streaks at risk, placement hints |

Tones for `Badge` / `InlineAlert` use these values at low alpha: border at `/40`, fill at `/10` (accent chip: border `accent-text/30`, fill `accent-action/20`).

Component variants use named `@theme` colors for inverse borders and hover fills, input surfaces, focus rings, study-grid lines, skeletons, the dialog scrim, and shadow colors. CSS shadow recipes are named `--shadow-card`, `--shadow-card-hover`, `--shadow-dialog`, and `--shadow-accent-action` in `:root`. Component classes reference these tokens instead of embedding color literals.

---

## 3. Typography

### Font Families
* **Sans (UI & reading):** `DM Sans` (`--font-sans`). Clean and legible for short lessons and controls.
* **Technical accent:** `Space Grotesk` (`--font-mono`). Used only for numbers and tags: CEFR/TOEFL, scores, percentages, module counts, quiz question numbers, vocabulary terms. It is never used for headings or body copy.

### Type Scale (as implemented)

Root font size is `16px`; body default is `14px`.

| Role | Size / Line height | Weight | Usage |
| :--- | :--- | :--- | :--- |
| **Landing H1** | `34px` → `42px` from `sm` (`1.08`, tight tracking) | `700` | Landing hero headline only |
| **Page H2** | `24px` (`1.25`, tight tracking) | `600` | Auth headline, top-level page titles |
| **Section heading** | `22px` (`1.3`, tight tracking) | `600` | `SectionHeading` titles |
| **Subheading / H3** | `16px` (`1.4`) | `600` | Card titles, quiz question prompts, modal title |
| **Body** | `14px` (`1.55`) | `400` | Lesson reading material, explanations |
| **Body small** | `13px` (`1.45`) | `400` | Card descriptions, helper text, buttons |
| **Caption / Label** | `12px` (`1.35`) | `500` | Timestamps, disclaimers, form labels, nav metadata |
| **Stat / Badge** | `12px–24px` (`1.0–1.1`) | `600` | CEFR rank, TOEFL range, quiz scores, counts (`Space Grotesk`) |

Type is not fluid beyond the landing H1 step. For a new heading not in this table, reuse the nearest role instead of adding a size.

---

## 4. Spacing, Shape & Motion

### Spacing Grid (`4px` base unit)

Defined in `@theme` as `--spacing-micro: 4px`, `--spacing-tight: 8px`, `--spacing-standard: 18px`, `--spacing-section: 24px`.

* **Micro (`4px`):** icon-to-label gaps, inline badge padding.
* **Tight (`8px`):** related list items, compact button groups, label-to-input spacing.
* **Standard (`18px`):** internal card padding (`GlassCard` uses `p-[18px]`), standard element spacing.
* **Section gap (`24px`):** separation between page sections and dashboard widgets (`gap-6`).
* **Dense rows:** course rows and skeleton cards use `16px` (`p-4`) padding because they are rows, not cards.

### Border Radius
* **Controls (buttons, inputs, badges, chips, progress bar):** `6px` (`rounded-[6px]`).
* **Cards, modals, quiz containers, icon tiles:** `8px` (`rounded-[8px]`).
* **No pill shapes** except small inline badges where width is tiny. Do not add other radii.
* Tokens in `@theme`: `--radius-control: 6px`, `--radius-card: 8px`.

### Borders, Shadow & Surface Recipe
Borders use semi-transparent ink so edges stay visible on `#F5F5F5`. Cards sit flat with a `0 1px 2px rgba(31, 35, 40, 0.04)` hairline shadow. Interactive cards lift to `0 4px 12px rgba(31, 35, 40, 0.07)` on hover. Dialogs use `0 12px 32px rgba(31, 35, 40, 0.18)`. No other shadows.

```css
/* Static study-grid canvas (shell only) */
.study-grid-bg {
  background-color: #F5F5F5;
  background-image:
    linear-gradient(to right, rgba(31, 35, 40, 0.055) 1px, transparent 1px),
    linear-gradient(to bottom, rgba(31, 35, 40, 0.055) 1px, transparent 1px);
  background-size: 32px 32px;
}

/* Translucent card: no backdrop-filter */
.glass-card {
  background: var(--glass-surface);
  border: 1px solid var(--border-subtle);
  border-radius: 8px;
  box-shadow: 0 1px 2px rgba(31, 35, 40, 0.04);
}
```

### Motion

All state transitions use `--ease-smooth: cubic-bezier(0.22, 1, 0.36, 1)`.

| Motion | Duration | Usage |
| :--- | :--- | :--- |
| Control hover / color | `150–200ms` | Buttons, links, cards, inputs |
| Input focus ring | `150ms` | Border color and ring |
| Skeleton shimmer | `1.6s` ease-in-out loop | Only while content loads; disabled under reduced motion |

No other looping animation exists. Under `prefers-reduced-motion: reduce`, all animations and transitions collapse to `0.01ms`, iteration count is `1`, and smooth scrolling is off.

---

## 5. Component Rules & States

### Atomic Primitives (`src/components/ui/`)

Pages compose these primitives. Do not write one-off buttons, chips, alerts, filters, or headings.

| Primitive | File | Rules |
| :--- | :--- | :--- |
| `Button` / `ButtonLink` | `Button.tsx` | Variants `default`, `primary`, `active`, `inverse`. `min-height` `44px` mobile, `34px` from `md`. Padding `px-3.5 py-2`, `13px` medium text, `6px` radius. |
| `IconButton` | `IconButton.tsx` | Icon-only; requires `label` (`aria-label`). `44px × 44px` mobile, `34px × 34px` from `md`. |
| `SegmentedControl` | `SegmentedControl.tsx` | Single-choice filter. Native buttons with `aria-pressed` inside a labelled `role="group"`. Selected uses solid accent; unselected uses outlined translucent surface. `size="compact"` for dense toolbars. Never use partial `role="tab"` markup. |
| `LanguageSwitcher` | `LanguageSwitcher.tsx` | EN / ID buttons, same selected/unselected treatment as `SegmentedControl`. Shows a `Languages` icon and `aria-label` from i18n. Persists in `localStorage` as `graflow.language`. |
| `Badge` | `Badge.tsx` | Tones `neutral`, `accent`, `success`, `warning`, `danger`. `mono` flag for numbers/tags. `6px` radius. Use for status and metadata only, never decoration. |
| `InlineAlert` | `InlineAlert.tsx` | Inline feedback banner. Tones `error`, `warning`, `success`, `info`. `role="alert"` for errors, `role="status"` for non-blocking messages. |
| `Input` | `Input.tsx` | Visible label, helper/error linked by `aria-describedby`, `aria-invalid` on error, `16px` text on mobile, `13px` from `md`. |
| `GlassCard` | `GlassCard.tsx` | Translucent card. `interactive` adds hover lift; `noPadding` for tables/lists. Always `min-w-0`. |
| `Skeleton` / `SkeletonCard` | `Skeleton.tsx` | Layout-matching loaders. `role="status"` and a screen-reader "Loading" label on cards. |
| `EmptyState` | `EmptyState.tsx` | Icon tile, title, 1–2 sentence explanation, direct CTA. `headingLevel` (`h2`/`h3`), `plain` when it sits inside another card (no nested boxes). |
| `ProgressBar` | `ProgressBar.tsx` | Real value only (`0–100`). Uses `role="progressbar"` with `aria-valuenow`. Accent fill on `text-primary/10` track, `6px` radius. |
| `RankBadge` | `RankBadge.tsx` | CEFR + TOEFL range in `Space Grotesk`. `compact` for the header nav. Always `w-fit`, never stretch. |
| `SectionHeading` | `SectionHeading.tsx` | Title (`h2` / `h3`), optional description, optional `eyebrow` (mono, accent text, short — not a duplicate of the title), optional action slot aligned right from `lg`. |

### Shell & Navigation (`src/components/layout/AppShell.tsx`)
* **Widths:** `max-w-[1440px]` for both guest pages (landing, auth) and signed-in pages (dashboard, lesson) so the desktop canvas feels cohesive without oversized side margins. `LessonPage` inner content caps at `1072px` with a `232px` sticky outline sidebar from `lg`.
* **Floating rounded header:** `56px` tall `.floating-nav-bar` (`14px` radius, `border-strong`, subtle elevation shadow, translucent `bg-bg-main` with `backdrop-filter: blur(12px)`) anchored at the top of the viewport for both guest and signed-in pages.
* **Nav item states:** active item uses `bg-glass-accent`, `border-border-strong`, semibold text, and `aria-current` (`page` or `location` for hash links). Inactive uses `nav-link-quiet`.
* **Signed-in rail:** sticky to the left below the floating header (`top-[80px]`, `h-fit`, `max-h-[calc(100dvh-96px)]`), rounded at `8px`, and flat. It holds its own expand/collapse toggle (`PanelLeftOpen` / `PanelLeftClose`) at the top (`aria-controls="desktop-nav"`). It starts collapsed at `76px` wide with labelled icons; expanding widens it to `232px` for visible Dashboard, Courses, language, rank, and Logout labels. The active destination keeps its border and accent fill in both widths.
* **Mobile navigation:** a `Menu` button (`lg:hidden`) with a visible label, `aria-expanded`, and `aria-controls="mobile-nav"`. A native modal drawer enters from the left, uses a flat scrim, and closes on `Escape` with focus returned to the trigger. Rows are full-width and at least `44px` tall.
* **Legal dialog:** native `<dialog>` (`legal-dialog` class) with a flat translucent scrim, `460px` max width, `8px` radius, Escape and backdrop-click close, focus returned to the trigger button.
* **Footer:** tagline, estimated-score disclaimer, Privacy and Terms buttons that open the dialog.

### Surface Patterns
* **Section icons:** Grammar, Reading, Vocabulary, and Writing each use one icon (`BookOpen`, `FileText`, `Languages`, or `PenLine`) from `src/components/dashboard/sectionIcons.ts`. The landing section cards, dashboard section menu, course rows, and Next lesson panel all read this map. Graflow uses Lucide because its consistent, restrained stroke style suits the compact UI, while named React imports keep the icon set tree-shakeable. Icons use `strokeWidth={1.75}` and are `aria-hidden` beside a visible label.
* **Dashboard curriculum structure:** mobile (`< 640px`) and tablet (`640px–1023px`) place **Next lesson** and **Daily tasks** first (side-by-side in 2 columns from `768px`), followed by **Estimated English rank**, **Study momentum**, **Course catalog**, and the optional **Question generator prototype** so DOM, visual, and keyboard tab order match natively. On desktop (`≥ 1024px`), the catalog sits in the wider left column (`minmax(0, 1.55fr)`) and the right tool rail (`minmax(320px, 0.95fr)`) stacks **Next lesson**, **Daily tasks**, **Estimated English rank**, **Study momentum**, and **Question generator prototype**. CEFR (`All levels` + A1–C2) and icon-led section filters (`All`, Grammar, Reading, Vocabulary, Writing) use orphan-free responsive grids with matching loading skeletons. The catalog opens on All levels, and each CEFR card pairs its code with a plain-language proficiency description.
* **Study momentum (gamification):** `StudyProgressCard` displays real Level, total XP, progress bar to the next level, day streak, and a 6-milestone grid derived solely from saved `doing_courses` and `tasks_reminders` records (`src/lib/gamification.ts`). Earned/locked milestones pair Lucide icons (`strokeWidth={1.75}`) with visible `Earned` / `Locked · progress/target` labels (never color alone) and zero decorative emojis or looping pulse animations. `CourseRow` and `LessonPage` show the module's earned or maximum XP reward; `MiniQuiz` supports `1–4` / `Enter` keyboard shortcuts, shows a calm live answer streak (`2+ in a row`), and summarizes XP earned plus best streak on completion.
* **Question generator prototype:** a disclosure in the right tool rail keeps the catalog in view until a learner opens it. Its searchable combobox filters loaded lessons by title, section, or CEFR level. Learners can draft multiple-choice or true/false items, edit the prompt, answers, explanation, and correct answer, then try the question. Arrow keys move through material results, Enter selects, and Escape closes the list. Drafts stay local to the session and do not change saved quizzes or call a question-generation service.
* **Next lesson panel:** dark `#363636` panel with inverse text and accent mono eyebrow. It is the one dark surface on a page.
* **Landing surfaces:** curriculum list and scoring table sit on `GlassCard`. The scoring table fits `375px` with no inner horizontal scroll: no fixed `min-w`, `px-1.5` cell padding on mobile, `whitespace-nowrap` on headers and numeric cells, wrapping profile labels.
* **Course row:** section icon, title, plain metadata, status-only badge (accent tone for `In Progress`), best-score bar, compact action. No decorative progress fill.

### Buttons, Inputs & Focus
* **Default button (third color):** `#363636` fill, `#F5F5F5` text, `1px solid rgba(255, 255, 255, 0.24)` border. Hover: `#454545`, border `rgba(255, 255, 255, 0.38)`.
* **Primary CTA (secondary color):** `#8CE329` fill, `#1F2328` text, `1px solid var(--border-control)` border, top inset highlight. Hover: `#7CCF1E`, darker border, glow `0 2px 10px rgba(140, 227, 41, 0.28)`. This glow is the only glow in the system.
* **Active variant:** same accent fill, semibold, no glow. Used for current filters and the current language.
* **Inverse variant:** transparent with light border and text, for use on dark panels.
* **Disabled:** `opacity: 0.45`, `cursor: not-allowed`, no hover effect.
* **Inputs:** `44px` tall and `16px` text on mobile; `38px` and `13px` from `md`. Fill `rgba(255, 255, 255, 0.88)`, `1px solid var(--border-control)`, `6px` radius. Focus: `#3F6B0A` border plus `0 0 0 3px rgba(63, 107, 10, 0.16)` ring. Error: `#DC2626` border and ring, error text `#B91C1C`.
* **Keyboard focus:** every interactive element shows `2px solid var(--accent-text)` with `2px` offset on `:focus-visible`. Never remove it.
* **Cursor:** pointer on every enabled link, button, select, and selectable control; `not-allowed` when disabled.
* **Labels & headings:** inputs always show a visible `<label>`. One `h1` per page, sections `h2`, cards `h3`. `EmptyState` and `SectionHeading` accept a heading level. Skip link to `#main-content` is the first focusable item.

### Empty States
When a list or section has no data, show:
1. **Cause:** a short, friendly 1–2 sentence message that says what is missing and why (for example: "You haven't started any lesson yet. Pick a topic to calculate your first CEFR score.").
2. **Next action:** one primary button that leads straight to the Course Catalog or Materials.

First run, filtered-to-empty, and failed load are different states and get different text. Do not reuse "No data".

### Loading States (Skeletons Only)
* Use **skeleton loaders** that mirror the incoming layout: card, title line, metadata line, progress bar, rank badge.
* **No circular spinners anywhere in the UI.**
* Skeleton fill `rgba(31, 35, 40, 0.08)`, shimmer `rgba(255, 255, 255, 0.60)`, matching the `6px` or `8px` radius of the real component. Shimmer is off under reduced motion.

### Data Honesty
* Progress bars, counts, and scores come only from real stored rows or quiz results. Never show placeholder percentages.
* Dashboard totals derive only from loaded data. Loading, error, and empty states explain what happened and give a recovery action.
* Any screen showing CEFR or TOEFL ITP values shows the estimated-reference disclaimer. It is a self-learning estimate, not an official certification.
* Quiz retakes only overwrite `best_quiz_score` when the new score is strictly higher.

### Copy & Decoration Rules
* Sentence case for headings, buttons, and labels. No uppercase tracking tricks.
* No decorative emoji, no sparkle/star/lightning icons, no arrows on buttons unless the action itself moves the user somewhere new.
* No colored left stripes on cards unless they mark real state.
* No badge with a dot that marks nothing. Status dots only when a real state exists.

---

## 6. Responsive Breakpoints

Breakpoints are the Tailwind v4 defaults, chosen because the content breaks there. The layout has three real states, not two.

| State | Width | Layout |
| :--- | :--- | :--- |
| **Mobile** | `< 640px` | Single column. `px-4` page gutter. Header collapses to the menu trigger. Full-width buttons, `44px` minimum targets, `44px` controls with spacing between them. |
| **Small tablet** | `640px – 767px` | Section cards go to 2 columns (`sm:grid-cols-2`), landing table keeps compact padding, buttons stop being full-width. Mobile menu still used. |
| **Tablet** | `768px – 1023px` | Signed-in navigation uses the modal drawer. Course rows switch to the 3-track desktop row. Section menu becomes 3 columns (`sm:grid-cols-3`). Controls drop to `34px`. |
| **Desktop** | `≥ 1024px` | Landing hero `7/5` split, dashboard catalog and tools in a `1.55fr / 0.95fr` grid, 5-column section menu, `220px` lesson outline sidebar, collapsible left navigation rail. |

Rules that apply at every width:
* No horizontal page scroll. Tables reflow or fit; long strings in flex rows get `min-w-0` on the text slot and `shrink-0` on sibling icons and buttons.
* Tap targets are at least `44px × 44px` below `md` with space between them.
* No hover-only interaction. Every hover effect has a tap equivalent with visible feedback.
* Fixed chrome is compact (`60px` header) and never covers content.
* Verify by dragging the viewport through the range, not only at two widths.

---

## 7. Code Map

Component implementations are React primitives, not HTML sticker sheets:

- **Primitives** → `src/components/ui/` — `Button`, `ButtonLink`, `IconButton`, `SegmentedControl`, `LanguageSwitcher`, `Badge`, `InlineAlert`, `Input`, `GlassCard`, `Skeleton`, `SkeletonCard`, `EmptyState`, `ProgressBar`, `RankBadge`, `SectionHeading`
- **Shell:** `src/components/layout/AppShell.tsx` contains the header, collapsible signed-in rail, native mobile drawer, language switcher, legal dialog, and footer.
- **Dashboard parts:** `src/components/dashboard/` contains `CourseRow`, `QuestionGeneratorPrototype`, `StudyProgressCard`, `TaskWidget`, and `sectionIcons.ts`.
- **Quiz** → `src/components/quiz/MiniQuiz.tsx`
- **Tokens & classes** → `src/index.css` — `study-grid-bg`, `glass-card`, `glass-card-interactive`, `btn-glass-default`, `btn-glass-primary`, `btn-glass-active`, `btn-glass-inverse`, `nav-link-quiet`, `input-glass`, `input-glass-error`, `skeleton-shimmer`, `legal-dialog`
- **Copy** → `src/lib/i18n.tsx` — English and Indonesian strings
