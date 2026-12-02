# STEM Challenge Hub: Project Workflow Guide

This guide is for new team members. It explains how a feature moves from idea to live site, what each role does at each step, and how the pieces connect. It uses only the tools listed in the [README](../README.md#tech-stack): React, Vite, Supabase, Vercel, Figma, Asana, Slack, GitHub, npm, and Node.js.

## 1. Big picture

| Layer | Tool | Role in the app |
|-------|------|-----------------|
| Design | Figma | Wireframes and prototype for screens |
| Frontend | React + Vite (TypeScript) | Screens in `src/`, talks to Supabase with the public anon key |
| Backend | Supabase (Postgres, Auth, row-level security) | Sign-in, tables, security rules, database functions in `supabase/` |
| Hosting | Vercel | Builds `main` and serves the live site |
| Project management | Asana, Slack, GitHub | Tasks and bugs, stand-ups, code and pull requests |

Data path: **Browser → React app (Vite) → Supabase (Auth + Postgres with RLS) → back to the browser.** There is no separate backend server. The frontend never sees the service-role key. Security is enforced in the database.

### Key folders

| Path | What it contains |
|------|------------------|
| `src/` | React screens and components (`App.tsx`, `components/DailyPrograms.tsx`, `lib/supabase.ts`) |
| `supabase/` | SQL migrations, numbered in run order (`01_schema.sql` … `12_…`) |
| `tests/` | Automated tests run with `node --test` (one file per feature) |
| `docs/` | Design system, database guide, and the QA test checklist |
| `.github/` | Pull request template |
| `.env` (local only) | `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`. Never committed |

## 2. Workflow steps (four columns)

Each row is one step. Read across to see what each role does. The **Tester** column lists the test cases to run for that step.

| # | Step | UI/UX (Designer) | Frontend (React + Vite) | Backend (Supabase) | Tester (QA & Release) |
|---|------|------------------|-------------------------|--------------------|-----------------------|
| 1 | **Plan the feature** | Write the user goal and the teacher/student steps. Record it in Asana with an owner and due date | Read the request. List the screens and the data each screen needs | List the tables, columns, and access rules it needs (see README access rules table) | Write the expected results for the feature in `docs/qa-test-checklist.md` |
| 2 | **Design the screens** | Build wireframes and prototype in Figma. Check colors, labels, keyboard use, and read-aloud behavior against the README accessibility section | Confirm the design is buildable in React with the existing components and styles (`docs/DESIGN_SYSTEM.md`) | Confirm the design does not need data the database cannot protect | Review the design for test cases: empty states, errors, long text, small screens |
| 3 | **Create the branch** | Share the Figma link in Asana | `git checkout -b feature/<name>` from `main` (for example `feature/create-challenge-form`) | Same branch rule applies to `supabase/` changes | Confirm the branch name matches the Asana task |
| 4 | **Write the database change** | Nothing | Nothing | Add a new numbered migration in `supabase/`. Enable RLS on every new table. Add policies. Run it in the Supabase SQL editor on the project in order, and note it in the PR | Write security test cases for the new table (student in Class 1 cannot read Class 2) |
| 5 | **Write the database tests** | Nothing | Nothing | Add or update tests in `tests/` and run `npm run test:daily-db` (or the matching `test:*-db` script) | Check that the test cases in the checklist match the migration rules |
| 6 | **Build the screen** | Check the built screen against Figma. Check text size, contrast, and keyboard order | Write React components in `src/`. Use Supabase JavaScript SDK calls (`supabase.from(...)`, `supabase.rpc(...)`) for data. Handle loading, error, and empty states | Confirm the function or table the screen calls exists and returns the expected columns | Note expected screen behavior for each state in the checklist |
| 7 | **Run it locally** | Open the design and the running app side by side | Run `npm install` once, then `npm run dev` and open `http://localhost:5173`. For phone checks run `npm run dev -- --host 0.0.0.0` and open the Network URL | Confirm the local `.env` points at the team's Supabase project | Start manual test cases from the checklist on the local URL |
| 8 | **Run the automated tests** | Nothing | Run the matching UI test: `npm run test:daily-ui`, `test:challenge-form`, `test:class-order`, `test:auth-role`, `test:auth-illustration`, or `test:profile-photos-ui` | Run the matching DB test: `npm run test:daily-db` or `test:profile-photos-db` | Run all relevant test scripts and record pass/fail in the checklist. Fix or report any failure |
| 9 | **Build for production** | Nothing | Run `npm run build` (output to `dist/`), then `npm run preview` to test the production build locally | Confirm production Supabase has every migration the feature needs | Test the preview build with the same cases as step 7 |
| 10 | **Open a pull request** | Attach Figma link and screenshots | Commit with a clear message. Push the branch to GitHub. Open a pull request using `.github/PULL_REQUEST_TEMPLATE.md` | Add migration file names and any manual SQL steps to the PR description | Add the test scripts run and their results to the PR |
| 11 | **Review** | Review the UI against Figma and accessibility rules | Teammate reviews code (**1 approving review required**). Respond within one working day | Teammate reviews SQL and policies. Pay special attention to `with check (true)` or missing RLS | Review test coverage and checklist results |
| 12 | **Merge and deploy** | Nothing | Merge to `main`. Vercel builds and deploys to Production automatically. Pull requests get Preview deployments | Run any new migration in the production Supabase project before or with the deploy | Check the live site after deploy (see step 13) |
| 13 | **Verify the live site** | Compare live screens with Figma | Confirm the live build shows the new labels and screens. If not, redeploy Vercel without build cache | Confirm the live database has the migration (SQL editor). Confirm the live Vercel env values match | Run the security test and the main scenarios on phone, tablet, and laptop in Chrome and Safari |
| 14 | **Final regression and freeze** | Sign off on UI | Fix only P1/P2 bugs. P3 may stay open | Re-run security migrations if any changed | Final regression test before code freeze (Wed Nov 25 per README timeline). Only P3 bugs may remain open |
| 15 | **Close the task** | Mark the Asana task done | Update the Asana task with the PR link | Note any SQL that must be re-run on new projects | Record the result and any open bugs in Asana with steps to reproduce and priority |

## 3. How the frontend and backend connect

1. A user signs in with **Supabase Auth** (email and password). Supabase returns a JWT, and the SDK sends it with each request.
2. The React app reads and writes tables through `supabase.from(...)`. Postgres checks the **row-level security** policies on every request. Rows the user cannot access are not returned.
3. Some actions go through **database functions** (RPCs) so the server does the check. Examples from the README:
   - `join_class(code)`: students join a class without being able to read the class first.
   - `submit_answer(challenge_id, answer)`: saves the answer. Multiple-choice answers are checked against `challenge_keys`, which students cannot read.
   - `daily_program_opens_at(...)`: decides when a daily program day unlocks.
4. The app does not decide whether someone is a teacher or a student from a client-selected role. The database decides from the signed-in user.
5. If you change a table or function, update the matching React code, the migration in `supabase/`, and the matching test in `tests/`.

## 4. Key test cases

Use these for the matching feature in the checklist. Each one should have expected result, pass/fail, and device.

### Security (run after every security change)

| ID | Steps | Expected result |
|----|-------|-----------------|
| SEC-1 | Sign in as a student in Class 1. Try to read Class 2's challenges, answers, and students | No data returned |
| SEC-2 | As a student, try to read `challenge_keys` | No access |
| SEC-3 | As a student, try to insert an `answer_attempts` or `challenge_feedback` row for another student | Rejected |
| SEC-4 | As a teacher, try to read or change another teacher's class | No data returned |

### Daily programs

| ID | Steps | Expected result |
|----|-------|-----------------|
| DP-1 | Teacher creates a program, plans difficulty totals, adds questions, and publishes | Program saved and visible to enrolled students |
| DP-2 | Student opens a program before Day 2 time | Day 2 questions are not shown |
| DP-3 | Student answers a question on an unlocked day | Answer saved and streak updated |
| DP-4 | Teacher edits questions after a student has answered | Edit blocked |
| DP-5 | Student views the program header | Shows the program length only (not unlocked days) |

### Challenges and feedback

| ID | Steps | Expected result |
|----|-------|-----------------|
| CH-1 | Teacher creates a multiple-choice challenge with 2–6 unique choices | Saved. Duplicate or missing choices are rejected |
| CH-2 | Student submits a multiple-choice answer | Correct/incorrect shown immediately |
| CH-3 | Student submits a short answer | Saved as pending. Result shown only after teacher review |
| CH-4 | Teacher evaluates a short answer | Student sees the result |

### Classes and accounts

| ID | Steps | Expected result |
|----|-------|-----------------|
| CL-1 | Student enters a wrong join code | Error shown |
| CL-2 | Student joins the same class twice | No duplicate enrollment |
| AU-1 | Sign up, sign in, sign out, and switch account type | Correct screens for each role |

Scenario-level steps are in [README Testing Guide](../README.md#testing-guide) (Scenarios 1–15).

## 5. Commands cheat sheet

| Purpose | Command |
|---------|---------|
| Install packages | `npm install` |
| Run locally | `npm run dev` (http://localhost:5173) |
| Run on phone/tablet (same Wi-Fi) | `npm run dev -- --host 0.0.0.0` |
| Production build | `npm run build` |
| Preview production build | `npm run preview` |
| Daily programs (database) | `npm run test:daily-db` |
| Daily programs (UI) | `npm run test:daily-ui` |
| Challenge form (UI) | `npm run test:challenge-form` |
| Class order (UI) | `npm run test:class-order` |
| Sign-in role (UI) | `npm run test:auth-role` |
| Sign-in illustration (UI) | `npm run test:auth-illustration` |
| Profile photos (database) | `npm run test:profile-photos-db` |
| Profile photos (UI) | `npm run test:profile-photos-ui` |

Never put keys in code. Keep them only in `.env` and Vercel environment variables.

## 6. Who to ask

| Topic | Owner (from README team table) |
|-------|--------------------------------|
| Figma, wireframes, accessibility | UX/UI Designer |
| React screens, layout | Frontend Developer |
| Database, sign-in, security rules, seed data | Backend & Data Developer |
| Tests, GitHub, Vercel deploys, README | QA & Release Lead |
| Asana board, scope, demo | Project Manager |

Names are marked _TBD_ in the README. Fill them in when the team confirms roles.

## 7. Glossary

- **RLS (row-level security):** database rules that decide which rows each signed-in user can read or change.
- **Migration:** a numbered SQL file in `supabase/` that changes the database. Run in order.
- **RPC / database function:** a Postgres function the app calls, such as `join_class`.
- **Anon key:** the public Supabase key used in the frontend. Safe only because RLS is on.
- **Service-role key:** a secret key that bypasses RLS. Never put it in the frontend.
- **Preview deployment:** a Vercel build for a pull request, separate from the live site.
- **P1 / P2 / P3:** bug priority. P1 blocks the demo.
