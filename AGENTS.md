# AGENTS.md — Graflow Development Guidelines

This file provides context, architectural constraints, and coding standards for AI coding agents working on **Graflow**. Always read `PRD.md` and `DESIGN.md` before making major architectural or UI changes.

---

## 1. Project Overview

**Graflow** is a free, UX-first English and grammar learning web application designed for college students and self-learners (from complete beginners to intuitive intermediate speakers).
* **Core Loop:** Landing Page $\rightarrow$ Auth $\rightarrow$ Optional Placement / Dashboard $\rightarrow$ Bite-Sized Grammar Lesson $\rightarrow$ End-of-Lesson Mini Quiz $\rightarrow$ Updated CEFR/TOEFL Reference Score & Daily Task Progress.
* **Source of Truth:**
  * Product requirements, curriculum, and scoring logic: `PRD.md`
  * Visual direction, tokens, and component states: `DESIGN.md`

---

## 2. Tech Stack & Architecture

* **Frontend:** TypeScript, React (Vite or Next.js App Router), Tailwind CSS.
* **Backend & Database:** Supabase (PostgreSQL, Supabase Auth, Row Level Security).
* **Styling:** Tailwind CSS configured with custom tokens matching `DESIGN.md`.
* **State & Data Fetching:** Keep data fetching clean and modular (e.g., dedicated `src/lib/supabase.ts` and `src/services/` hooks/functions).

---

## 3. Strict Design System Rules (`DESIGN.md`)

Agents **MUST** adhere to these visual constraints when building or modifying UI components:

1. **Color Palette (60 / 30 / 10):** Use `DESIGN.md` and `src/index.css` tokens as the source of truth.
   * Main Background (60%): `#F5F5F5`
   * Secondary Accent (30%): `#8CE329` (active buttons, progress bars, CEFR/TOEFL badges, focus rings)
   * Third Surface (10%): `#363636` (default buttons, subtle fills)
   * Text: `#1F2328` primary, `#5A5F66` secondary, `#3F6B0A` accent text.
   * Borders: semi-transparent ink (`rgba(31, 35, 40, 0.12)` subtle, `0.28` strong, `0.55` control).
2. **Glassmorphism:**
   * Cards use translucent surfaces. Reserve `backdrop-filter: blur(12px)` for navigation chrome (sticky header and mobile drawer). Do not overdo shadows or gradients.
3. **Typography:**
   * Primary UI & Reading: `DM Sans`
   * Stats, CEFR/TOEFL Badges, & Grammar Tags: `Space Grotesk`
4. **Compact Density & Spacing (`4px` Base Grid):**
   * Use `8px` (tight), `18px` (standard card padding), and `24px` (section gap).
   * Desktop-first compact layout, **strictly responsive down to `375px`** mobile viewports.
5. **Border Radius:**
   * `6px` for buttons and inputs.
   * `8px` for cards, modals, and quiz containers.
6. **Mandatory Component States:**
   * **Loading States:** **ALWAYS use skeleton loaders** that mirror the layout of the incoming content. **NEVER use circular loading spinners.**
   * **Empty States:** Always display a brief, friendly explanation of what happened plus a direct CTA button leading to the Course Catalog or Materials.

---

## 4. Database & Business Logic Rules (`PRD.md`)

### Supabase Tables
Respect the core schema defined in `PRD.md`:
* `users` (extends `auth.users`: `full_name`, `proficiency_score`, `estimated_cefr`, `estimated_toefl`)
* `courses` (`title`, `description`, `difficulty_level`, `difficulty_weight`, `content_body`, `quiz_data`)
* `doing_courses` (`user_id`, `course_id`, `status`, `best_quiz_score`, `updated_at`)
* `tasks_reminders` (`user_id`, `title`, `is_completed`, `reminder_time`, `due_date`)

### Security
* Never expose Supabase service-role keys in client-side code.
* Ensure Row Level Security (RLS) policies restrict `doing_courses`, `tasks_reminders`, and `users` mutations to `auth.uid() = user_id`.

### Proficiency Scoring Logic
* Difficulty weights: Beginner = `1.0`, Intermediate = `1.5`, Advanced = `2.0`.
* Weighted Proficiency Score $P \in [0, 100]$:
  $$P = \min\left(100,\; \frac{\sum_{i=1}^{n} (S_i \times W_i)}{T_{\max}} \times 100\right)$$
* **Best Score Rule:** Retaking a mini quiz must only overwrite `best_quiz_score` if the new score is strictly higher than the previous best.
* **Disclaimer Rule:** Any UI displaying CEFR or TOEFL ITP scores must include a subtle disclaimer noting it is an *estimated reference* for self-learning, not an official certification.

---

## 5. Out-of-Scope Guardrails (Do Not Build)

Do **not** implement, scaffold, or add dependencies for any of the following MVP exclusions:
* Payment gateways, subscriptions, or paywalls.
* Live tutoring, video calls, or scheduling calendars.
* Voice/speaking recognition or audio recording.
* Community forums, chat rooms, or public comment sections.
* Native mobile app wrappers (iOS/Android).

---

## 6. Agent Workflow & Verification Checklist

Before marking any task as complete, agents should verify:
1. **Type Safety:** No TypeScript errors (`tsc --noEmit`) or unused imports.
2. **Design Compliance:** Checked against `DESIGN.md` (correct hex codes, `6px`/`8px` radii, no circular spinners, proper empty states).
3. **Responsiveness:** Layout works cleanly on desktop (`≥ 1024px`) and mobile (`375px`) without horizontal overflow.
4. **Error Handling:** All Supabase queries and form submissions handle error states gracefully with clear user feedback.
5. **Minimal Diffs:** Keep changes focused on the current milestone without refactoring unrelated files.