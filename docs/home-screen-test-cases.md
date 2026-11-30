# STEM Challenge Hub – Home Screen QA Test Cases

**Project:** STEM Challenge Hub  
**Module:** Home Screen / Login  
**Prepared by:** QA & Release Lead  
**Tester:** QA Team  
**Testing Environment:** Vercel Preview Deployment  
**Browsers:** Google Chrome and Safari  
**Devices:** Desktop, Tablet, and Mobile  

## 1. Purpose

Verify Home Screen navigation, role selection, login functionality, STEM card interactions, password recovery, responsive behavior, and accessibility.

## 2. Testing Instructions

1. Execute tests using fictional demo accounts.
2. Compare actual results with expected results.
3. Record actual results and supporting evidence.
4. Report confirmed defects with reproducible steps.
5. Retest pending cases after the latest approved deployment.
6. Do not mark a test as Pass or Fail without executing it.

## 3. Status Legend

| Status | Meaning |
|---|---|
| Pass | Actual result matches expected result. |
| Fail | Actual result does not match expected result. |
| Not Tested | Test has not been executed. |
| Pending Retest | Requires verification after a fix or deployment. |
| Needs Investigation | More information or clarification is required. |
| Blocked | Testing cannot proceed because of a dependency. |

## 4. Home Screen and Login Test Cases

| Test ID | Feature | Steps to Test | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| HS-01 | Home Screen Loading | Open the public website. | Home Screen loads successfully without errors or broken elements. | | Not Tested |
| HS-02 | Teacher Selection | Select Teacher on the login screen. | Teacher role is visibly selected and the teacher login flow is displayed. | | Not Tested |
| HS-03 | Student Selection | Select Student on the login screen. | Student role is visibly selected and the student login flow is displayed. | | Not Tested |
| HS-04 | Teacher Login | Select Teacher and sign in with valid teacher credentials. | Teacher Workspace opens and displays the teacher's authorized content. | | Not Tested |
| HS-05 | Student Login | Select Student and sign in with valid student credentials. | Student Workspace opens and displays the student's authorized content. | | Not Tested |
| HS-06 | Role Mismatch | Select Teacher and enter valid student credentials. | Login is rejected and a clear message explains that the selected role does not match the account type. | Retest pending; exact displayed message to be verified. | Pending Retest |
| HS-07 | Science Card | Click the Science card. | Science card responds to interaction and displays its corresponding visual change without breaking Home Screen navigation. | Retest pending; observed behavior to be verified. | Pending Retest |
| HS-08 | Technology Card | Click the Technology card. | Technology card responds to interaction and displays its corresponding visual change without breaking Home Screen navigation. | Retest pending; observed behavior to be verified. | Pending Retest |
| HS-09 | Engineering Card | Click the Engineering card. | Engineering card responds to interaction and displays its corresponding visual change without breaking Home Screen navigation. | Retest pending; observed behavior to be verified. | Pending Retest |
| HS-10 | Maths Card | Click the Maths card. | Maths card displays the corresponding maths content or interaction. | Retest pending; observed behavior to be verified. | Pending Retest |
| HS-11 | Keyboard Accessibility | Navigate STEM cards using Tab, Enter, and Space. | Cards receive visible keyboard focus and can be activated using the keyboard. | Retest pending; observed behavior to be verified. | Pending Retest |
| HS-12 | Create Account Navigation | Click Create Account. | Registration screen opens successfully. | | Not Tested |
| HS-13 | Password Visibility | Use Show and Hide on the password field. | Password changes between visible and masked states correctly. | | Not Tested |
| HS-14 | Forgot Password | Click Forgot Password and follow the recovery flow. | Password recovery page or flow opens and provides appropriate instructions. | Recovery behavior requires further verification. | Needs Investigation |
| HS-15 | Invalid Password | Enter a valid account email and an incorrect password. | Login is rejected and an appropriate error message is displayed. | | Not Tested |
| HS-16 | Empty Login Fields | Leave email and password empty and click Sign In. | Required-field validation is displayed and login is not submitted. | | Not Tested |
| HS-17 | Sign Out | Sign in and use the Sign Out option. | User is signed out and returned to the appropriate login screen. | | Not Tested |
| HS-18 | Refresh After Login | Sign in and refresh the browser. | Application handles the session correctly and displays only authorized content. | | Not Tested |
| HS-19 | Mobile Layout | Open the Home Screen at a mobile viewport of 375 px. | Content is readable, controls are accessible, and no horizontal overflow or overlapping elements occur. | | Not Tested |
| HS-20 | Tablet Layout | Open the Home Screen at a tablet viewport of 768 px. | Layout adjusts correctly and all navigation elements remain usable. | | Not Tested |
| HS-21 | Desktop Layout | Open the Home Screen at a desktop viewport of 1440 px. | Layout displays correctly with no broken or overlapping elements. | | Not Tested |
| HS-22 | Accessibility – Visible Focus | Navigate interactive elements using the keyboard. | Focus indicators are visible and follow a logical navigation order. | | Not Tested |
| HS-23 | Accessibility – Color Contrast | Review text, buttons, and interactive elements for contrast. | Text and controls have sufficient contrast for readability. | | Not Tested |

## 5. Test Environment

| Environment Detail | Configuration |
|---|---|
| Application | STEM Challenge Hub |
| Deployment | Vercel Preview |
| Desktop Viewport | 1440 px |
| Tablet Viewport | 768 px |
| Mobile Viewport | 375 px |
| Primary Browser | Google Chrome |
| Additional Browser | Safari |
| Test Accounts | Fictional teacher and student accounts |
| Test Data | Fictional demo data |

Testing should be performed in the designated test environment to avoid affecting production data.

## 6. Defect Reporting

For every confirmed failure, record:

- Test Case ID
- Bug ID
- Defect description and reproduction steps
- Expected result
- Actual result
- Browser and device
- Build or commit version
- Screenshot or screen recording
- Date reported
- Assigned developer
- Retest result and final status

All confirmed defects must be recorded in the team's designated bug tracker.

## 7. Additional Notes

- Retest updated Home Screen behavior after the latest approved deployment.
- Confirm expected behavior with the UX/UI designer before reporting unexpected behavior as a defect.
- Verify that the application uses the label "Maths" before treating it as the expected label.
- Record actual results and supporting evidence for executed test cases.
- Do not close a bug until QA independently verifies the fix.
- Planned or unfinished features should not be reported as confirmed defects.
- Use fictional demo accounts and never include real student or teacher information.
