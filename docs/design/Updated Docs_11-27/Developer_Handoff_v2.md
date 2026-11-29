# STEM Challenge Hub – Developer Handoff (v2)

Design handoff for the React + Vite app (Supabase backend, Vercel hosting), based on the final Figma v2 prototype.
The **user journeys** are in `Flow_Document_v3_Demo.md`. This file covers what you need to build them: references, screens, layouts, interactions, states, styling, and the prototype shortcuts you should **not** copy.

> **Status:** final demo design for Grade 3rd Math and Grade 7th Science, clickable at laptop, tablet and phone sizes.
> **Last updated:** November 28, 2026
> This is a new file. `Developer_Handoff.md` (v1, Nov 4) is kept as it was.

---

## 0. Required note: click-to-fill in the prototype

**Figma prototypes can't take typing**, so every field in the prototype is filled by **clicking** it:
- **Text fields** (titles, prompts, headings, messages, topics, questions, answer choices, join code): one click fills sample content.
- **Pickers** (grade, subject, grade band, day, difficulty, number of days, dates, time, time zone, question counts, correct answer): each click moves to the next value.
- **Placeholder colour:** placeholders are grey and turn dark once a field is filled.

**In the app**, build these as normal text inputs, textareas, selects and date/time pickers with real validation.

---

## 1. Design references

| What | Where |
|---|---|
| Figma file | https://www.figma.com/design/iFdaUGRpXPbG2bNYZg6gMI (file *STEM Challenge Hub v2 (matches build)*) |
| Final screens (source of truth) | Page **v2 Color Mockups** |
| Wireframes (low fidelity, 15 screens × 3 sizes) | Page **v2 Wireframes** – see `Wireframe_Document_v3.md` |
| Style guide (colors, text styles, display modes) | Page **v2 Style Guide** |
| Components | Page **v2 Components** (Teacher card 21:138, Student card 40:233, Sidebar/Student 40:232, Class banner 23:2784, Join a class box 39:177, Text field 3:23, Form select 23:2802) |
| Clickable demo | Present → flows **Final demo – 3rd Math & 7th Science (Laptop / Tablet / Phone)** (start on the sign-in page 6:3 / 6:558 / 6:727). Skip sign-in: **Teacher dashboard – skip sign-in (Laptop / Tablet / Phone)** (22:1437 / 22:1543 / 22:1627). |
| Demo flow | `Flow_Document_v3_Demo.md` |
| Database fields | `Challenge_Fields_for_Database_v3.md` |
| Design tokens | `tokens_v3.css` (from Figma collections **Build tokens** and **Spacing & radius**) |
| Test notes | `Verification_Notes_v2.md` |

If the prototype link asks for access, set the Figma file to **Anyone with the link can view**.

---

## 2. Screens in the demo

Node IDs are the **laptop** frames. Every frame also exists as `Tablet · …` and `Phone · …` with the same name.

| Area | Screen (Figma name) | Laptop node | Notes |
|---|---|---|---|
| Public | Home – Sign in | 6:3 | Role toggle, email, password. Learning preferences: Default / Color-Blind Friendly / Dyslexia-Friendly. |
| Public | Home – Create account | 6:192 | Role toggle, Display name, Email, Password. Teacher → dashboard, Student → student home. |
| Teacher | Teacher – Dashboard (grade groups) | 22:1437 | K-5 Discovery, 6-8 Builders, 9-12 Innovators with class counts. |
| Teacher | Teacher – K-5 classes / 6-8 classes | 22:1711 / 33:6129 | Class cards with join code + Copy. |
| Teacher | Overlay – Create a class (K-5 / 6-8 / 9-12) | 81:18925 / 81:18936 / 81:18967 | Grade + Subject only. The name is built automatically. |
| Teacher | Teacher – Newly created class (K-5 / 6-8) | 146:28285 / 146:28648 | Empty class page. Published version: 155:29592 / 155:30492. Draft version: 155:30042 / 155:30950. |
| Teacher | Pop-up: Choose a challenge type → Number of challenges → Overlay – Challenge form | 25:3186 → 25:3346 → 81:18444 | Two-column form on laptop/tablet; one scrolling column on phone. |
| Teacher | Overlay – Add class message | 81:18998 | Type (7) + Heading + Message. |
| Teacher | Overlay – Manage class / Delete class confirm | 220:35780 / 220:35808 | Rename, remove student, delete. |
| Teacher | Delete challenge confirm | section 7 | From the challenge card's Delete. |
| Teacher | Daily programs (empty → add → ready → published) | 222:36737 → 222:36947 → 222:37179 → 222:37379 | 6-8: 222:38950 → 222:39164 → 222:39400 → 222:39604 |
| Teacher | Overlay – Create a daily plan | 81:19012 | 11 fields + Total questions. |
| Teacher | Class progress | 225:38119 / 225:38587 | Refresh class updates students and banner stats. |
| Student | Student – My challenges | 41:11737 (signed-in start), 212:35538 / 212:36025 (new classes) | Join a class box, class hero with teacher message, Today's daily challenge card, challenge card. |
| Student | Student – Daily programs (new classes) | 229:38884 / 229:39502 | Question, locked answer, Your progress. |
| Student | Pop-up – Daily answer result | 345:39009 (T 345:39020, P 345:39031) | Correct / wrong variants, toggled by data. |
| Student | Overlay – Message from your teacher | 217:35783 | Opens once per class message. |
| Student | Student – My Journey | 230:38870 | One card per joined class. |

---

## 3. Responsive layouts

| Frame | Figma size | Use for widths | Navigation | Content |
|---|---|---|---|---|
| Phone | 375 × 812 | < 768 px | **Top band** under the top bar (nav + class list wrap). Students: Join a class box in the band. | One column, 16 px side padding |
| Tablet | 768 × 1024 | 768–1199 px | Same top band | One column, 24 px side padding. Card grids use 2 columns. |
| Laptop | 1440 × 900 | ≥ 1200 px | **Left sidebar** 248 px | Main column up to 1100 px |

- **Navigation stack (tablet / phone):** the top band and page content form **one vertical stack** (Figma: *Body stack*, 24 px gap). Content must start below the band even when the class list wraps onto more lines. Don't absolutely position content under the band.
- **Form pop-ups:**
  - Create a daily plan: 3 field columns on laptop, 2 on tablet, 1 on phone.
  - Challenge form: 2 columns on laptop and tablet, 1 on phone.
  - Phone pop-ups scroll inside the pop-up.
- **Text wrapping:** all text wraps inside its container. Nothing is clipped or truncated at any size.
- **Small pop-ups:** the result pop-up is 380 px wide (343 px on phone), centered over a dimmed backdrop.

---

## 4. Interactions and rules

**Teacher – classes**
- **Create class:** pick Grade and Subject. A 6-character join code is created. The class appears on the grade-group page, in the sidebar or top band, and in the dashboard count.
- **Manage class:** rename, remove a student, delete class. *Delete class* always opens a confirm pop-up; after confirming, the class disappears everywhere.
- **Class banner stats:** "{n} curious mind(s) · {n} active challenge(s) · Endless possibilities". New students show up after **Refresh class**.

**Teacher – challenges**
- **Flow:** Create a challenge → choose type (*Daily program* or *Individual challenge*) → number of challenges (1–30) → "Challenge 1 of N".
- **Publish now:** ticked means published, unticked means draft.
- **Card actions:** Unpublish / Edit / Delete. Delete asks for confirmation.
- **Student card:** the grade-band tag isn't shown on student cards.

**Teacher – class message**
- **Form:** 7 types, each with an icon; Heading and Message are required.
- **Teacher side:** saving shows the message in the class banner.
- **Student side:** students see it in the class hero, plus a one-time "Message from your teacher" pop-up on their class page or daily programs page.

**Teacher – daily programs**
- **Create a daily plan:** saving builds the schedule summary on the program card.
- **Add a question:** fields are Day, Difficulty, Topic, Question, Answer choices, Correct answer. *Question plan (x of N added)* uses the planned total.
- **Publish:** makes the program visible to students. After a student answers, the program is locked.

**Student – join**
- Enter the 6-character code → **Join class**.
- After joining, go to the class's **Daily programs** page when a published program exists; otherwise go to the class page.
- Wrong code shows "Invalid Join Code". Joining twice doesn't duplicate the class.

**Student – daily answer**
- **One answer, locked:** select an option → **Submit answer**. The answer is saved and locked (no second chance). The options become read-only and the button reads "Answer saved".
- **Result pop-up:**
  - right answer: check badge with confetti, "Correct! Great job!";
  - wrong answer: "?" badge, "Not quite right", "Need help? Ask your teacher. They can walk you through this one."
- **Feedback rules:** there is no hint in daily programs. Feedback is never red: green for right, orange (`--color-warning`) for wrong, and always text plus an icon.
- **Your progress:** questions answered, days completed on time, current streak, longest streak, score (x / y correct). All of these are calculated.
- **Daily card:** the class page shows **Today's daily challenge** with *Start daily challenge →* when a program is published.

**Student – challenge tabs (My challenges):**
- *All challenges* = published challenges in the class; *Ready to explore* = published challenges with no saved answer from this student; *Answers shared* = published challenges with a saved answer. Ready + Answers shared = All.
- Counts come from the database (published challenges joined with the student's `attempts`), never stored totals. Drafts and unpublished challenges never count.
- A submitted challenge moves to *Answers shared*; updating the answer doesn't move it back. A newly published challenge appears in *Ready to explore*.
- Keep the just-submitted card on screen until the student changes tab, so the result and feedback are visible.
- Empty tab messages: Ready → "You've answered every challenge in this class. Nice work! Find your answers under Answers shared."; Answers shared → "No answers shared yet. Pick a challenge under Ready to explore."
- The hero bubble ("N challenges to explore") uses the Ready to explore count.
- In the Figma prototype this is wired for **Grade 3rd Math** (laptop, tablet, phone); other demo classes keep static counts.

**Student – individual challenge:** students can update their answer. A wrong answer shows the hint only, with no "Correct!" text. A right answer shows "Correct!" and the optional teacher feedback.

**Dialogs:**
- Opening: they open over a dimmed backdrop.
- Closing: they close with the button, the ×, a click on the backdrop, or **Esc**. Clicking inside the dialog never closes it.
- Focus: focus moves into the dialog when it opens and returns to the trigger button when it closes.

**Accessibility:**
- Every control works with the keyboard and shows the focus ring (`--focus-ring`).
- Status is never shown by colour alone.
- Display modes come from the Style Guide: Color-Blind Friendly (`data-display-mode="color-blind"`) and Dyslexia-Friendly (Verdana, letter spacing 0.56 px, line height 1.7).

---

## 5. Prototype shortcuts: don't copy these into the app

| In the prototype | Build it like this |
|---|---|
| **Fields fill by clicking** (sample text or the next value). | Real inputs, selects and date/time pickers with validation. Show required-field errors on submit. |
| **Fixed join codes** (KQ7M2D for the new K-5 class, BX4R9T for the new 6-8 class). Clicking the join box fills the code of a class you created. | Generate a unique 6-character code per class. The student types it in and the app looks it up. |
| **One "new class" per grade group**, with demo content (Fraction pizza, States of matter, Math warm-up week, Science starter week). | Unlimited classes, all content from the database. |
| **One shared daily-plan form.** Saving copies the summary, schedule line and counts to the current class (3rd Math or 7th Science only). | Store plan fields per program. |
| **Create an account fills a fixed demo account** (Ms. Rivera / Avery B.) and signs straight in. | Real sign-up with Supabase Auth: validation, unique email, password rules, email confirmation if wanted. |
| **Student answer options A–D are fixed to the sample question.** The teacher's *Correct answer* choice changes only the letter used for grading. | Render the choices the teacher entered. Grade by choice id, never by position. Shuffle choice order per student if wanted. |
| **Counts and stats are set by click actions** (banner stats, progress, streak). | Calculate from the database (`attempts`, `daily_answers`). Don't store totals. |
| **One student** (Avery B.) and one teacher (Ms. Rivera). | Real accounts with Supabase Auth. Sign-in must match the account's role. |
| **Prototype state resets** when the prototype restarts. | Everything persists in Supabase. |

---

## 6. Screen states

| State | Where | What to show |
|---|---|---|
| Empty class | Teacher class page | "Your next great question starts here" + **Create a challenge** |
| No daily program | Teacher / student daily pages | "No daily programs yet. Create one…" / "Your teacher hasn't published one for this class." |
| No students | Class progress | "Waiting for students · Share class code …" |
| Unfilled field | All forms | Grey placeholder ("Click to add a topic"…); in the app, a normal placeholder plus a required-field error on submit |
| Wrong join code | Join a class | "Invalid Join Code" |
| Answer saved (locked) | Student daily | "Answer saved · Correct!" (green) / "Answer saved · Not correct. Ask your teacher for help." (orange) |
| Result | Student daily | Correct / wrong pop-up (section 4) |
| Delete confirm | Class, challenge | Confirm pop-up naming the item |
| Message pop-up | Student | Once per message |

---

## 7. Styling

All values are in **`tokens_v3.css`**. Names match the Figma variables 1:1 (`color/primary` → `--color-primary`).

1. Copy `tokens_v3.css` to `src/styles/`, then `import './styles/tokens_v3.css'` in `src/main.jsx`.
2. Load Inter (link in the file header). Headings use Trebuchet MS in the build; Figma shows them in Inter.
3. Use variables only:
   - colours and gradient: `var(--color-ink)`, `var(--gradient-primary)`;
   - type: `font: var(--text-h2)`;
   - spacing and radius: `var(--space-4)`, `var(--radius-control)`.

**Key values:**
- Colours:
  - primary `#2451D4`, primary gradient `#315BDC → #6545CF`;
  - ink `#0F172A`, muted `#475569`, page `#F8FAFF`;
  - danger `#B4493A`, success `#166534`, warning `#C2410C`.
- Radius: controls 10 px, cards 30 px, pills 999 px.
- Spacing: page 24 px.

If a token changes, update **both** the Figma variable and `tokens_v3.css`.

---

## 8. Test status

See `Flow_Document_v3_Demo.md` → *Test status* and `Verification_Notes_v2.md`.

**Clicked through in the browser (final release check, Nov 27)**
- Laptop, tablet and phone: Grade 3rd Math and Grade 7th Science, both the **daily challenge** and the **individual challenge**, in one session per size.
- Create an account: laptop (teacher + student), tablet (teacher), phone (teacher + student).

**Teacher tools (Nov 28), laptop, tablet and phone:** Refresh class, Manage class (rename, remove student, delete class) and Delete challenge (cancel + confirm). Three prototype bugs found in this run were fixed (wrong Delete class confirm on tablet/phone, banner not updating after Remove student, phone Grade picker out of sync).

**Full-function run (Nov 28):** after the latest fixes, every function was clicked through again on laptop, tablet and phone from the sign-in page: sign in / sign out, create account, Create a class pickers (full grade range and Engineering), challenge publish / draft / unpublish / delete, class message, daily plan, joining both classes, right and wrong answers for both the daily question and the challenge, My Journey colours, Class progress with the answer column, and Manage class (rename, remove student, delete class). Full matrix: `Verification_Notes_v2.md`.

**For the app:**
- Grade options per grade group: K-5 = Kindergarten, Grade 1st–5th; 6-8 = Grade 6th–8th; 9-12 = Grade 9th–12th. Subject options: Math, Science, Technology, Engineering. Use normal selects.
- Sign out must clear the sign-in form; the Create account form must never reuse sign-in values.
- The class progress table needs an *Answer* column (option letter + text) next to the result.
- The Delete class confirm must name the class being deleted, and every count in the banner (students, active challenges) must come from the database so it updates after remove / delete.

---

## 9. Open questions

1. **End date:** entered by the teacher, or calculated from Start date + Number of days?
2. **Class message pop-up:** store "seen" per student, or show it once per device?
3. **Daily answers:** should a teacher be able to reset a student's locked answer?
4. **Message types:** confirm that the build supports all 7 types (Reminder, Materials needed and Celebration are new in Figma).
5. **Hint source for individual challenges:** a stored `hint` column, or generated by the app? (Daily programs have no hint.)
