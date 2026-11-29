# STEM Challenge Hub – Individual Challenge Flow

**Prototype:** Figma file *STEM Challenge Hub v2 (matches build)*, page **v2 Color Mockups
Demo classes:** Grade 3rd Math and Grade 7th Science
**Screen sizes:** laptop, tablet, phone (same steps)
**Last updated:** November 28, 2026

**Created By:** Kinjal Bhatt
**Related docs:** `Flow\_Teacher.md`, `Flow\_Student.md`, `Flow\_Daily\_Challenge.md`, `Challenge\_Fields\_for\_Database\_v3.md`

An **individual challenge** is a single question the teacher publishes to a class. Unlike daily questions, students can **update** their answer, and a wrong answer shows a hint.

> \*\*Required note:\*\* Figma prototypes can't take typing, so every field is filled by \*\*clicking\*\* it. One click on \*Challenge title\* fills the whole sample challenge.

\---

## Part 1 – Teacher creates the challenge

Start on the class page (Grade 3rd Math or Grade 7th Science).

|**#**|**Click**|**What happens**|
|-|-|-|
|1|**+ Create a challenge**|*Choose a challenge type* pop-up: Daily program or Individual challenge.|
|2|**Individual challenge**|*Create individual challenges* – Number of challenges: 1 (1–30 allowed).|
|3|**Continue**|*Challenge 1 of 1* form. Two columns on laptop and tablet; one scrolling column on phone. *Publish now* is unticked.|
|4|**Challenge title**|Fills the whole sample (see the table below): title, prompt, subject, grade band, answer choices and correct answer.|
|5|**Feedback for students** (optional)|Click to add or remove sample feedback.|
|6|**Publish now**|Ticks the box (blue with a tick). Click again to untick. Ticked = published, unticked = draft.|
|7|**Create challenge**|The challenge card appears under **Active**, marked **Published** (or under **Drafts**, marked **Draft**). The banner shows "1 active challenge".|

|Field|Grade 3rd Math|Grade 7th Science|
|-|-|-|
|Title|Fraction pizza|States of matter|
|Prompt|A pizza is cut into 8 equal slices. Maya eats 3 slices. What fraction of the pizza is left?|What happens to water molecules when ice melts?|
|Subject · Grade band|Math · 3-5|Science · 6-8|
|Answer choices|A. 3/8 · B. 5/8 · C. 3/5 · D. 5/3|A. They stop moving · B. They move faster and spread apart · C. They get bigger · D. They disappear|
|Correct answer|**B. 5/8**|**B. They move faster and spread apart**|

### Card actions

|**Action**|**What happens**|
|-|-|
|**Publish** (draft card)|Publishes the draft; it moves to Active.|
|**Unpublish**|Moves the challenge back to Drafts.|
|**Edit**|Opens the form again.|
|**Delete**|Opens a confirm pop-up first.|
|**Review answers**|Shows class submissions.|

Clicking empty space inside the form doesn't close it. The dimmed backdrop, ×, or **Cancel** does.

\---

## Part 2 – Student answers

|**#**|**Click**|**What happens**|
|-|-|-|
|8|Nav **My challenges** (after joining the class)|Class page: hero with the teacher's message, *Today's daily challenge* card, then the challenge card with options A–D.|
|9|Pick an answer → **Submit answer**|The card shows **Answer shared** and *Submitted*. The button becomes **Update answer**.|
|10a|Right answer|*Your saved answer* box: the answer plus **"Correct!"** and the teacher's feedback (green).|
|10b|Wrong answer|*Your saved answer* box: "Good try! Revisit the clues, then try another answer." plus a **Hint** button. No "Correct!" text.|
|11|(optional) Pick another option → **Update answer**|The saved answer is replaced.|
|12|*Your journey so far* panel|"1 of 1 challenges explored", Answers shared 1 / 1.|
|12a|Tabs above the list (Grade 3rd Math)|Counts change to *Ready to explore (0)* and *Answers shared (1)*; the hero bubble shows "0 challenges to explore". Clicking a tab shows only its cards (see the table below). The card stays visible right after submitting so the result can be read.|
|13|Nav **My Journey**|The class card shows the result: **Correct** (green) or **Incorrect** (orange).|

### Challenge tabs (student)

|**Tab**|**Shows**|**Before answering**|**After answering**|
|-|-|-|-|
|**All challenges**|Every published challenge in the class|Fraction pizza|Fraction pizza (with the saved answer)|
|**Ready to explore**|Published challenges the student hasn't answered yet|Fraction pizza|Empty: "You've answered every challenge in this class. Nice work! Find your answers under Answers shared."|
|**Answers shared**|Challenges the student has answered (the answer can still be updated)|Empty: "No answers shared yet. Pick a challenge under Ready to explore."|Fraction pizza (with the saved answer)|

## Part 3 – Teacher sees the result

Challenge card → **Review answers** shows the submissions. **Class progress → Refresh class** updates the student list and the banner ("1 curious mind · 1 active challenge").

\---

## Rules

* Students only see **published** challenges.
* Students can update their answer (daily questions can't be changed).
* The correct answer is stored but never shown to students before they answer.
* The grade-band tag is not shown on student cards.

## Test status (Nov 28, 2026)

Clicked through on laptop, tablet and phone for both classes: create, Publish now, right answer, wrong answer with hint, Unpublish (card moves to Drafts) and Delete challenge with confirm. Class progress → Refresh class shows each student's answer. Also tested: Publish now untick/re-tick (tablet), publish from a draft card (laptop), wrong answer with hint (laptop and tablet), My Journey result colours (tablet).

