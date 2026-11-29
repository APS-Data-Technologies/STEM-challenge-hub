# STEM Challenge Hub – Teacher Flow

**Prototype:** Figma file *STEM Challenge Hub v2 (matches build)*, page **v2 Color Mockups
Demo classes:** Grade 3rd Math (K-5, join code **KQ7M2D**) and Grade 7th Science (6-8, join code **BX4R9T**)
**Screen sizes:** laptop 1440 × 900, tablet 768 × 1024, phone 375 × 812 (same steps on every size)
**Last updated:** November 28, 2026

**Created By:** Kinjal Bhatt
**Related docs:** `Flow\_Student.md`, `Flow\_Daily\_Challenge.md`, `Flow\_Individual\_Challenge.md`, `Flow\_Document\_v3\_Demo.md`, `README.md`

This document follows the teacher from creating an account to checking class progress. The two challenge types have their own documents: `Flow\_Individual\_Challenge.md` and `Flow\_Daily\_Challenge.md`.

\---

## Required note: fields are filled by clicking

> \*\*Figma prototypes can't take typing.\*\* Every field in the prototype is filled by \*\*clicking\*\* it.
> - \*\*Text fields\*\* (name, email, title, prompt, heading, message, topic, question, answer choices): one click fills sample content.
> - \*\*Pickers\*\* (grade, subject, grade band, number of days, dates, time, time zone, question counts, day, difficulty, correct answer, message type): each click moves to the next value.
> - Empty fields show grey placeholder text. It turns dark once the field is filled.
> - Typing does nothing. Click the field instead.

**Accounts are fictional:** teacher **Ms. Rivera** (teacher1@example.com). Passwords are never shown or stored.

\---

## Where things are

|**Screen size**|**Navigation**|**Start points (Figma Present → flow list)**|
|-|-|-|
|Laptop|Left sidebar: Challenges, Class progress, Daily programs, class list *Final demo – 3rd Math \& 7th Science (Laptop)* (sign-in, 6:3) or *Teacher dashboard – skip sign-in (Laptop)* (22:1437)||
|Tablet|Top band under the top bar (same items)|*Final demo … (Tablet)* (sign-in, 6:558) or *Teacher dashboard – skip sign-in (Tablet)* (22:1543)|
|Phone|Top band under the top bar (items wrap)|*Final demo … (Phone)* (sign-in, 6:727) or *Teacher dashboard – skip sign-in (Phone)* (22:1627)|

**One sitting:** do the teacher steps and the student steps in the same prototype session. Restarting the prototype clears all classes, challenges and answers.

\---

## Step 1 – Get into the teacher workspace

**Option A – Create an account**

|**#**|**Click**|**What happens**|
|-|-|-|
|1.1|Sign-in page → **New here? Create an account**|*Create an account* form (6:192).|
|1.2|**Teacher**|Teacher role selected.|
|1.3|**Display name** → **Email** → **Password**|Fills "Ms. Rivera", teacher1@example.com and a hidden password. Fields turn dark.|
|1.4|**Create account**|Teacher dashboard (*Choose a grade group*).|

**Option B – Sign in**

|**#**|**Click**|**What happens**|
|-|-|-|
|1.1|**Teacher** → **Email** → **Password**|Fills the demo teacher account.|
|1.2|**Sign in**|Teacher dashboard.|

## Step 2 – Create the class

|**#**|**Click**|**Grade 3rd Math**|**Grade 7th Science**|
|-|-|-|-|
|2.1|Dashboard → grade group → **View classes**|**K-5** (Discovery)|**6-8** (Builders)|
|2.2|**+ Create a class**|Pop-up opens with Grade "Grade 5th", Subject "Math"|Pop-up opens with Grade "Grade 6th", Subject "Math"|
|2.3|Click **Grade** until it shows the grade|4 clicks → "Grade 3rd"|1 click → "Grade 7th"|
|2.4|Click **Subject** if needed|(stays "Math")|1 click → "Science"|

Picker values (each click moves to the next and wraps around): **K-5** Kindergarten, Grade 1st … Grade 5th · **6-8** Grade 6th, 7th, 8th · **9-12** Grade 9th … 12th · **Subject** Math → Science → Technology → Engineering.
| 2.5 | **Create class** | Card "Grade 3rd Math", code **KQ7M2D** | Card "Grade 7th Science", code **BX4R9T** |
| 2.6 | Click the new class card (or its name in the sidebar / top band) | Class page: join code, *Challenges* header, class banner | same |

Tip: wait for the pop-up to open fully before clicking Grade. The box always shows the grade that will be created; if a click doesn't register, click again until it shows the right grade.

## Step 3 – Add an individual challenge

Create a challenge → Individual challenge → Continue → click **Challenge title** (fills the whole form) → tick **Publish now** → **Create challenge**.
Full details: `Flow\_Individual\_Challenge.md`.

## Step 4 – Add a class message (optional)

|**#**|**Click**|**What happens**|
|-|-|-|
|4.1|Class banner → **Add class message**|*Add a class message* pop-up.|
|4.2|**Message type** (each click: Announcement → Description → Rules → Guidelines → Reminder → Materials needed → Celebration)|Type changes; each type has its own icon.|
|4.3|**Heading**, then **Message**|Sample heading and message fill in and turn dark.|
|4.4|**Save for students**|The message shows in the class banner. Students see it as a one-time pop-up.|

## Step 5 – Create the daily program

Daily programs → + Create daily program → fill the plan → Save plan → Add a question → Save question → **Publish**.
Full details: `Flow\_Daily\_Challenge.md`.

## Step 6 – Manage the class (optional)

|**#**|**Click**|**What happens**|
|-|-|-|
|6.1|**Manage class**|Pop-up with the class name, student list and danger zone.|
|6.2|Click the class name → **Save name**|The class is renamed.|
|6.3|**Remove** next to a student|The student is removed (earlier answers are kept for the teacher).|
|6.4|**Delete class** → confirm|The class disappears from the dashboard and the sidebar / top band.|

## Step 7 – Check progress (after the student has answered)

|**#**|**Click**|**What happens**|
|-|-|-|
|7.1|Nav **Class progress** → **Refresh class**|*Student results* lists Avery B. with challenge, **Answer** (e.g. "A. 3/8"), result and daily score. The banner reads "1 curious mind · 1 active challenge". On tablet and phone, *Class progress* is in the top band at the top of the page.|
|7.2|Nav **Daily programs**|The *Student progress* table shows questions answered, streak and score.|
|7.3|Challenge card → **Review answers**|Class submissions for the challenge.|

## Step 8 – Switch to the student

Profile menu (top right) → **Sign out** → continue with `Flow\_Student.md`.

\---

## What the student sees after you publish

|**Teacher action**|**Student *My challenges* tabs**|
|-|-|
|Create challenge with **Publish now** ticked|The challenge appears under **All challenges** and **Ready to explore** (counts +1).|
|Save as draft (Publish now unticked)|Nothing changes; drafts never count.|
|**Publish** a draft from the card|Same as publishing: added to All and Ready to explore.|
|**Unpublish** or **Delete**|The challenge disappears from every tab.|
|Student submits an answer|It moves from *Ready to explore* to *Answers shared*. You see the answer in **Class progress → Refresh class**.|

In the prototype the tab counts update for Grade 3rd Math; other demo classes show fixed counts.

## Rules to remember

* Each class has its own join code; only the teacher shares it.
* Each class keeps its own daily program summary, so the two classes can be set up in any order.
* *Publish now* starts unticked for every new challenge. Unticked = draft (students can't see it). A draft can be published later from the card (**Publish**).
* A daily program must be **published** before students can answer it. After a student answers, the program is locked.
* The prototype allows one new class per grade group. **The real app allows unlimited classes in K-5, 6-8 and 9-12.**

## Test status (Nov 28, 2026)

All teacher steps 1–5 and 8 were clicked through on laptop, tablet and phone for both classes. Step 6 (Manage class: rename, remove student, delete class), Delete challenge and step 7 (Refresh class) were clicked through on laptop, tablet and phone (Nov 28).

**Full-function run (Nov 28):** after the latest fixes, every function was clicked through again on laptop, tablet and phone from the sign-in page: sign in / sign out, create account, Create a class pickers (full grade range and Engineering), challenge publish / draft / unpublish / delete, class message, daily plan, joining both classes, right and wrong answers for both the daily question and the challenge, My Journey colors, Class progress with the answer column, and Manage class (rename, remove student, delete class). Full matrix: `Verification\_Notes\_v2.md`.

