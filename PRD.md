# Product Requirements Document (PRD)

**Project Name:** Graflow  
**Document Version:** 1.1  
**Status:** Draft  
**Target Platform:** Web Application (Responsive for Desktop & Mobile Web)

> **Current implementation note (January 2027):** The app ships 30 modules across four sections (Grammar, Reading, Vocabulary, Writing), with English and Indonesian interface text. Email/password auth and password reset are built. Google OAuth and the optional Placement Assessment are not built yet.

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
  * Unauthenticated users attempting to access the dashboard are redirected to the login page.

### FR-2: Free Course Catalog & Interactive Lessons
* **Description:** Structured grammar and English learning materials accessible from the main menu.
* **Acceptance Criteria:**
  * Dashboard displays available courses categorized by level (`Beginner`, `Intermediate`, `Advanced`).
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

---

## 5. Current Course Curriculum (30 Modules, 4 Sections)

To serve both Rahma (Beginner) and Fajar (Intuitive Intermediate), the app offers **30 modules** across four sections. Each section includes **2 everyday study-case modules** with 5 quiz questions each.

### Section 1: Grammar (15 modules)

#### Track 1: Beginner (A1–A2) — *Weight: $1.0$*
1. **Parts of Speech & Basic Word Order:** Nouns, verbs, adjectives, and building clear Subject–Verb–Object (SVO) sentences.
2. **The "To Be" Verb & Pronouns:** Mastering *am / is / are*, subject vs. object pronouns, and possessive forms.
3. **Present Simple vs. Present Continuous:** Talking about daily routines vs. actions happening right now.
4. **Past Simple (Regular & Irregular Verbs):** Describing completed past events without mixing up verb forms.
5. **Articles & Core Prepositions:** Knowing when to use *a, an, the* and *in, on, at* for time and place.
6. **Everyday Grammar: Ordering Food & Drinks:** Polite orders with *would like*, countable and uncountable nouns, and café requests.

#### Track 2: Intermediate (B1–B2) — *Weight: $1.5$*
7. **Present Perfect vs. Past Simple:** Fixing the most common "it sounds right" mistake (*"I have seen"* vs. *"I saw"*).
8. **Subject–Verb Agreement:** Handling tricky subjects, collective nouns, and long descriptive phrases.
9. **Modals of Necessity, Advice & Possibility:** Understanding the nuances of *must, have to, should, might,* and *could*.
10. **Conditionals (Zero, First & Second):** Structuring accurate *if*-clauses for facts, future plans, and hypotheticals.
11. **Active vs. Passive Voice:** Knowing when to emphasize the action rather than the doer (key for academic writing).
12. **Everyday Grammar: Making Plans & Invitations:** Present continuous for future plans, invitations, and polite rescheduling.

#### Track 3: Advanced (C1–C2) — *Weight: $2.0$*
13. **Relative Clauses & Sentence Combining:** Using *who, which, that,* and *whose* to write smoother, complex sentences.
14. **Third & Mixed Conditionals:** Expressing past regrets and complex cause-and-effect relationships.
15. **Parallel Structure & Modifiers:** Eliminating dangling modifiers and keeping formal writing crisp and balanced.

### Section 2: Reading (5 modules)
1. **Reading for Main Ideas:** Find the topic sentence, main idea, and supporting details in short passages.
2. **Finding Details & Evidence:** Scan for facts, examples, and evidence that support the writer's point.
3. **Inference & Author's Purpose:** Read between the lines and identify why the writer chose each detail.
4. **Everyday Reading: Signs, Notices & Messages:** Read campus signs, notices, and chat messages to find key details.
5. **Everyday Reading: Travel Bookings & Confirmations:** Scan bookings and confirmations for times, prices, seat numbers, and rules.

### Section 3: Vocabulary (5 modules)
1. **Everyday Academic Words:** Use high-frequency words like *improve, require, provide, avoid,* and *benefit*.
2. **Word Forms & Collocations:** Choose the right noun, verb, or adjective form and natural word pairs.
3. **Precise Verbs & Academic Tone:** Replace vague verbs with precise academic choices and control tone.
4. **Everyday Words: Food, Shopping & Prices:** Use everyday words for meals, groceries, receipts, and paying.
5. **Everyday Words: Appointments, Email & Office Talk:** Learn words for schedules, rescheduling, deadlines, and follow-ups.

### Section 4: Writing (5 modules)
1. **Building Clear Paragraphs:** Write a strong topic sentence, supporting sentences, and a closing sentence.
2. **Linking Ideas with Transitions:** Connect sentences with contrast, cause, and addition transitions.
3. **Editing for Clarity & Conciseness:** Cut wordiness, fix ambiguity, and tighten formal sentences.
4. **Everyday Writing: Chats & Short Notes:** Write clear short messages, reminders, and notes for daily life.
5. **Everyday Writing: Emails & Requests:** Write polite emails for requests, bookings, and schedule changes.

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
| `sort_order` | `integer` | Display order across the 30 modules |
| `title` | `text` | Course/Material title (e.g., "Present Perfect vs. Past Simple") |
| `description` | `text` | Short summary of what the user will learn |
| `section` | `text` | `grammar`, `reading`, `vocabulary`, or `writing` (defaults to `grammar`) |
| `difficulty_level` | `text` | `Beginner`, `Intermediate`, or `Advanced` |
| `difficulty_weight` | `numeric` | Weight factor ($1.0$, $1.5$, or $2.0$) |
| `cefr_band` | `text` | CEFR band shown in the catalog (e.g., `A1–A2`) |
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