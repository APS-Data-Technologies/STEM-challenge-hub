# STEM Challenge Hub – Design (Figma v2, final demo)

UI/UX design package for **STEM Challenge Hub**: a web app where teachers create classes, individual challenges and daily programs, and students join with a class code and answer. The design matches the developer's build (React + Vite, Supabase, Vercel).

**Last updated:** November 28, 2026

**Created By :** Kinjal Bhatt
**Designer:** UI/UX intern, Fall 2026 internship (APS Data Technologies with Judson University)

\---

## 1\. Links

|**What**|**Link / location**|
|-|-|
|Figma file|https://www.figma.com/design/iFdaUGRpXPbG2bNYZg6gMI (*STEM Challenge Hub v2 (matches build)*)|
|Clickable prototype – Laptop|https://www.figma.com/proto/iFdaUGRpXPbG2bNYZg6gMI/?node-id=6-3\&starting-point-node-id=6%3A3\&scaling=scale-down\&hide-ui=1|
|Clickable prototype – Tablet|https://www.figma.com/proto/iFdaUGRpXPbG2bNYZg6gMI/?node-id=6-558\&starting-point-node-id=6%3A558\&scaling=scale-down\&hide-ui=1|
|Clickable prototype – Phone|https://www.figma.com/proto/iFdaUGRpXPbG2bNYZg6gMI/?node-id=6-727\&starting-point-node-id=6%3A727\&scaling=scale-down\&hide-ui=1|
|Final screens|Figma page **v2 Color Mockups**|
|Wireframes|Figma page **v2 Wireframes** (15 screens × 3 sizes)|
|Style guide / components|Figma pages **v2 Style Guide** and **v2 Components**|

The prototype links open on the sign-in page. In Figma's Present mode the flows **Final demo – 3rd Math \& 7th Science (Laptop / Tablet / Phone)** are listed first and also start on the sign-in page (pressing Present with nothing selected opens the Laptop one). To skip sign-in, pick **Teacher dashboard – skip sign-in (Laptop / Tablet / Phone)** from the flow list. If a link asks for access, set the Figma file to **Anyone with the link can view**.

\---

## 2\. Required note: fields are filled by clicking

> \*\*Figma prototypes can't take typing.\*\* Every field in the prototype is filled by \*\*clicking\*\* it:
> - \*\*Text fields\*\* fill in sample content with one click.
> - \*\*Pickers\*\* (grade, subject, dates, time, counts, correct answer…) move to the next value on each click.
> - Grey placeholder text means a field is empty; it turns dark once filled.
>
> In the real app these are normal inputs, textareas, selects and date/time pickers with validation.

All accounts in the prototype are fictional (teacher **Ms. Rivera**, student **Avery B.**). No passwords are stored in these files.

\---

## 3\. The demo in one minute

1. **Teacher** creates an account (or signs in) → creates **Grade 3rd Math** (K-5, code **KQ7M2D**) and **Grade 7th Science** (6-8, code **BX4R9T**).
2. For each class: an **individual challenge** (Fraction pizza / States of matter), an optional **class message**, and a **daily program** with one question (6 × 7 / closest planet to the Sun) → **Publish**.
3. **Student** creates an account (or signs in) → joins with the code → sees the teacher's message pop-up → answers the **daily question** (saved and locked, with a correct or "Need help? Ask your teacher" pop-up) → answers the **individual challenge** → checks **My Journey**.
4. On the Grade 3rd Math class page the student can filter challenges with the tabs **All challenges / Ready to explore / Answers shared**. The counts update when an answer is submitted.

Run the teacher and student parts in the **same prototype session**; restarting the prototype clears everything.

\---

## 4\. Documents

|**File**|**What it is**|**Read it if you are…**|
|-|-|-|
|`README.md`|This overview|everyone|
|`Flow\_Teacher.md`|Teacher journey: account, create class, challenge, class message, daily program, manage class, progress|demoing or building teacher screens|
|`Flow\_Student.md`|Student journey: account, join class, message pop-up, answers, challenge tabs, My Journey|demoing or building student screens|
|`Flow\_Daily\_Challenge.md`|Daily program end to end: plan → question → publish → locked answer → progress|building daily programs|
|`Flow\_Individual\_Challenge.md`|Individual challenge end to end: create → publish → answer / update → hint → challenge tabs → My Journey|building challenges|
|`Flow\_Document\_v3\_Demo.md`|One-page click-by-click demo script for both classes, plus test status|running the live demo|
|`Wireframe\_Document\_v3.md`|The 15 wireframe screens at 3 sizes, layout rules, node IDs|checking layout|
|`Developer\_Handoff\_v2.md`|Screens, responsive rules, interactions, states, prototype shortcuts *not* to copy, open questions|developer|
|`Challenge\_Fields\_for\_Database\_v3.md`|Fields for classes, messages, challenges, daily programs, answers|developer / database|
|`tokens\_v3.css`|Design tokens (colours, type, spacing, radius, components) from the Figma variables|developer|
|`Verification\_Notes\_v2.md`|Test coverage per screen size and the fix log|QA / PM|

Older versions (`Flow\_Document\_04`, `Flow\_Document\_v2`, `Developer\_Handoff.md`, `Wireframe\_Document.md`, `Wireframe\_Document\_v2.md`, `tokens.css`, `tokens\_v2.css`, `Challenge\_Fields\_for\_Database.md` / `\_v2`) are kept unchanged for history. The newest version of each document is the one listed above.

Suggested repo location: `dev-kinjal/docs/design/v2/`.

\---

## 5\. Screen sizes

|**Size**|**Frame**|**Navigation**|
|-|-|-|
|Laptop|1440 × 900|Left sidebar|
|Tablet|768 × 1024|Top band under the top bar|
|Phone|375 × 812|Top band (items wrap)|

Content order is the same on every size; only the columns and the navigation position change.

\---

## 6\. Using the tokens

```css
/\* src/main.jsx \*/
import './styles/tokens\_v3.css';

/\* any component \*/
.button-primary { background: var(--gradient-primary); border-radius: var(--radius-control); }
.answer-wrong   { color: var(--color-warning); }   /\* orange, never red \*/
```

Load the Inter font (link at the top of `tokens\_v3.css`). Token names match the Figma variables 1:1.

\---

## 7\. Test status (Nov 28, 2026)

|**Size**|**Create an account**|**Grade 3rd Math (daily + individual)**|**Grade 7th Science (daily + individual)**|
|-|-|-|-|
|Laptop|✅|✅|✅|
|Tablet|✅|✅|✅|
|Phone|✅|✅|✅|

Teacher tools (Refresh class, Manage class rename / remove student / delete class, Delete challenge) were also clicked through on laptop, tablet and phone (Nov 28).

**Full-function run (Nov 28):** after the latest fixes, every function was clicked through again on laptop, tablet and phone from the sign-in page: sign in / sign out, create account, Create a class pickers (full grade range and Engineering), challenge publish / draft / unpublish / delete, class message, daily plan, joining both classes, right and wrong answers for both the daily question and the challenge, My Journey colours, Class progress with the answer column, and Manage class (rename, remove student, delete class). Details, the full test matrix and the fix log are in `Verification\_Notes\_v2.md`.

**Challenge tabs (Nov 28):** on the Grade 3rd Math student page the tabs filter the list and update on **Submit answer**:

|**Tab**|**Shows**|**Before answering**|**After answering**|
|-|-|-|-|
|All challenges|Every published challenge|1 card|1 card (with the saved answer)|
|Ready to explore|Published, not answered yet|1 card|Empty message|
|Answers shared|Answered (answer can still be updated)|Empty message|1 card|

The hero bubble changes from "1 challenge to explore" to "0 challenges to explore". The card stays on screen right after submitting so the result is visible. Clicked through on phone; laptop and tablet use the same wiring. Other demo classes keep static counts.

**Phone tip:** if a button doesn't respond right after a new page opens, scroll the page a little and click again.

\---

## 8\. Build notes (prototype vs. real app)

* The prototype shows one new class per grade group with fixed codes. **The app must allow unlimited classes in K-5, 6-8 and 9-12**, each with a unique 6-character code.
* Create account / Sign in use fixed demo accounts in the prototype; the app uses Supabase Auth with real validation.
* Counts, streaks and scores are set by click actions in the prototype; the app calculates them from the database.
* Challenge tabs: *Ready to explore* = published challenges with no saved answer from this student; *Answers shared* = published challenges with a saved answer; Ready + Answers shared = All. Drafts never count. Rules and empty-tab messages: `Developer\_Handoff\_v2.md` → section 4.
* Full list: `Developer\_Handoff\_v2.md` → section 5, *Prototype shortcuts: don't copy these into the app*.

