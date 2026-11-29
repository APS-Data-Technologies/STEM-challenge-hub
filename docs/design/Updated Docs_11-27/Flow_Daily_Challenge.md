# STEM Challenge Hub – Daily Challenge (Daily Program) Flow

**Prototype:** Figma file *STEM Challenge Hub v2 (matches build)*, page **v2 Color Mockups
Demo classes:** Grade 3rd Math and Grade 7th Science
**Screen sizes:** laptop, tablet, phone (same steps)
**Last updated:** November 28, 2026

**Created By:** Kinjal Bhatt
**Related docs:** `Flow\_Teacher.md`, `Flow\_Student.md`, `Flow\_Individual\_Challenge.md`, `Challenge\_Fields\_for\_Database\_v3.md`

A **daily program** is a set of questions spread over several days. Each day opens at a set time. Students answer **one time** per question; the answer is saved and locked.

> \*\*Required note:\*\* Figma prototypes can't take typing, so every field is filled by \*\*clicking\*\* it. Text fields fill sample content; pickers move to the next value on each click. Grey text means the field is still empty.

\---

## Part 1 – Teacher creates the daily program

Start on the class page (Grade 3rd Math or Grade 7th Science).

### 1a. Create the plan

|**#**|**Click**|**What happens**|
|-|-|-|
|1|Nav **Daily programs**|Daily programs page: banner and *Manage programs* ("No daily programs yet").|
|2|**+ Create daily program**|*Create a daily plan* pop-up (3 field columns on laptop, 2 on tablet, 1 scrolling column on phone).|
|3|**Title**|Fills the class sample and sets Subject and Grade band: 3rd Math → "Math warm-up week", Math, 3-5. 7th Science → "Science starter week", Science, 6-8.|
|4|**Subject**, **Grade band** (optional)|Each click moves to the next value.|
|5|**Number of days**|Cycles 2 / 3 / 5 / 7 / 10 (default 5).|
|6|**Start date**, then **End date**|12/01/2026 and 12/05/2026.|
|7|**Daily opening time**, **Time zone** (optional)|Each click moves to the next time / zone (default 09:00 AM, America/Chicago).|
|8|**Easy / Medium / Hard questions**|Each cycles 0–3. *Total questions* adds them up (default 1 easy).|
|9|**Save plan**|The program card appears: title, "Math · 3-5 · 5 days" (or "Science · 6-8 · 5 days"), the schedule line "Starts 12/01/2026 at 09:00 AM (America/Chicago) · ends 12/05/2026 · 5 days…", counts "1 easy · 0 medium · 0 hard", status **Draft**.|

Clicking empty space inside the pop-up doesn't close it. Clicking the dimmed backdrop or **Cancel** does.

### 1b. Add the question

|**#**|**Click**|**Grade 3rd Math**|**Grade 7th Science**|
|-|-|-|-|
|10|**Day**, **Difficulty** (optional)|Day 1, Easy|Day 1, Easy|
|11|**Topic**|Multiplication|Solar system|
|12|**Question**|What is 6 × 7?|Which planet is closest to the Sun?|
|13|**Answer choices**|A. 36 · B. 42 · C. 48 · D. 56|A. Venus · B. Earth · C. Mercury · D. Mars|
|14|**Correct answer** (first click; more clicks move through A–D)|**B. 42**|**C. Mercury**|
|15|**Save question**|The question card appears under *Question plan (1 of 1 added)*. Empty fields are filled with the sample first.|same|

### 1c. Publish

|**#**|**Click**|**What happens**|
|-|-|-|
|16|**Publish** (on the program card)|Status changes to **Published** and the button becomes **Unpublish**. Students can now see the program.|

\---

## Part 2 – Student answers

|**#**|**Click**|**What happens**|
|-|-|-|
|17|Join the class (`Flow\_Student.md` step 2)|The student lands on **Daily programs** with Day 1, Question 1. The teacher's message pop-up opens first if there is one.|
|18|Pick an answer (A–D)|The option is highlighted. The line under the question says "Not answered yet".|
|19|**Submit answer**|The answer is **saved and locked**: the button reads "Answer saved" and the options can't be changed. A result pop-up opens.|
|20a|Right answer|Pop-up: green check with confetti, **"Correct! Great job!"** Line: "Answer saved · Correct!" (green).|
|20b|Wrong answer|Pop-up: orange "?", **"Not quite right – Need help? Ask your teacher."** Line: "Answer saved · Not correct. Ask your teacher for help." (orange, never red).|
|21|**Got it**|Pop-up closes.|
|22|**Your progress** (below the question)|Questions answered 1 / 1 · Days completed 1 · Current streak 1 day · Longest streak 1 day · Score **1 / 1 correct** (right) or **0 / 1 correct** (wrong).|
|23|Nav **My challenges**|The *Today's daily challenge* card shows the program; **Start daily challenge →** opens the question.|
|24|Nav **My Journey**|The class card shows questions answered, current streak and score.|

## Part 3 – Teacher sees the result

Nav **Daily programs** → *Student progress* table (one row per student: questions answered, days completed on time, current streak, longest streak, score). **Refresh class** shows newly joined students.

\---

## Daily program vs. challenge tabs

On the student *My challenges* page, the **Today's daily challenge** card sits above the tabs (*All challenges / Ready to explore / Answers shared*). Daily questions are **not** part of those tabs, and answering a daily question doesn't change their counts. The tabs only list individual challenges. Daily progress is shown under **Your progress** on the Daily programs page and in **My Journey**.

## Rules

* One answer per question. No second chance, no hint in daily programs.
* Feedback is never red: green for right, orange for wrong, always text plus an icon.
* Each class keeps its own program summary and schedule.
* A program must be published before students can answer. After a student answers, the program is locked for editing.
* Questions per day: 1–10. *Total questions* = Easy + Medium + Hard.

## Test status (Nov 28, 2026)

Clicked through on laptop, tablet and phone for both Grade 3rd Math and Grade 7th Science, with right and wrong answers on every size (full-function run, Nov 28).

