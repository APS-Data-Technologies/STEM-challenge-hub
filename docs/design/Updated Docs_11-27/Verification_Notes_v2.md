# Verification Notes – Figma v2 Prototype

Prototype: STEM Challenge Hub v2 (matches build), https://www.figma.com/design/iFdaUGRpXPbG2bNYZg6gMI
Demo flows: **Final demo – 3rd Math \& 7th Science (Laptop / Tablet / Phone)
Last updated:** November 28, 2026

**Created By:** Kinjal Bhatt

## Required note: fields are filled by clicking

**Figma prototypes can't take typing.** Every field in the prototype is filled by **clicking** it:

* **Text fields** fill in sample content.
* **Pickers** move to the next value on each click.
* **Grey "Click to…" text** means the field is still empty. The text turns dark once the field is filled.

## Test coverage by screen size (click-through in the browser)

|**Size**|**Create an account**|**Grade 3rd Math**|**Grade 7th Science**|
|-|-|-|-|
|Laptop 1440 × 900|✅ Teacher + Student|✅ daily + individual challenge|✅ daily + individual challenge|
|Tablet 768 × 1024|✅ Teacher|✅ daily + individual challenge|✅ daily + individual challenge|
|Phone 375 × 812|✅ Teacher + Student|✅ daily + individual challenge|✅ daily + individual challenge|

**Final release check (Nov 27, after the fixes below):** each size was run in one session with both classes: create the teacher account → 3rd Math (class, challenge, daily plan, question, publish) → 7th Science (same) → student → join both classes → answer both daily questions and both challenges → My Journey. Right and wrong answers were both tested (orange pop-up and hint for wrong answers).

What the earlier Nov 27 runs covered:

* **Laptop, 3rd Math:**

  * teacher: create class, add class message, daily plan, question with auto-filled defaults, publish;
  * student: join, message pop-up on the daily page, correct-answer pop-up.
* **Tablet, 3rd Math:**

  * teacher: create class, challenge (Fraction pizza, published), class message, daily plan with Start and End date and counts, question with every field filled, publish;
  * student: sign-in, join with KQ7M2D (lands on the daily question), correct answer with pop-up, locked answer and progress 1/1, class page with the message and the *Today's daily challenge* card.
* **Phone, 3rd Math:**

  * teacher: create class (Grade 3rd), challenge (Fraction pizza, published; banner "1 active challenge"), class message, daily plan with Start 12/01/2026 and End 12/05/2026, question with Correct answer B. 42, publish;
  * student: sign-in, join with KQ7M2D (lands on the daily question with the teacher message pop-up), correct answer with pop-up, locked answer and progress 1/1, class page with the message and the *Today's daily challenge* card, challenge answered, My Journey.
* **Phone, 7th Science:**

  * teacher: create class (Grade 7th, Science), challenge (States of matter, published), daily plan, question with Correct answer C. Mercury, publish;
  * student: join with BX4R9T, wrong answer with orange pop-up, locked answer and progress 0/1, challenge answered correctly, My Journey.

**Teacher tools (Nov 28, all 3 sizes):** Refresh class, Manage class (rename, remove student, delete class) and Delete challenge (cancel and confirm) were clicked through on laptop, tablet and phone. After Delete class the other classes in the grade group stayed intact.

**Full-function run (Nov 28, after the fixes dated Nov 28 below):** every function was clicked through again on all three sizes, starting from the sign-in page of the *Final demo* flow.

|**Function**|**Laptop**|**Tablet**|**Phone**|
|-|-|-|-|
|Sign in (Teacher / Student), Sign out resets the form|✅|✅|✅|
|Create an account (Teacher + Student), no leftover sign-in values|✅|✅|✅|
|Create a class: Grade picker full range (Kindergarten–5th, 6th–8th, 9th–12th) and Subject Math → Science → Technology → Engineering|✅|✅|✅|
|Create a challenge, Publish now / Save as draft, Publish from the card|✅|✅|✅|
|Class message (all 7 types) and student pop-up|✅|✅|✅|
|Daily plan (Start / End date), question, Correct answer A–D, publish|✅|✅|✅|
|Student joins 3rd Math (KQ7M2D) and 7th Science (BX4R9T)|✅|✅|✅|
|Daily answer right (green pop-up) and wrong (orange pop-up)|✅|✅|✅|
|Challenge answer right (feedback) and wrong (hint)|✅|✅|✅|
|Grade 3rd Math challenge tabs: counts update on submit, each tab filters the list (added Nov 28)|wired|wired|✅ clicked through|
|My Journey: Correct green, Incorrect orange, Not started grey|✅|✅|✅|
|Class progress → Refresh class shows each student's answer (e.g. "A. 3/8 · Incorrect")|✅|✅|✅|
|Manage class: rename, remove student, delete class (confirm)|✅|✅|✅|
|Unpublish (card moves to Drafts) and Delete challenge (confirm)|✅|✅|✅|

**Wiring check:** every tablet and phone frame was compared with its laptop frame. All interactions match: same variables and the same destination screens at the same size. The laptop sidebar is the top band on tablet and phone.

## Fix log

**2026-11-26 – Join class did nothing on some student screens**

* **Cause:** 48 of the 87 student screens used the old code-box logic, and the box no longer showed the code.
* **Fix:** all 87 screens now share the same logic.

**2026-11-26 – Daily answers**

* Answers now lock after submitting (no second chance), with a correct / wrong result pop-up.
* Grading uses the correct answer the teacher picks.

**2026-11-27 – Tablet and phone fixes**

* **Navigation overlap:**

  * Problem: page content overlapped the top band when the class list wrapped onto two lines.
  * Fix: the band and the content are now one vertical stack on all 226 tablet and phone frames.
* **Clipped text:**

  * Problem: text was cut off on phone, for example "Plan questions, set a schedule…", "Create individual challenges" and empty-state text.
  * Fix: 55 text layers now wrap.
* **Navigation highlight:**

  * Problem: the tablet and phone top band highlighted the wrong page.
  * Fix: 40 nav items now match laptop.
* **Teacher challenge card:**

  * Problem: on tablet the prompt ran past the card edge.
  * Fix: it now wraps.
* **Class banner stats:**

  * Problem: the banner always said "0 curious minds · 0 active challenges".
  * Fix: it now updates when a challenge is published and after Refresh class (48 pages).
* **Class message form:**

  * Problem: the heading and message stayed grey after being filled.
  * Fix: they turn dark once filled.
* **Teacher message pop-up:**

  * Problem: the pop-up didn't show when a student joined straight into the daily programs page.
  * Fix: it now also opens there.
* **Question plan line:**

  * Problem: "Question plan (x of N added)" didn't follow the planned total.
  * Fix: it now uses the total from the daily plan.
* **Two sidebar links** on old 6th Technology student pages were fixed.

**2026-11-27 – Release check fixes**

* **Create an account:**

  * Problem: the Display name, Email and Password fields did nothing, so *Create account* could not be completed on any size.
  * Fix: all three fields now fill on click (role-aware: Ms. Rivera / Avery B.), turn dark when filled, and *Create account* signs in as teacher or student. Laptop, tablet and phone.
* **Publish now checkbox:**

  * Problem: the tick from the first challenge stayed visible on the second challenge, but the challenge was saved as a draft.
  * Fix: the box now shows the real state, toggles on each click and resets for every new challenge (all sizes).
* **Program summary per class:**

  * Problem: after saving the 7th Science plan, the 3rd Math program showed "Science · 6-8".
  * Fix: each class keeps its own summary, schedule line and question counts (all sizes).
* **My Journey colours:**

  * Problem: an incorrect challenge result was shown in green.
  * Fix: Correct is green, Incorrect is orange, Not started is grey (all sizes).
* **Pop-ups:** clicking empty space inside any pop-up (for example the challenge form) no longer closes it.

**2026-11-28 – Teacher tools on tablet and phone**

* **Delete class deleted the wrong class:**

  * Problem: on tablet and phone, *Delete class* in Manage class opened "Delete Grade 6th Technology?" and removed that class instead of the open one.
  * Cause: stray click links on the button's inner text layer (6 buttons).
  * Fix: removed them. The button now opens "Delete this class?" and deletes the open class.
* **Banner after Remove student:**

  * Problem: the class banner still said "1 curious mind" after the student was removed.
  * Fix: Remove student now also updates the banner to "0 curious minds" and the student line to "Students: none yet" (K-5 and 6-8, all sizes).
* **Grade / Subject picker in Create a class:**

  * Problem: on phone, after quick clicks the Grade box could show "Grade 3rd" while the class was created as "Grade 1st Math".
  * Fix: both pickers now display the stored value directly and cycle it on click, so what the box shows is always what gets created (all 9 Create-a-class pop-ups: K-5, 6-8, 9-12 × 3 sizes).

**2026-11-28 – Full-function run fixes**

* **Create a class pickers stopped early:**

  * Problem: the Grade picker only reached "Grade 2nd" and the Subject picker stopped at Technology (Engineering missing).
  * Cause: Figma keeps only two branches (if / else) of a click condition, so the longer value lists were cut off.
  * Fix: each click now copies the current value into a helper variable and uses one small condition per value. Grade cycles Kindergarten → Grade 1st … Grade 5th (K-5), Grade 6th → 8th (6-8), Grade 9th → 12th (9-12); Subject cycles Math → Science → Technology → Engineering. All 18 pickers on the 9 Create-a-class pop-ups (3 grade groups × 3 sizes).
* **My Journey "Not started" in orange:** same cause. Fix: the result starts grey, then turns green for Correct or orange for Incorrect (all sizes).
* **Create an account showed sign-in values:**

  * Problem: if Email and Password were filled on the sign-in page first, the Create account form showed "Email / Password / Password" with the sign-in values.
  * Fix: the sign-in Email and Password fields now show text from their own variables instead of switching the shared field style, so nothing carries over. Switching Teacher / Student after filling Email updates the address (teacher1@example.com / student01@example.com).
* **Sign in failed after Sign out:** the Password field still looked filled after Sign out but was empty, so *Sign in* did nothing. Fix: all 6 Sign out items reset both fields to the grey placeholders.
* **Class progress Answer column:** the answer text showed one letter per line. Fix: the answer cells now have a proper width on all sizes (also the form feedback and publish-result question texts).

**2026-11-28 – Challenge tabs work (Grade 3rd Math)**

* Problem: on the student *My challenges* page the tabs *All challenges / Ready to explore / Answers shared* did nothing and their counts never changed.
* Fix (laptop 212:35538, tablet 212:35673, phone 212:35844):

  * The tab highlight and the Ready / Answers shared counts are now driven by variables (`K-5 tab`, `K-5 ready label`, `K-5 shared label`).
  * **Submit answer** updates the counts (Ready 1 → 0, Answers shared 0 → 1) and the hero bubble (1 challenge → 0 challenges to explore).
  * Each tab shows only its cards. An empty tab shows a one-line message.
  * The card stays on screen right after submitting so the result is visible.
* Note: the card is filtered by collapsing its height (variable `K-5 filter card height`), not by hiding it. Hiding and re-showing an answered card made Figma reset its option labels to "A. Option".
* Clicked through on phone (empty tab, filter before and after answering, counts, all three tabs). Laptop and tablet use the same wiring, applied by the same script.

**2026-11-28 – Demo start screen**

* Problem: Present opened the teacher dashboard, skipping the sign-in page, because the first flow (*Final demo … Laptop*) started on the dashboard.
* Fix: the three *Final demo* flows now start on the sign-in page and are listed first. The dashboard starts were renamed *Teacher dashboard – skip sign-in*.

## Other demo notes

* **Plan order:** any order works; each class keeps its own program summary.
* **Grade and Subject pickers:** each click moves to the next value and wraps around at the end. The box always shows what will be created, including the last value used in this session. Wait for the pop-up to open fully before clicking; if a click doesn't register, click again.
* **Teacher class progress on tablet and phone:** open it from **Class progress** in the top band (scroll to the top of the page), then click **Refresh class**.
* **Known minor gaps (outside the demo path):** a class with no challenges shows "1 challenges to explore" on the student class page; the teacher challenge card shows "0/0 · No students yet" under submissions even after a student answers (use Class progress for real results); the "Ready to explore / Answers shared" tabs only work for Grade 3rd Math (other classes keep static counts); the profile menu opens a fixed sample page.
* **Small buttons on phone:** they need an accurate click. If a click does nothing right after a new page opens (for example Publish or an answer option), scroll the page a little and click again.
* **One session:** do the teacher steps and the student steps in the same prototype session. Restarting the prototype clears everything.

