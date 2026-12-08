# STEM-challenge-hub
TEAM A
# STEM Challenge Hub

A lightweight, mobile-friendly web app where K-12 teachers post short STEM challenges, students submit answers, and teachers see class progress.

Built by a Judson University student team as part of the **Fall 2026 APS Data Technologies Internship** (Oct 26 – Dec 11, 2026).

🔗 **Live app:** [https://abm-lemon.vercel.app/](https://abm-lemon.vercel.app/)
🎨 **Figma:** [STEM Challenge Hub](https://www.figma.com/design/Zd8MtyHyHS572maRVCAl9u/STEM-Challenge-Hub?node-id=27-2&t=nVBc4dz7RhfkKLmz-1)

> ⚠️ **Demo project, fictional data only.** This app uses made-up teachers, students and classes (`@example.com` accounts). Never enter real student or teacher names, emails or records.

---

## Table of contents

- [The problem](#the-problem)
- [Features](#features)
- [Tech stack](#tech-stack)
- [How it works](#how-it-works)
- [Getting started](#getting-started)
- [Database](#database)
- [How we work](#how-we-work)
- [Testing](#testing)
- [Timeline](#timeline)
- [Team](#team)

---

## The problem

Teachers want quick ways to give hands-on practice (a math puzzle, a science prediction, a coding logic question) and see who is getting it. Most tools are too complex or too expensive for a single classroom. STEM Challenge Hub keeps it simple.

**Users:** K-12 STEM teachers and their students.

## Features

### Must-haves (v1.0)

| # | Feature | What it does |
|---|---------|--------------|
| 1 | **Sign in with two roles** | Teacher and student accounts with email password recovery. Select the account's role when signing in or creating an account. Teachers choose a grade group on their dashboard; students land on *My challenges*. Students can't open teacher pages. |
| 2 | **Create a challenge** | Teachers create, edit and delete challenges with a subject (Science, Technology, Engineering, Math), grade band and answer type (multiple choice or short answer). |
| 3 | **Join a class** | Each class gets a unique ~6-character join code. Students enter it to see that class's challenges. |
| 4 | **Submit answers** | Students get immediate correct/try-again feedback for multiple-choice answers. Short answers are saved for teacher review. |
| 5 | **Teacher progress view** | A table with one row per student and one column per challenge, showing not started, awaiting review for short answers, or correct/incorrect. |
| 6 | **Live on the web** | Public link that works on phone, tablet and laptop (Chrome and Safari). |

### Frontend coverage

The current frontend implements the v1 teacher and student flows: role-aware sign-up/sign-in and email password recovery, a teacher grade-band entry screen for K–5, 6–8, and 9–12 classrooms, class creation and joining, class management, challenge drafts and publishing, immediate database-checked feedback for multiple-choice submissions, teacher review of short answers, teacher progress summaries, student challenge feedback with a teacher "View feedback" list, and profile display-name updates. If a teacher creates a grade/subject combination they already have, the class form offers an available Section A, B, or C so each class can have its own join code. The sign-in screen and signed-in workspace use the Figma visual draft as a reference; the sign-in screen has interactive STEM cards that change illustrations or math problems, a color-changing chemistry flask, a horizontally rotating biology cell, and a robot giggle interaction. The workspace includes role-based side navigation, a class greeting banner, challenge cards with submission progress, and a student discoveries summary. It uses the Supabase policies and RPCs in `/supabase`; the app does not grant access based on a client-selected role.

The optional challenge library/filters are marked **Stretch**, and the public marketing home is marked **Extra** in the flow document, so they are not included in the v1 app.

### Stretch (only if must-haves pass testing by Fri Nov 20)

- [ ] Badges or points for completed challenges
- [ ] Starter library of sample challenges teachers can copy
- [ ] Filter challenges by subject and grade band

### Out of scope

Real student/teacher data, payments, native mobile apps, auto-grading of short answers, integrations with school systems (Google Classroom, Canvas, gradebooks), parent accounts, messaging, and use by real classrooms during the internship.

## Tech stack

| Layer | Tool |
|-------|------|
| Frontend | [React](https://react.dev/) + [Vite](https://vitejs.dev/) |
| Database & sign-in | [Supabase](https://supabase.com/) (Postgres, Auth, row-level security), free tier |
| Hosting | [Vercel](https://vercel.com/), auto-deploys from `main` |
| Design | Figma |
| Project management | Asana, Slack, GitHub |

Every tool is free or on a free tier.

## How it works

```
 Teacher / Student (browser)
            │
            ▼
   React app (Vite) ── hosted on Vercel (redeploys on every merge to main)
            │
            ▼
   Supabase ── sign-in + Postgres database
              (row-level security on every table)
```

- **Answer feedback.** Multiple-choice answer keys live in a separate `challenge_keys` table that students can't read. The database checks multiple-choice answers immediately. Short answers are saved for teacher review, and students can see the result after the teacher evaluates them.
- **Individual challenges.** Teachers can choose to create 1–30 separate challenges in sequence, choosing the answer type and publication status for each. Each is saved before the next; cancelling leaves already saved challenges in the class. Multiple choice requires 2–6 unique choices, entered one per line.
- **Joining a class** goes through the `join_class(code)` function, because students can't read a class before they join it.
- **Classroom workflow.** A teacher selects a grade group, opens or creates a class, and shares its join code. Classes are listed by grade unless reordered using the arrows; custom order is saved in that browser. In that class, **Challenges** manages its challenges and **Class progress** shows student submissions. A student enters the code under **Join a class**, selects a class in the sidebar, and submits answers to its published challenges. The selected class name appears at the top of the workspace.
- **Updates from other users.** Select **Refresh class** to reload classroom data, or return to the browser tab after working elsewhere. The refresh control shows progress and completion; in Daily Programs it also waits for the selected program's questions and progress. Changes made in another session are not pushed live to an already-open page.
- **Optional profile photos.** After the storage setup below, teachers and students can upload or remove a JPEG, PNG, or WebP photo up to 2 MB in Settings & preferences. Photos are private to the account owner and people sharing a class; existing name and roster visibility is unchanged. Use fictional images only in this demo.

## Getting started

### Prerequisites

- [Node.js](https://nodejs.org/) (LTS) and npm
- Access to the team's Supabase project (ask the Backend & Data Developer)

### 1. Clone and install

```bash
git clone <repo-url>
cd <repo-folder>
npm install
```

### 2. Set environment variables

Create a `.env` file in the project root (it's already in `.gitignore`):

```bash
VITE_SUPABASE_URL=your-supabase-project-url
VITE_SUPABASE_ANON_KEY=your-supabase-anon-key
```

> 🔒 Never commit keys to GitHub. Never use the Supabase **service role** key in the frontend. On Vercel, add the same variables under **Project Settings → Environment Variables**.

### 3. Set up the database

In the Supabase SQL editor, run `01_schema.sql`, `02_security.sql`, `03_seed.sql`, and `05_scope_multiple_choice_feedback.sql` in that order. The base schema includes class messages, daily challenges, and class grade bands. Do not run the historical `04_teacher_evaluation.sql` for a new project.

### 4. Load the fictional seed data

Run the seed script in `/supabase` to load 2 teachers, 3 classes, 15 fictional students and a set of original sample challenges.

**Fictional demo accounts** (created by `03_seed.sql`; password for all is `DemoPass123!`):

- Teachers: `teacher1@example.com`, `teacher2@example.com`
- Students: `student01@example.com` through `student15@example.com`

These are only for a project using the fictional seed data. Supabase email signup may be rate-limited; seeded accounts can be used to sign in after the seed script has run.

### 5. Run locally

```bash
npm run dev
```

Open the local URL Vite prints (usually http://localhost:5173).

### Test on a phone or tablet

Connect the device and development computer to the same Wi-Fi network, then start Vite so other devices can reach it:

```bash
npm run dev -- --host 0.0.0.0
```

Open the **Network** URL printed by Vite on the phone or tablet. If Windows Firewall prompts you, allow access on your private network. The development server is then reachable to devices on that network; stop it when you finish testing.

### Deploying

#### Connect the GitHub repository

1. In Vercel, choose **New Project** and import `APS-Data-Technologies/STEM-challenge-hub`.
2. Keep the project root at `./`. Vercel detects Vite; the build command is `npm run build` and the output directory is `dist`.
3. Set the production branch to `main` and enable Git deployment previews.
4. Add `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` in the Vercel project's environment variables for Production, Preview and Development when the Supabase project is ready.

After the GitHub integration is connected, merges to `main` deploy to Production and pull requests receive Preview deployments. No separate backend server is needed; the frontend connects to Supabase using its public anon key and database row-level security. Never add the Supabase service-role key to the frontend or commit environment files.

For local development, copy `.env.example` to `.env` and fill in the Supabase project values. `.env` files are ignored by Git.

## Database

Supabase / Postgres. Row-level security (RLS) is **on for every table**.

| Table | Purpose | Key columns |
|-------|---------|-------------|
| `profiles` | One row per user | `id`, `role` (teacher / student), `display_name`, `created_at` |
| `classes` | A teacher's class | `id`, `teacher_id`, `name`, `join_code` (unique), `created_at` |
| `enrollments` | Students in each class | `class_id`, `student_id`, `joined_at` (no duplicates) |
| `challenges` | A STEM challenge in one class | `id`, `class_id`, `created_by`, `title`, `prompt`, `subject`, `grade_band`, `answer_type`, `choices`, `is_published`, `created_at` |
| `challenge_keys` | Correct answers (students have no access) | `challenge_id`, `correct_choice` |
| `submissions` | A student's answer and result | `id`, `challenge_id`, `student_id`, `answer`, `is_correct` (automatic for multiple choice; null for short answer until review), `submitted_at` |

### Access rules (summary)

| Table | Teacher can | Student can |
|-------|-------------|-------------|
| `profiles` | Read/edit own; read names of students in their classes | Read/edit own only |
| `classes` | Create; read/edit/delete own classes | Read classes they're enrolled in |
| `enrollments` | Read and remove for own classes | Read own (join only via `join_class`) |
| `challenges` | Full control in own classes | Read published challenges in their classes |
| `challenge_keys` | Create/read/edit for own classes | **No access** |
| `submissions` | Read submissions; evaluate short answers in own classes | Submit through `submit_answer`; read own answers and immediate multiple-choice results, or short-answer results after teacher review |

### Database functions

- `join_class(code)`: adds the signed-in student to the class with that code. A wrong code returns an error; joining twice does nothing.
- `submit_answer(challenge_id, answer)`: saves or replaces the student's response. Multiple-choice answers are checked against the protected answer key in the database and return correct/incorrect feedback; short answers remain ungraded until a teacher evaluates them.

The daily-program flow requires [`supabase/09_daily_programs.sql`](./supabase/09_daily_programs.sql) in addition to the base schema and security scripts. Teachers can create multiple programs per class, plan the difficulty totals and schedule, add 1–10 questions per day, publish, and review student progress and short answers. Order slots determine the order within each day; displayed question numbers are consecutive even if slots have gaps. Students can answer unlocked questions and see their streak. Programs must be unpublished to change questions; after a student answers, the program is locked against edits. Test the migration locally with `npm run test:daily-db`. The separate test-assessment feature is not yet implemented.

Profile photos are disabled by default. To enable them, an administrator must review and run [`supabase/10_profile_photos.sql`](./supabase/10_profile_photos.sql) after the base schema and security scripts, then set `VITE_PROFILE_PHOTOS_ENABLED=true` in the relevant local or Vercel environment and rebuild. The migration creates a private Storage bucket and policies for owners and shared-class members. Replacing or removing a photo deletes the previous object; remove photos before deleting accounts. Validate the policies with `npm run test:profile-photos-db` and the UI with `npm run test:profile-photos-ui`. Do not enable this demo for real student photos without the necessary privacy and consent safeguards.

For a new Supabase project, run `01_schema.sql`, `02_security.sql`, `03_seed.sql`, and `05_scope_multiple_choice_feedback.sql` in that order; the base schema includes class message fields, daily challenge fields, and class grade bands. `04_teacher_evaluation.sql` is a historical migration and is not needed for new installs. For an existing project, run `06_class_messages.sql` to add class message fields, `07_daily_challenges.sql` to add the daily challenge program (day 1–100 and Easy/Medium/Hard level), and `08_class_grade_bands.sql` to add and backfill teacher class grade bands. These migrations can be safely rerun if needed. Run `05_scope_multiple_choice_feedback.sql` only if the project has not already applied it; it recalculates multiple-choice results from protected answer keys and limits teacher evaluations to short-answer submissions. Do not run `04_teacher_evaluation.sql` again on an existing project because it clears submission results.

Student challenge feedback (the "Send feedback" form) requires [`supabase/14_challenge_feedback_keep_data.sql`](./supabase/14_challenge_feedback_keep_data.sql) on any project that already has a `challenge_feedback` table. Run it once in the Supabase SQL editor. It is non-destructive and safe to rerun: it keeps existing feedback rows, adds the rating and comment columns, a unique `(challenge_id, student_id)` key, and the row-level security policies. Do not run `12_challenge_feedback_fixed.sql`; it drops and recreates the table and deletes existing feedback. Teachers can enable feedback per challenge when creating it, and see each student's responses from the challenge card's "View feedback" button.

## How we work

- **Branches:** create a feature branch for every change, e.g. `feature/create-challenge-form`.
- **Pull requests:** every PR needs **1 approving review** from a teammate. `main` is protected; no direct pushes.
- **Reviews:** respond to review requests within one working day.
- **Tasks and bugs:** tracked in Asana. Every task has one owner and a due date. Bugs include steps to reproduce and a priority (P1 blocks the demo, then P2, P3).
- **Stand-ups:** async in Slack: what I did, what's next, anything blocking me.
- **Secrets:** only in `.env` and Vercel settings, never in code.

## Testing

The QA & Release Lead keeps the test checklist in `/docs` (feature, steps, expected result, pass/fail, device).

- Every must-have is tested on **phone, tablet and laptop** in **Chrome and Safari**.
- **Security test:** signed in as a student in Class 1, try to read Class 2's challenges, answers and students. Every attempt must return no data. This test is re-run after every security change.
- Final regression test before code freeze; only P3 bugs may remain open.

## Timeline

| When | Phase | Key date |
|------|-------|----------|
| Mon Oct 26 | Kickoff | Teams and roles confirmed |
| Oct 26 – 30 | Week 1: Plan and design | Wireframes, repo, Supabase project |
| Nov 2 – 6 | Week 2: Build the core | **First deploy by Wed Nov 4** |
| Nov 9 – 13 | Week 3: Build features | Mid-project check-in with APS |
| Nov 16 – 20 | Week 4: Connect and test | **Feature complete Fri Nov 20** |
| Nov 23 – 27 | Week 5: Light polish (Thanksgiving) | **Code freeze Wed Nov 25** (tag `v1.0`) |
| Nov 30 – Dec 4 | Demo prep | Script, slides, backup video, dry run |
| Nov 30 – Dec 11 | Demos | 15–20 min team demo |
| Fri Dec 11 | Project ends | Reflections and hand-over |

## Team

| Role | Name | Owns |
|------|------|------|
| Project Manager (Scrum Lead) | _TBD_ | Asana board, weekly check-ins, scope and demo |
| UX/UI Designer | _Kinjal_ | User research, Figma wireframes and prototype, accessibility |
| Frontend Developer | _Arun Babu Mandaloju_ | React screens and responsive layout |
| Backend & Data Developer | _Asima_ | Database, sign-in, security rules, seed data |
| QA & Release Lead | _Ojaswi Cheekati_ | Testing, GitHub repo, Vercel deploys, README |

---

**APS Data Technologies × Judson University** · Fall 2026 Internship Program
