# Product Requirements Document (PRD)

**Project Name:** Graflow  
**Document Version:** 1.2
**Status:** Active implementation
**Target Platform:** Web Application (Responsive for Desktop & Mobile Web)

> **Current implementation note (January 2027):** The source catalog and linked Supabase database contain 120 modules, with 20 at each CEFR level and 30 in each section. A production aggregate check found no rows missing lesson content or five-question quizzes. The interface supports English and Indonesian. Email/password auth and password reset are built. Google OAuth and the optional Placement Assessment are not built yet.

---

## 1. Executive Summary & Goals

Learning English—specifically grammar—often feels intimidating, rigid, and confusing. Many learners struggle to understand *why* certain grammar rules exist and *how* to place words correctly in a sentence.

**Primary Goals:**
* **Enjoyable Learning Experience (UX-First):** Transform grammar learning from a chore into an engaging, intuitive, and frictionless experience.
* **Accessible & Free Education:** Provide high-quality, structured English and grammar materials for free, removing financial barriers for students.
* **Contextual Mastery:** Help learners bridge the gap between "knowing English by feeling" and understanding actual sentence structure through bite-sized lessons and immediate recall quizzes.
* **Measurable Progress:** Give learners a clear benchmark of their English proficiency mapped to globally recognized standards (CEFR and TOEFL ITP reference equivalents).

---

## 2. Target Audience & User Personas

### Persona 1: The Intuitive Speaker
* **Name:** Fajar Rahmatullah
* **Age:** 21
* **Occupation:** College Student
* **Background:** Fajar communicates well in English through gaming, movies, and social media. However, he relies heavily on familiarity ("it just sounds right") rather than formal grammar knowledge.
* **Pain Points:** Struggles with academic writing, formal presentations, or grammar-heavy tests because he doesn't know the underlying rules.
* **Goal:** Wants to quickly identify his grammar blind spots and sharpen his sentence structure without having to sit through absolute-beginner lessons.

### Persona 2: The Budget-Conscious Beginner
* **Name:** Rahma Sari
* **Age:** 20
* **Occupation:** College Student
* **Background:** Rahma has little to no foundational knowledge of English. She wants to learn from scratch to prepare for her future career and academic needs.
* **Pain Points:** Traditional English courses and private tutoring are too expensive for her student budget. Existing free resources often feel disorganized or overwhelming.
* **Goal:** Wants a free, step-by-step, beginner-friendly platform that guides her daily and makes her feel confident as she progresses.

---

## 3. User Flows (Enhanced)

To accommodate both beginners (Rahma) and intermediate intuitive speakers (Fajar), the user flow includes an optional **Quick Placement Assessment** and a **Progress Loop**.

### Core End-to-End Flow
1. **Landing Page:**
   * User arrives at Graflow.
   * Sees a clear value proposition, key features, the problem being solved, and a preview of the learning experience.
   * Clicks **"Start Learning for Free"** or **"Login"**.
2. **Authentication (Sign Up / Login):**
   * New users create an account (Email/Password or Google OAuth via Supabase Auth).
   * Returning users log in and go straight to Step 4.
3. **Onboarding & Optional Placement Check *(Enhancement)*:**
   * New users select their current comfort level (*"I'm starting from scratch"* vs. *"I know some English, test my grammar"*).
   * Taking a short 5-minute diagnostic quiz sets their initial **CEFR/TOEFL reference score** and recommends a starting track.
4. **Main Dashboard (Home Menu):**
   * Displays the user's current **English Rank/Score** (CEFR & TOEFL ITP reference).
   * Displays **Daily Tasks / Reminders** (e.g., *"Complete 1 grammar lesson today"*).
   * Shows the catalog of free English & Grammar courses, clearly organized by difficulty level.
5. **Learning Experience (Material & Reading):**
   * User selects a course/module and opens a lesson.
   * Content is presented in clean, scannable, bite-sized cards with clear examples of **correct vs. incorrect** word placement.
6. **Mini Quiz (Active Recall):**
   * At the end of the lesson, the user completes a short interactive quiz (e.g., fill-in-the-blank, sentence arrangement, multiple choice) to reinforce what they just read.
   * Instant feedback explains *why* an answer is right or wrong.
7. **Completion & Score Update:**
   * User sees their quiz score, earns progress toward their daily task, and sees their updated CEFR/TOEFL reference rank.
   * Prompted to continue to the next lesson or return to the Dashboard.

---

## 4. Functional Requirements & Acceptance Criteria

### FR-1: Landing Page & Authentication
* **Description:** Public-facing landing page and secure user authentication.
* **Acceptance Criteria:**
  * Users can view the landing page without logging in.
  * Users can register with email/password and log in/out reliably.
  * Authentication failures use localized, actionable messages rather than exposing raw provider wording; entered form values remain available for retry.
  * Unauthenticated users attempting to access the dashboard are redirected to the login page.

### FR-2: Free Course Catalog & Interactive Lessons
* **Description:** Structured grammar and English learning materials accessible from the main menu.
* **Acceptance Criteria:**
  * Dashboard groups available courses by exact CEFR level (`A1` through `C2`) and section, with 20 curriculum materials defined for each level.
  * Learners can choose a CEFR level, then a section. Section choices use consistent icons alongside visible text labels; the selected filters remain clear before the lesson list.
  * The catalog opens on `All levels`, and A1–C2 choices pair each code with a plain-language proficiency description.
  * On desktop, the catalog and dashboard tools occupy adjacent columns. The catalog list and tool rail scroll independently so browsing materials does not require scrolling the entire page. At narrow widths, these areas stack and remain usable without horizontal page overflow.
  * Signed-in navigation is available from a hamburger control. It toggles a compact left rail on desktop and opens a rounded modal drawer on mobile and tablet; the drawer closes with Escape and returns focus to its trigger.
  * Each course clearly shows the user's completion status (`Not Started`, `In Progress`, `Completed`).
  * Lessons load cleanly with readable typography and highlighted grammar examples.

### FR-3: End-of-Lesson Mini Quiz
* **Description:** Recall questions at the end of every learning module.
* **Acceptance Criteria:**
  * Every lesson concludes with at least 5 recall questions.
  * Submitting an answer immediately shows whether it is correct, along with a brief grammar explanation.
  * Completing the quiz saves the user's best score and marks the lesson as completed in the database.

### FR-4: English Proficiency Rank (CEFR & TOEFL Reference)
* **Description:** A transparent, weighted calculation that converts quiz performance and course difficulty into an estimated **CEFR Level** and **TOEFL ITP Reference Score**.
* **Calculation Logic:**
  1. **Difficulty Weight ($W_i$):** Each course $i$ is assigned a weight based on its difficulty tier:
     * Beginner (`A1–A2`): $W_i = 1.0$
     * Intermediate (`B1–B2`): $W_i = 1.5$
     * Advanced (`C1–C2`): $W_i = 2.0$
  2. **Weighted Proficiency Score ($P$):** Calculated on a scale of $0$ to $100$ using the user's best quiz score ($S_i \in [0, 100]$) across all completed courses:
     $$P = \min\left(100,\; \frac{\sum_{i=1}^{n} (S_i \times W_i)}{T_{\max}} \times 100\right)$$
     where $T_{\max} = \sum_{j=1}^{N} (100 \times W_j)$ is the maximum possible weighted points across all $N$ courses in the curriculum. *(If a user completes the optional Placement Quiz, it seeds a baseline score $P_0$ until overridden by actual course progress).*
  3. **CEFR & TOEFL ITP Reference Mapping:**

| Proficiency Score ($P$) | Estimated CEFR | TOEFL ITP Reference Range | Learner Profile |
| :--- | :---: | :---: | :--- |
| $0 \le P < 20$ | **A1** | `310 – 399` | Basic Beginner |
| $20 \le P < 40$ | **A2** | `400 – 459` | Elementary |
| $40 \le P < 60$ | **B1** | `460 – 542` | Intermediate |
| $60 \le P < 80$ | **B2** | `543 – 626` | Upper-Intermediate |
| $80 \le P < 95$ | **C1** | `627 – 660` | Advanced |
| $95 \le P \le 100$ | **C2** | `661 – 677` | Proficient / Mastery |

* **Acceptance Criteria:**
  * The system recalculates $P$, `estimated_cefr`, and `estimated_toefl` automatically after every completed quiz.
  * Retaking a quiz only updates the score if the new score is higher than the previous best.
  * A clear disclaimer is displayed on the dashboard stating that the rank is an *estimated reference* for self-learning and not an official certification.

### FR-5: Tasks & Daily Reminders
* **Description:** Lightweight habit-building system to keep learners consistent.
* **Acceptance Criteria:**
  * Users can view their daily learning tasks on the dashboard (e.g., *"Finish 1 Lesson"*, *"Score 80%+ on a Mini Quiz"*).
  * Completing the corresponding action automatically marks the task as done.
  * Users can toggle or set a preferred daily reminder time in their profile settings.

### FR-6: Custom Practice Question Prototype
* **Description:** A client-side prototype lets learners draft and try an extra practice question from a selected curriculum material.
* **Acceptance Criteria:**
  * The prototype is clearly identified as a local draft tool. It does not change a lesson's saved quiz, write to Supabase, or call an AI service.
  * Learners can search/select a loaded material and choose multiple-choice or true/false format.
  * Learners can edit the prompt, answer choices, explanation, and correct answer before trying the draft.
  * The generated draft and edits remain in browser session state; a learner can see feedback while trying the draft.

### FR-7: Honest Gamification (Study Momentum, Streaks, Milestones & Quiz Combos)
* **Description:** Lightweight, honest game mechanics make self-paced grammar study engaging and rewarding without fake leaderboards, paywalls, or invented metrics.
* **Calculation Logic (`src/lib/gamification.ts`):**
  * **Lesson XP:** `round(50 × difficulty_weight) + round(best_quiz_score × 0.5 × difficulty_weight)` for each completed module (Beginner max `100 XP`, Intermediate max `150 XP`, Advanced max `200 XP`).
  * **Daily Task XP:** `+20 XP` per completed daily task.
  * **Study Level:** `floor(total_xp / 200) + 1`, with progress bar showing XP toward the next level.
  * **Study Streak:** Consecutive local calendar days with saved course activity or completed daily tasks (ending today or yesterday). Tracks current streak and best streak.
  * **In-Quiz Answer Combo:** Tracks consecutive right answers inside the active mini quiz (`2+ in a row`) and summarizes best streak + XP earned on completion.
  * **Milestone Badges (6 total, derived strictly from real records):** `First step` (1 completed module), `Sharp recall` (80%+ quiz score), `Perfect score` (100% quiz score), `Daily habit` (all daily tasks done), `3-day streak` (best streak ≥ 3 days), and `Balanced learner` (1 completed module in each of Grammar, Reading, Vocabulary, and Writing).
* **Acceptance Criteria:**
  * Zero production database schema changes are required; all values derive from existing `doing_courses` and `tasks_reminders` rows (quiz combo is ephemeral session state).
  * Every earned/locked milestone pairs an icon with visible text status (never color alone).
  * No fake social leaderboards, decorative emojis, or invented XP numbers.

---

## 5. Course Curriculum (120 Modules, 4 Sections)

The curriculum contains **20 materials at each CEFR level from A1 through C2**. Each level has five Grammar, five Reading, five Vocabulary, and five Writing materials. That gives each section 30 materials and the full catalog 120.

| CEFR level | Grammar | Reading | Vocabulary | Writing | Total |
| :--- | ---: | ---: | ---: | ---: | ---: |
| A1 | 5 | 5 | 5 | 5 | 20 |
| A2 | 5 | 5 | 5 | 5 | 20 |
| B1 | 5 | 5 | 5 | 5 | 20 |
| B2 | 5 | 5 | 5 | 5 | 20 |
| C1 | 5 | 5 | 5 | 5 | 20 |
| C2 | 5 | 5 | 5 | 5 | 20 |

The original 30 materials remain in place and have been assigned to exact CEFR levels. Ninety level-specific materials are defined in `src/lib/curriculumExpansion.json` and generated into `supabase/seed.sql`. Each material includes a structured explanation, a correct and incorrect example, Indonesian lesson copy, and at least five recall questions. Difficulty weights remain `1.0` for A1–A2, `1.5` for B1–B2, and `2.0` for C1–C2.

The dashboard filters this catalog first by CEFR level and then by section. Section filters pair their icons with visible labels. It reports actual loaded materials against the 20-material target, so a database that still has the earlier 30 rows does not appear complete.

The dashboard keeps a local question-generator prototype in its tools rail. It can draft a multiple-choice or true/false question from a selected lesson example. The learner can edit the question, options, explanation, and answer key, then try it. Drafts stay in browser state and do not alter the stored mini quiz or call a question-generation service.

---

## 6. Data Model & Architecture

**Recommended Backend & Storage:** **Supabase** (PostgreSQL database, built-in Authentication, Row Level Security, and auto-generated REST/JS client APIs).

### Core Entities

#### 1. `users` (Extends Supabase `auth.users`)
| Column | Type | Description |
| :--- | :--- | :--- |
| `id` | `uuid` (PK) | References `auth.users.id` |
| `full_name` | `text` | User's display name |
| `proficiency_score` | `numeric` | Calculated weighted score $P$ ($0$–$100$) |
| `estimated_cefr` | `text` | Calculated CEFR rank (`A1` to `C2`) |
| `estimated_toefl` | `text` | Calculated TOEFL ITP reference range (e.g., `460–542`) |
| `reminder_enabled` | `boolean` | Whether the daily reminder is on |
| `reminder_time` | `time` | Preferred daily reminder time |
| `created_at` | `timestamp` | Account creation timestamp |

#### 2. `courses` *(Supporting Entity)*
| Column | Type | Description |
| :--- | :--- | :--- |
| `id` | `uuid` (PK) | Unique course identifier |
| `slug` | `text` | Stable unique slug used by seed data and upserts |
| `sort_order` | `integer` | Display order across the 120 modules |
| `title` | `text` | Course/Material title (e.g., "Present Perfect vs. Past Simple") |
| `description` | `text` | Short summary of what the user will learn |
| `section` | `text` | `grammar`, `reading`, `vocabulary`, or `writing` (defaults to `grammar`) |
| `difficulty_level` | `text` | `Beginner`, `Intermediate`, or `Advanced` |
| `difficulty_weight` | `numeric` | Weight factor ($1.0$, $1.5$, or $2.0$) |
| `cefr_band` | `text` | Exact CEFR level shown in the catalog (`A1` through `C2`) |
| `estimated_minutes` | `integer` | Estimated lesson time in minutes |
| `grammar_tags` | `text[]` | Short topic tags shown on the lesson |
| `content_body` | `jsonb` | Structured lesson sections (`heading`, `body`, `tag`, `examples`, optional `passage`, `keyPoints`, `vocabulary`) |
| `quiz_data` | `jsonb` | Array of mini-quiz questions, options, and explanations |

#### 3. `doing_courses` (User Course Progress)
| Column | Type | Description |
| :--- | :--- | :--- |
| `id` | `uuid` (PK) | Unique progress record ID |
| `user_id` | `uuid` (FK) | References `users.id` |
| `course_id` | `uuid` (FK) | References `courses.id` |
| `status` | `text` | `in_progress` or `completed` |
| `best_quiz_score` | `integer` | Highest percentage score ($0$–$100$) from the mini quiz |
| `updated_at` | `timestamp` | Last activity timestamp |

#### 4. `tasks_reminders` (Tasks & Daily Reminders)
| Column | Type | Description |
| :--- | :--- | :--- |
| `id` | `uuid` (PK) | Unique task/reminder ID |
| `user_id` | `uuid` (FK) | References `users.id` |
| `title` | `text` | Task description (e.g., "Complete 1 English Lesson") |
| `description` | `text` | Optional helper text |
| `is_completed` | `boolean` | Completion status for the current day |
| `reminder_time` | `time` | Optional preferred daily reminder time |
| `due_date` | `date` | Date the task applies to |

---

## 7. Out of Scope (MVP)

To keep the initial release focused, fast to build, and high quality, the following features are explicitly **excluded** from v1.0:
* **Paid Subscriptions / Payment Gateways:** All MVP content is 100% free.
* **Live 1-on-1 Tutoring or Video Calls:** No real-time teacher scheduling.
* **Speaking / Voice Recognition Practice:** Focus is strictly on reading, grammar, and sentence structure.
* **Community Forums / Social Chat:** No user-to-user messaging or public comment threads.
* **Native Mobile Apps (iOS/Android):** Graflow will launch as a responsive web app first.
* **Official Certified Exams:** CEFR and TOEFL scores are strictly calculated references.

---

## 8. Development Milestones

### Milestone 1: Research & Prototyping
* Finalize user flows for both Persona 1 (Fajar) and Persona 2 (Rahma).
* Create low-fidelity wireframes and interactive UI prototypes (e.g., in Figma) covering the Landing Page, Auth, Dashboard, Lesson View, and Mini Quiz.
* Validate the grammar lesson layout with 3–5 target users to ensure readability and engagement.

### Milestone 2: Front-End Scaffold & Base Layer
* Initialize the web project using **HTML, Tailwind CSS, and TypeScript** (recommended framework: **React with Vite** or **Next.js**).
* Build reusable UI components (Navbar, Course Cards, Progress Bars, Quiz Cards, CEFR/TOEFL Badge).
* Implement static pages for the Landing Page, Dashboard, and Lesson/Quiz views using mock data from the 13 MVP grammar topics.

### Milestone 3: Backend Integration (Supabase)
* Set up the Supabase project and configure database tables (`users`, `courses`, `doing_courses`, `tasks_reminders`) with Row Level Security (RLS).
* Connect Supabase Auth for Sign Up, Login, and Session Management.
* Replace mock data with live API calls to fetch courses, save quiz results, and update daily tasks.

### Milestone 4: End-to-End Core User Flow
* Implement the weighted CEFR & TOEFL ITP reference score calculation logic based on quiz performance.
* Verify the complete journey works seamlessly: *Landing Page* $\rightarrow$ *Sign Up* $\rightarrow$ *Dashboard* $\rightarrow$ *Read Material* $\rightarrow$ *Complete Mini Quiz* $\rightarrow$ *Score & Task Updated*.

### Milestone 5: Validation, Error States & Polish
* Add form validation (auth inputs, quiz submissions) and graceful error/loading states (skeleton loaders, network error toasts, empty states).
* Optimize mobile responsiveness and accessibility (keyboard navigation, color contrast).
* Conduct final QA testing and deploy Graflow (e.g., via Vercel or Netlify).
