# Design System Specification — Graflow

**Project Name:** Graflow  
**Document Version:** 1.0  
**Status:** Draft  
**Target:** Responsive Web Application (Desktop-first compact layout, scaling down to `375px` mobile)

---

## 1. Visual Direction & Principles

Graflow’s interface is designed to make grammar study feel calm, modern, and frictionless—stripping away visual clutter so learners can focus on sentence structure and active recall.

* **Style:** Minimalist dark-mode aesthetic enhanced with **minor glassmorphism** (subtle translucent surfaces, soft background blur, and crisp hairlines) to create depth without visual noise.
* **Density:** **Compact**. Built for desktop productivity—maximizing visible lesson content, quiz options, and dashboard metrics above the fold—while gracefully stacking down to `375px` mobile screens.
* **Focus on Readability:** High contrast for grammar examples and explanations, using accent colors deliberately to highlight active states, progress, and correct/incorrect feedback.

---

## 2. Color Tokens

The palette follows a **60 / 30 / 10** visual hierarchy, extended with translucent glass surfaces and semantic feedback colors for quizzes.

### Core Brand & Surface Tokens

| Token Name | Role / Ratio | Hex / Value | Usage |
| :--- | :--- | :--- | :--- |
| `--bg-main` | **Main (60%)** | `#0F1115` | Primary app canvas, page background |
| `--accent-secondary` | **Secondary (30%)** | `#CB58DB` | Active buttons, progress bars, CEFR/TOEFL badges, active nav indicators, focus rings |
| `--surface-third` | **Third (10%)** | `#363636` | Default buttons, elevated interactive controls, subtle surface fills |

### Glassmorphism & Elevated Surfaces

| Token Name | Value | Usage |
| :--- | :--- | :--- |
| `--glass-surface` | `rgba(54, 54, 54, 0.40)` | Cards, modals, quiz containers (paired with `backdrop-filter: blur(12px)`) |
| `--glass-surface-hover` | `rgba(54, 54, 54, 0.60)` | Interactive card hover states |
| `--glass-accent` | `rgba(203, 88, 219, 0.22)` | Active button glass fill, selected quiz option tint |

### Typography & Border Tokens

| Token Name | Value | Usage |
| :--- | :--- | :--- |
| `--text-primary` | `#F4F4F6` | Headings, primary lesson text, active labels |
| `--text-secondary` | `#A1A1AA` | Descriptions, metadata, inactive nav items |
| `--text-muted` | `#71717A` | Placeholders, disclaimers, timestamps |
| `--border-subtle` | `rgba(255, 255, 255, 0.10)` | Default card, input, and divider borders |
| `--border-strong` | `rgba(255, 255, 255, 0.22)` | Hover borders, active inputs, modal outlines |

### Semantic Tokens (Quizzes & Validation)

| Token Name | Value | Usage |
| :--- | :--- | :--- |
| `--status-correct` | `#22C55E` | Correct quiz answers, completed tasks |
| `--status-incorrect` | `#EF4444` | Incorrect quiz answers, form validation errors |
| `--status-warning` | `#F59E0B` | Streaks at risk, placement hints |

---

## 3. Typography

### Font Families
* **Sans (Primary UI & Reading):** `DM Sans` — Clean, geometric, and highly legible for bite-sized grammar lessons and UI controls.
* **Mono / Technical Accent:** `Space Grotesk` — Used for CEFR/TOEFL scores, progress percentages, grammar tags (`SVO`, `B1`), and sentence-structure highlights.

### Compact Type Scale

| Role | Font Family | Size | Line Height | Weight | Usage |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Display / H1** | `DM Sans` | `28px` (`1.75rem`) | `1.2` | `700` | Landing hero, primary page titles |
| **Heading / H2** | `DM Sans` | `20px` (`1.25rem`) | `1.3` | `600` | Section headers, lesson titles |
| **Subheading / H3** | `DM Sans` | `16px` (`1rem`) | `1.4` | `600` | Card titles, quiz question prompts |
| **Body (Default)** | `DM Sans` | `14px` (`0.875rem`) | `1.55` | `400` | Lesson reading material, explanations |
| **Body Small** | `DM Sans` | `13px` (`0.8125rem`) | `1.45` | `400` | Card descriptions, helper text, buttons |
| **Caption / Label** | `DM Sans` | `12px` (`0.75rem`) | `1.35` | `500` | Timestamps, disclaimers, form labels |
| **Stat / Badge** | `Space Grotesk` | `14px–24px` | `1.1` | `600` | CEFR rank (`B2`), TOEFL range (`543–626`), quiz scores |

---

## 4. Spacing, Shape & Glassmorphism

### Spacing Grid (`4px` Base Unit)
All margins, paddings, and layout gaps adhere to a strict `4px` base grid for compact alignment:
* **Micro (`4px`):** Icon-to-label gaps, inline badge padding.
* **Tight (`8px`):** Related list items, compact button groups, input-to-label spacing.
* **Standard (`18px`):** Internal card padding, modal padding, standard element spacing.
* **Section Gap (`24px`):** Separation between dashboard widgets, course tracks, and major layout blocks.

### Border Radius
* **Buttons & Inputs:** `6px` (`rounded-[6px]`)
* **Cards, Modals & Quiz Containers:** `8px` (`rounded-[8px]`)

### Borders & Glassmorphism Recipe
Borders must always use **white or semi-transparent white** to catch light against the `#0F1115` canvas.
```css
/* Standard Glass Card */
.glass-card {
  background: rgba(54, 54, 54, 0.35);
  backdrop-filter: blur(12px);
  -webkit-backdrop-filter: blur(12px);
  border: 1px solid rgba(255, 255, 255, 0.10);
  border-radius: 8px;
}
```

---

## 5. Component Rules & States

### Buttons
All buttons use `6px` border radius, compact padding (`8px 14px`), and subtle glassmorphism.
* **Default Button (Third Color):**
  * Background: `rgba(54, 54, 54, 0.65)` with `backdrop-filter: blur(8px)`.
  * Border: `1px solid rgba(255, 255, 255, 0.12)`.
  * Hover: Lightens to `rgba(54, 54, 54, 0.85)` with `border-color: rgba(255, 255, 255, 0.25)`.
* **Active / Primary CTA Button (Secondary Color):**
  * Background: `rgba(203, 88, 219, 0.80)` (or `#CB58DB` at full opacity for high-priority CTAs) with `backdrop-filter: blur(8px)`.
  * Border: `1px solid rgba(255, 255, 255, 0.22)`.
  * Hover: Subtle glow (`0 0 14px rgba(203, 88, 219, 0.35)`).
* **Disabled State:** `opacity: 0.45`, `cursor: not-allowed`, no hover elevation.

### Inputs & Form Controls
* Height: `38px` (compact).
* Radius: `6px`.
* Background: `rgba(15, 17, 21, 0.60)` with `1px solid rgba(255, 255, 255, 0.12)`.
* Focus State: Border transitions to `#CB58DB` with a subtle `2px` outer ring (`rgba(203, 88, 219, 0.25)`).

### Empty States
Whenever a list or dashboard section has no data (e.g., *No courses in progress*, *No completed quizzes yet*):
1. **Simple Explanation:** Display a concise, friendly 1–2 sentence message explaining what happened (e.g., *"You haven't started any grammar lessons yet. Pick a topic to calculate your first CEFR score."*).
2. **Direct CTA:** Always include a clear button (`Secondary` glass style) that directs the user straight to the **Course Catalog** or **Materials**.

### Loading States (Skeletons Only)
* **Rule:** Always use **skeleton loaders** that mirror the exact layout of the incoming content (cards, text lines, CEFR badge).
* **Strict Constraint:** **Avoid circular loading spinners** anywhere in the UI.
* **Skeleton Style:** Base fill `rgba(54, 54, 54, 0.45)` with a smooth, subtle horizontal shimmer (`rgba(255, 255, 255, 0.06)`), matching the `6px` or `8px` radius of the component it represents.

---

## 6. Responsive Breakpoints

Built for desktop productivity first, collapsing cleanly down to `375px`:

| Breakpoint | Width | Layout Adaptation |
| :--- | :--- | :--- |
| **Desktop** | `≥ 1024px` | Multi-column dashboard (2–3 columns for course cards), side-by-side CEFR rank & daily tasks. |
| **Tablet** | `768px – 1023px` | 2-column course grid, collapsible sidebar or compact top navigation bar. |
| **Mobile** | `375px – 767px` | Single-column stack, `18px` horizontal page padding, full-width buttons (`40px` min tap target). |