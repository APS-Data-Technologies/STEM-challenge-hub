# STEM Challenge Hub – Wireframe Document (v3)

**Figma file:** *STEM Challenge Hub v2 (matches build)*, page **v2 Wireframes**
https://www.figma.com/design/iFdaUGRpXPbG2bNYZg6gMI
**Last updated:** November 28, 2026

**Created By:** Kinjal Bhatt
**Related docs:** `README.md`, `Flow\_Teacher.md`, `Flow\_Student.md`, `Flow\_Daily\_Challenge.md`, `Flow\_Individual\_Challenge.md`, `Flow\_Document\_v3\_Demo.md`, `Developer\_Handoff\_v2.md`, `tokens\_v3.css`

This is a new file. `Wireframe\_Document\_v2.md` and `Wireframe\_Document.md` are kept as they were. **New in v3:** screen 15 *Create account* (all three sizes), and a *New here? Create an account* link on screen 01. **Updated Nov 28:** screen 11 now shows the challenge tabs row (*All challenges / Ready to explore / Answers shared*) above the challenge card on all three sizes (nodes 457:10, 457:19, 457:28).

The wireframes are **low fidelity**: grayscale boxes, real labels, no colors, icons or illustrations. They show layout and content order for the 15 screens of the final demo at three sizes. Visual design is on the **v2 Color Mockups** page, and the clickable prototype runs from there.

> \*\*Required note:\*\* Figma prototypes can't take typing, so every field in the clickable prototype is filled by \*\*clicking\*\* it. Text fields fill in sample content, and pickers move to the next value on each click. The wireframes show the filled values so the layout is easy to read.

\---

## 1\. Frame sizes and layout rules

|**Size**|**Frame**|**Navigation**|**Content**|
|-|-|-|-|
|Laptop|1440 × 900|Left **sidebar** (240–248 px): app name, page nav, class list. Students also get the *Join a class* box here.|Main column, 32 px padding. Cards in 2–3 column grids. Form pop-ups up to 900 px wide, with two or three field columns.|
|Tablet|768 × 1024|**Top band** under the top bar: app name, page nav (wraps), class list (wraps). Students also get the *Join a class* box here.|One column, 24 px padding. Card grids use 2 columns. Form pop-ups up to 720 px wide, two field columns.|
|Phone|375 × 812|Same **top band** as tablet. Long lists wrap onto extra lines.|One column, 16 px padding. Everything stacks. Pop-ups are 343 px wide with one field column and scroll when long.|

All sizes have a 56 px top bar in the wireframes (67 px in the mockups) with the breadcrumb on the left and the profile menu on the right.

**Rules that apply at every size**

* **Same content order:** the content order never changes between sizes. Only the columns and the navigation position change.
* **Content below the navigation:** on tablet and phone, the top band and the page content sit in one vertical stack, so the content always starts below the navigation, even when the class list wraps onto more lines.
* **Long text wraps:** long text wraps inside its card and is never cut off.
* **Pop-ups:** they open over a dimmed backdrop. Clicking the backdrop or the × closes them. Clicking inside a pop-up never closes it.

\---

## 2\. Screen list

Node IDs are in the v2 file. Each size has its own section: **Laptop wireframes** (369:2), **Tablet wireframes** (370:2) and **Phone wireframes** (371:2).

|**#**|**Wireframe**|**Laptop**|**Tablet**|**Phone**|**Mockup (laptop)**|
|-|-|-|-|-|-|
|01|Sign in|369:3|370:3|371:3|6:3|
|02|Teacher dashboard (grade groups)|369:31|370:30|371:30|22:1437|
|03|Grade group + Create class pop-up|369:70|370:70|371:66|22:1711 + 81:18925|
|04|Class: Challenges (join code, banner with message, challenge card)|369:137|370:138|371:127|155:29592|
|05|Create challenge form (Challenge 1 of 1)|369:206|370:208|371:192|81:18444|
|06|Manage class (rename, remove student, delete)|369:271|370:274|371:257|220:35780|
|07|Add class message|369:317|370:321|371:304|81:18998|
|08|Create a daily plan (11 fields + total)|369:364|370:369|371:352|81:19012|
|09|Add a question + Publish|369:444|370:450|371:433|222:36947|
|10|Class progress|369:507|370:514|371:496|225:38119|
|11|Student: My challenges (message, daily card, tabs, challenge)|369:544|370:552|371:533|212:35538|
|12|Student: Daily programs (question, locked answer, progress)|369:596|370:605|371:586|229:38884|
|13|Answer result pop-up (correct / wrong)|369:645|370:655|371:636|345:39009|
|14|Student: My Journey|369:694|370:705|371:685|230:38870|
|15|Create account|394:3|394:37|394:70|6:192|

A "read me" note at the top of the page (371:723) explains the wireframes and repeats the click-to-fill note.

\---

## 3\. Screen notes

**01 Sign in**

* Contents: role toggle (Teacher / Student), Email, Password, Sign in.
* Laptop: the hero illustration sits beside the form.
* Tablet and phone: the illustration sits above the form.
* Clicking Email and Password fills the fictional demo account.
* *New here? Create an account* opens screen 15.

**02 Teacher dashboard**

* Contents: page header plus three grade-group cards (K-5 Discovery, 6-8 Builders, 9-12 Innovators), each with a class count and *View classes*.
* Columns: 3 on laptop, 2 on tablet, 1 on phone.

**03 Grade group + Create class**

* The grade-group page lists class cards, each with a join code and *Copy*.
* *+ Create a class* opens a small pop-up with **Grade** and **Subject**. Both are click-to-cycle pickers. Grade covers the whole group (K-5: Kindergarten–Grade 5th; 6-8: Grade 6th–8th; 9-12: Grade 9th–12th); Subject covers Math, Science, Technology and Engineering.
* *Create class* adds a card and a sidebar / top-band item.

**04 Class: Challenges**

* Contents, top to bottom:

  * current class card with the join code;
  * header with *+ Create a challenge*, *Manage class* and *Refresh class*;
  * class banner with stats and the saved class message;
  * tabs (Active / Drafts / Completed);
  * challenge cards with *Unpublish / Edit / Delete*.

**05 Create challenge**

* Three steps: choose a type (*Individual challenge*), then the number of challenges (1), then this form.
* Fields:

  * title, prompt, subject, grade band;
  * answer choices and the correct answer;
  * optional feedback;
  * *Publish now*.
* Columns: two on laptop and tablet. On phone it is one column that scrolls.

**06 Manage class**

* Rename (click the name), the student list with *Remove*, and a danger zone with *Delete class*.
* *Delete class* opens a confirm pop-up.

**07 Add class message**

* *Message type* cycles through 7 types; *Heading* and *Message* fill on click.
* *Save for students* shows the message in the class banner. Students get it as a pop-up once.

**08 Create a daily plan**

* Fields: Title, Subject, Grade band, Number of days, Start date, **End date**, Daily opening time, Time zone, Easy / Medium / Hard.
* A *Total questions* line adds up Easy, Medium and Hard.
* Columns: three on laptop, two on tablet, one on phone.

**09 Add a question + Publish**

* The program summary card (subject · band · days, schedule line, Draft / Publish) sits above the *Add a question* form.
* Form fields: Day, Difficulty, Topic, Question, Answer choices, Correct answer.
* *Save question* adds the question to the plan, then *Publish* makes the program visible to students.

**10 Class progress**

* Contents: the student list and the daily-program progress table.
* New students appear after *Refresh class*.
* On phone the table becomes a stacked list.

**11 Student: My challenges**

* Contents, top to bottom:

  * class title;
  * hero with the teacher's message;
  * **Today's daily challenge** card (*Start daily challenge →*);
  * challenge card with A–D options and *Submit answer*.
* Tabs above the list: **All challenges** (every published challenge), **Ready to explore** (not answered yet), **Answers shared** (answered). Each tab filters the list and shows its count. An empty tab shows a one-line message instead of a card.

**12 Student: Daily programs**

* Contents: program summary, question card (A–D, *Submit answer*), and *Your progress* below.
* After submitting, the answer is saved and locked.

**13 Answer result pop-up**

* Correct: check badge with confetti and "Correct! Great job!"
* Wrong: "?" badge, "Not quite right" and "Need help? Ask your teacher."
* Both close with *Got it*.

**14 Student: My Journey**

* One card per joined class with challenge results and daily-program progress.
* Result colors: Correct green, Incorrect orange, Not started grey.
* Columns: 2 on laptop and tablet, 1 on phone.

**15 Create account**

* Same layout as Sign in. Contents: role toggle (Teacher / Student), **Display name**, Email, Password, *Create account*, and *Already have an account? Sign in*.
* In the prototype each field fills on click (Ms. Rivera / teacher1@example.com or Avery B. / student01@example.com, depending on the role).
* *Create account* goes to the teacher dashboard or the student home.

\---

## 4\. Click paths

The full click-by-click paths are in **`Flow\_Teacher.md`**, **`Flow\_Student.md`**, **`Flow\_Daily\_Challenge.md`** and **`Flow\_Individual\_Challenge.md`**. The one-page demo script is **`Flow\_Document\_v3\_Demo.md`**.

Short version: Sign in (or Create account) → Dashboard → grade group → Create class → class page → Create challenge → Add class message → Daily programs → Create daily plan → Save plan → Add a question → Publish → Sign out → Student sign in → click the join box → Join class → answer → result pop-up → My challenges → My Journey.

