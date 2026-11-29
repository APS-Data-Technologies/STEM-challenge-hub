# STEM Challenge Hub – Demo Flow Document (v2)

**Demo classes:** Grade 3rd Math (K-5) and Grade 7th Science (6-8)
**Prototype:** Figma file *STEM Challenge Hub v2 (matches build)*
**Last updated:** November 28, 2026

**Created By:** Kinjal Bhatt
**Related docs:** `README.md`, `Flow\_Teacher.md`, `Flow\_Student.md`, `Flow\_Daily\_Challenge.md`, `Flow\_Individual\_Challenge.md`, `Developer\_Handoff\_v2.md`, `Wireframe\_Document\_v3.md`, `tokens\_v3.css`, `Verification\_Notes\_v2.md`

This document walks through the final demo click by click. A teacher creates two classes and, for each one, a challenge, a class message and a daily program. A student then joins with the class code and answers.

\---

## Required note: fields are filled by clicking

> \*\*Figma prototypes can't take typing.\*\* Every text field in this prototype is filled by \*\*clicking it\*\*.
>
> - \*\*Text fields\*\* (title, prompt, heading, message, topic, question, answer choices, join code): one click fills in sample content.
> - \*\*Pickers\*\* (grade, subject, grade band, day, difficulty, time, time zone, correct answer, question counts): each click moves to the next value.
> - \*\*Placeholders:\*\* empty fields show grey "Click to…" text. The text turns dark once the field is filled.
> - \*\*Typing:\*\* if you try to type, nothing happens. Click the field instead.

## Other demo rules

* **One sitting.** Run the teacher steps and the student steps in the same prototype session. Restarting the prototype (reload, or "Restart" in Figma) clears every class, challenge, message and answer.
* **Teacher first.** The class has to exist (and the daily program has to be published) before the student joins.
* **Order of the two classes.** Any order works. Each class keeps its own program summary ("Math · 3-5 · 5 days" / "Science · 6-8 · 5 days").
* **Accounts are fictional.** Clicking Email and Password on the sign-in page fills the demo accounts: teacher Ms. Rivera, student Avery B. They aren't real accounts.
* **Create an account** works too (see Part D). It fills the same fictional accounts and signs straight in.
* **Phone tip:** if a button doesn't respond right after a new page opens (for example *Publish* or an answer option), scroll the page a little and click again. Click pickers at a calm pace (about one click per second) and check the value before moving on.

\---

## How to start

|**Screen size**|**Figma flow (Present → flow list)**|**Starts on**|
|-|-|-|
|Laptop 1440 × 900|**Final demo – 3rd Math \& 7th Science (Laptop)**|Sign-in page|
|Tablet 768 × 1024|**Final demo – 3rd Math \& 7th Science (Tablet)**|Sign-in page|
|Phone 375 × 812|**Final demo – 3rd Math \& 7th Science (Phone)**|Sign-in page|

The Final demo flows are listed first, so pressing Present with nothing selected opens the laptop sign-in page. Sign in as teacher (click **Teacher** → **Email** → **Password** → **Sign in**) to reach the dashboard, or use *Create an account* (Part D). To skip sign-in, pick **Teacher dashboard – skip sign-in (Laptop / Tablet / Phone)** from the flow list.

**Where the navigation is:**

* **Laptop:** left sidebar with Challenges / Class progress / Daily programs and the class list.
* **Tablet and phone:** the same items are in a **top band** under the top bar. The student's *Join a class* box is in the top band too.

\---

## Part A – Teacher: Grade 3rd Math (K-5)

|**#**|**Click**|**What happens**|
|-|-|-|
|A1|Dashboard → **K-5 · View classes**|K-5 classes page (Grade 1st Math, Grade 5th Math).|
|A2|**+ Create a class**|*Create a class* pop-up. Grade starts at "Grade 5th", subject at "Math".|
|A3|Click the **Grade** box 4 times (5th → Kindergarten → 1st → 2nd → 3rd)|Shows "Grade 3rd". Wait for the pop-up to open fully before clicking. The box always shows the grade that will be created: if a click doesn't register, click again until it reads "Grade 3rd".|
|A4|**Create class**|A "Grade 3rd Math" card appears with join code **KQ7M2D**. It is also added to the sidebar or top band. The K-5 count goes up by one.|
|A5|Click the **Grade 3rd Math** card|Class page: join code card, *Challenges* header, class banner.|
|A6|**+ Create a challenge** → **Individual challenge** → **Continue** (1 challenge)|*Challenge 1 of 1* form. Two columns on laptop and tablet, one scrolling column on phone.|
|A7|Click **Challenge title**|Fills the whole sample: **Fraction pizza** – "A pizza is cut into 8 equal slices. Maya eats 3 slices. What fraction of the pizza is left?", Math, 3-5, answers A. 3/8 · B. 5/8 · C. 3/5 · D. 5/3, correct **B. 5/8**.|
|A8|Tick **Publish now** → **Create challenge**|The challenge card shows *Published*. Unpublish / Edit / Delete work (Delete asks for confirmation). Banner: "0 curious minds · 1 active challenge".|
|A9|**Add class message** → click **Message type** (cycles Announcement, Description, Rules, Guidelines, Reminder, Materials needed, Celebration) → click **Heading** → click **Message** → **Save for students**|The message appears in the class banner with its type label and icon.|
|A10|(optional) **Manage class**|Rename the class (click the name), Remove student, or Delete class (confirm pop-up). A deleted class disappears from the dashboard and sidebar.|
|A11|Nav **Daily programs** → **+ Create daily program**|*Create a daily plan* pop-up.|
|A12|Click each field: **Title** (fills "Math warm-up week", Math, 3-5) · Subject · Grade band · Number of days (2/3/5/7/10) · **Start date** · **End date** · Daily opening time · Time zone · Easy / Medium / Hard (0–3 each)|Each field changes on click. *Total questions* adds up Easy + Medium + Hard. Clicking empty space inside the pop-up doesn't close it.|
|A13|**Save plan**|The program card shows the schedule summary, for example "Starts 12/01/2026 at 09:00 AM (America/Chicago) · ends 12/05/2026 · 5 days…". It also shows the question counts ("1 easy · 0 medium · 0 hard") and the line "Math · 3-5 · 5 days".|
|A14|In **Add a question**, click: Day · Difficulty · **Topic** · **Question** · **Answer choices** · **Correct answer**|Fills Multiplication / "What is 6 × 7?" / A. 36 · B. 42 · C. 48 · D. 56. The first click on Correct answer sets **B. 42**; further clicks move through A–D.|
|A15|**Save question**|The question card appears under *Question plan (1 of N added)*. Any empty field is filled with the sample first.|
|A16|**Publish**|Status changes to Published. Students can now see the program.|
|A17|**Class progress** (later, after the student answers) → **Refresh class**|*Student results* shows Avery B. with the challenge **Answer** (e.g. "B. 5/8") and result. The banner updates: "1 curious mind · 1 active challenge". The daily table shows Avery B.'s score. On tablet and phone, *Class progress* is in the top band.|

## Part B – Teacher: Grade 7th Science (6-8)

Same steps as Part A, with these differences:

|**#**|**Click**|**What happens**|
|-|-|-|
|B1|Dashboard → **6-8 · View classes** → **+ Create a class**|Grade starts at "Grade 6th".|
|B2|Click **Grade** once ("Grade 7th") and **Subject** once ("Science") → **Create class**|"Grade 7th Science" card with join code **BX4R9T**.|
|B3|Challenge: click **Challenge title**|**States of matter** – "What happens to water molecules when ice melts?", correct **B. They move faster and spread apart**.|
|B4|Daily plan: click **Title**|"Science starter week", Science, 6-8.|
|B5|Add a question: click the fields|Solar system / "Which planet is closest to the Sun?" / A. Venus · B. Earth · C. Mercury · D. Mars. The first click on Correct answer sets **C. Mercury**.|

## Part C – Student: join and answer

|**#**|**Click**|**What happens**|
|-|-|-|
|C1|Profile menu (top right) → **Sign out**|Sign-in page.|
|C2|**Student** → click **Email** → click **Password** → **Sign in**|Student home (Avery B.).|
|C3|Click the **Join a class** box|**KQ7M2D** appears. If 7th Science also exists and you click again, **BX4R9T** appears.|
|C4|**Join class**|The class is added to the class list. If its daily program is published, the student lands on **Daily programs** with today's question. Otherwise they land on the class page. Clicking *Join class* without clicking the box first also works.|
|C5|(automatic)|If the teacher saved a class message, a **Message from your teacher** pop-up opens once. Click **Got it**.|
|C6|Pick an answer → **Submit answer**|The answer is **saved and locked**: no second chance, the options can't be changed, and the button reads "Answer saved".|
|C7a|Right answer (3rd Math **B. 42** / 7th Science **C. Mercury**)|Pop-up: green check with confetti, **"Correct! Great job!"** The line under the question reads "Answer saved · Correct!" (green).|
|C7b|Wrong answer|Pop-up: orange "?", **"Not quite right — Need help? Ask your teacher."** The line under the question reads "Answer saved · Not correct. Ask your teacher for help." (orange).|
|C8|**Your progress** (below the question)|Questions answered 1/1 · Days completed 1 · Current streak 1 day · Longest streak 1 day · Score **1/1 correct** (right) or **0/1 correct** (wrong).|
|C9|Nav **My challenges**|The class page shows the teacher's message in the hero and a **Today's daily challenge** card (*Start daily challenge →* opens the daily question). Below that is the challenge card (Fraction pizza / States of matter).|
|C10|Answer the challenge → **Submit answer**|Correct answer: "Correct! Great job!" with the saved answer. Wrong answer: only the hint is shown (no "Correct!" text).|
|C10a|(Grade 3rd Math) Click the tabs **All challenges / Ready to explore / Answers shared**|Counts update on submit: Ready to explore (1 → 0), Answers shared (0 → 1); hero bubble 1 → 0 challenges to explore. Each tab shows only its cards; an empty tab shows a short message (e.g. "No answers shared yet. Pick a challenge under Ready to explore.").|
|C11|Nav **My Journey**|One card per joined class with challenge results and daily-program progress.|
|C12|Join the second class: click the join box (it shows the other code) → **Join class**|Same steps for the other class.|
|C13|**My Journey** after both classes|Each class card shows its challenge result: **Correct** in green, **Incorrect** in orange, *Not started* in grey.|

## Part D – Create an account (any screen size)

|**#**|**Click**|**What happens**|
|-|-|-|
|D1|Sign-in page → **New here? Create an account**|*Create an account* form.|
|D2|Choose **Teacher** or **Student**|The role is selected.|
|D3|Click **Display name** → **Email** → **Password**|Fills "Ms. Rivera" / teacher1@example.com (teacher) or "Avery B." / student01@example.com (student). Switching the role afterwards updates the name and email.|
|D4|**Create account**|Teacher → teacher dashboard. Student → student home with the *Join a class* box.|
|D5|(optional) **Already have an account? Sign in**|Back to the sign-in page.|

## Publish now (challenge form)

The *Publish now* box is a real toggle: click once to tick (published), click again to untick (draft). It starts unticked for every new challenge.

\---

## Test status (click-through in the browser, Nov 26–28, 2026)

Final release check (Nov 27): every size was run with **both classes in one session**, covering the daily challenge and the individual challenge for each class, plus Create an account.

|**Size**|**Create an account**|**Grade 3rd Math (daily + individual challenge)**|**Grade 7th Science (daily + individual challenge)**|
|-|-|-|-|
|Laptop|✅ Teacher and Student|✅ Class, challenge published, daily plan, question, publish, join, wrong daily answer (orange pop-up), challenge answered|✅ Class, challenge, daily plan, question, publish, join, correct daily answer, wrong challenge answer (hint), My Journey|
|Tablet|✅ Teacher|✅ Class, challenge (Publish now toggle), daily plan, question, publish, join, correct daily answer, wrong challenge answer (hint), My Journey colours|✅ Class, challenge, class message, daily plan, question, publish, join with message pop-up, wrong daily answer (orange), correct challenge answer|
|Phone|✅ Teacher and Student|✅ Class, challenge, daily plan, question, publish, join, correct daily answer (challenge answered in the earlier phone run)|✅ Class, challenge, daily plan, question, publish, join, correct daily answer, correct challenge answer|

Earlier runs (same day) also covered:

* Laptop 3rd Math: class message and the message pop-up on the daily page.
* Tablet 3rd Math: class message, class page with the *Today's daily challenge* card.
* Phone 3rd Math: class message, message pop-up, locked answer, progress 1/1, Fraction pizza answered, My Journey.
* Phone 7th Science: wrong daily answer with orange pop-up, progress 0/1, My Journey.

**How the wiring was checked:** every tablet and phone frame was compared with its laptop frame. All buttons and fields have the same interactions (same variables, same destination screens at the same size). The only structural difference is that the laptop sidebar becomes the top band on tablet and phone.

**Full-function run (Nov 28):** after the latest fixes, every function was clicked through again on laptop, tablet and phone from the sign-in page: sign in / sign out, create account, Create a class pickers (full grade range and Engineering), challenge publish / draft / unpublish / delete, class message, daily plan, joining both classes, right and wrong answers for both the daily question and the challenge, My Journey colours, Class progress with the answer column, and Manage class (rename, remove student, delete class). Full matrix: `Verification\_Notes\_v2.md`.

**Teacher tools, clicked through on all 3 sizes (Nov 28):** Class progress → Refresh class (banner "1 curious mind"), Manage class → Rename ("Save name" → "Saved ✓", banner label updates), Remove student (banner back to "0 curious minds"), Delete class ("Delete this class?" → class removed, other classes untouched), and Delete challenge (Cancel keeps it; *Delete challenge* removes it and the banner shows "0 active challenges").

Picker values (wrap around): K-5 Kindergarten–Grade 5th, 6-8 Grade 6th–8th, 9-12 Grade 9th–12th; Subject Math, Science, Technology, Engineering.

The teacher-tools run found and fixed three bugs (see the fix log in `Verification\_Notes\_v2.md`): Delete class on tablet and phone opened the 6th Technology confirm, the banner didn't update after Remove student, and on phone the Grade box could show a different grade from the one the class was created with. The full-function run then fixed five more: the Grade picker stopped at Grade 2nd and Subject never reached Engineering, My Journey showed *Not started* in orange, Create account showed leftover sign-in values, Sign in failed after Sign out, and the Class progress answer column showed one letter per line.

