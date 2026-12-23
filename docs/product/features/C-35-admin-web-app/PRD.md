# C-35 Admin web app — Feature PRD

| Item | Value |
|---|---|
| Feature | C-35 — A small web app in which the two team members manage Operators and served areas, and read reports |
| Priority | Should, after the Must features (D-160). New scope beyond PRD v1.2 |
| Owned requirements | C35-R1 to C35-R15 |
| Owned acceptance criteria | C35-AC1 to C35-AC23 (23) |
| Referenced, owned elsewhere | FR-04 (password reset, C-01), FR-05 (roles, C-01), FR-44 (report fields, C-17), FR-50 (changed since opened, C-18), FR-59, FR-60 (C-29), FR-61 to FR-64 (C-28); served areas (C-33); Operator access and reading reports (C-34) |
| Screens | ADM-01 to ADM-06 (new, web only) |
| Lead | Fdl Abo Shaheen (documents); implementation lead not assigned yet |
| Specification | [`specs/C-35-admin-web-app/spec.md`](../../../../specs/C-35-admin-web-app/spec.md) — governs implementation |
| Source of truth | [Decision register](../../DECISION-REGISTER.md) (D-144, D-145, D-147, D-151, D-153, D-154, D-158 to D-161), [ADR-0002](../../../architecture/adr/0002-admin-app-and-area-scoping.md) and [PRD v1.2](../../PRD.md) |
| Status | DRAFT — based on decisions that stay PROPOSED until both team members agree; technical plan pending |

PRD v1.2 has no requirement for this feature, so its requirements and criteria have their own numbers (C35-R, C35-AC). FR-, AC- and NFR- numbers always mean PRD v1.2.

## Problem

PRD v1.2 creates Operator accounts by hand, outside the application, for one municipality. With several
areas, the team must add Operators, give each one areas, and open or close areas. Doing this by script
each time is slow and leaves no record of who changed what.

## Evidence

- Assumption, not validated with users. No interviews were held (OQ-20). The need comes from the team
  (issue #48).

## Users

- **Platform Admin** — the two team members, Saeed and Fdl. Nobody else has this role.
- **Not for:** Residents, Guests and Operators.

## Hypothesis

We believe **a small admin web app** will **let the team manage Operators and areas safely without
scripts**. We'll know we're right when **a new Operator can be added, given an area and signed in within
5 minutes, and every change is recorded**.

## Success metrics

| Metric | Target | How measured |
|---|---|---|
| Owned acceptance criteria passing | 23 of 23 | Acceptance tests |
| Time to add an Operator, assign an area and send the invitation | At most 5 minutes (provisional) | One timed run by each team member |
| Admin requests from other accounts that succeed | 0 | Authorisation tests that send requests directly |
| Admin changes without a record | 0 | Comparing changes and records in tests |

## Requirements (owned)

| ID | Requirement | Users |
|---|---|---|
| C35-R1 | Only an account with the Platform Admin role can use the admin web app. Any other account that signs in is told that it has no access and is signed out. The admin web app is not part of the resident app and is not linked from it. | Admin |
| C35-R2 | The Platform Admin role is granted and removed only by hand, by a trusted script outside every application. No screen offers it. A Platform Admin account is not a Resident or an Operator. | Admin |
| C35-R3 | Every admin request is checked where the data is held, whatever screen or tool sends it. | Admin |
| C35-R4 | The Operator list shows each Operator's display name, email address, areas, and whether the account is on or off. An Operator without an area is marked. | Admin |
| C35-R5 | A Platform Admin adds an Operator with a display name (FR-06 rules), an email address and zero or more areas. An email address that already has an account is refused. The new Operator receives an email to set their own password; no administrator sees or chooses it. The email can be sent again. | Admin |
| C35-R6 | A Platform Admin can change an Operator's display name and areas. The email address cannot be changed. | Admin |
| C35-R7 | A Platform Admin can turn an Operator's account off after confirming, and on again. Turned off, the Operator loses access from the next request (C-34). Status changes, notes and history entries stay. There is no permanent deletion. | Admin |
| C35-R8 | The area list shows each area's name, whether it is open or closed, and how many active Operators it has. An open area without an active Operator shows a warning. The same warning is shown before an action that would leave an open area without one. | Admin |
| C35-R9 | A Platform Admin adds an area with a name in English, Arabic and Hebrew and a border file. The border is shown on a map before saving. A file is refused, with the reason, when it is not a readable border, holds more than one shape, has fewer than three points, crosses itself, or overlaps or touches the border of another area. A new area is closed until it is opened. | Admin |
| C35-R10 | A Platform Admin can change an area's names and replace its border under the same checks. Existing reports keep their area. | Admin |
| C35-R11 | An area can be opened only when at least one active Operator is assigned to it. A Platform Admin can close an area after confirming. The confirmation says how many unfinished reports will be rejected and that this cannot be undone. The area then accepts no new reports, and the service rejects its unfinished reports (C34-R11). An area is never deleted. | Admin |
| C35-R12 | Every admin change is recorded with who made it, what changed, the previous and new values, and the date and time. The change and its record are saved together or not at all. Records cannot be changed or deleted by any user. They are deleted with the other demonstration data at the end of the course (DP-12). | Admin |
| C35-R13 | If an Operator or an area has changed since it was opened, the save is refused and the current values are shown. | Admin |
| C35-R14 | A Platform Admin can open a read-only list of the reports of every area, filter it by area, and open a report (C-34). No action that changes a report is offered. | Admin |
| C35-R15 | The admin web app follows the language, right-to-left and accessibility rules of the other screens, and can be used with a keyboard only. Without a connection, a screen shows an error with Retry and never presents data as current. | Admin |

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case.

**Manage Operators**
*As a Platform Admin, I want to add Operators and give them areas, so that each area's reports reach the right people.*

| AC | Type | Requirement | Given | When | Then |
|---|---|---|---|---|---|
| C35-AC1 | H | C35-R4, C35-R5 | Kefar Kanna exists and the email address has no account | a Platform Admin adds an Operator with that area | the Operator is listed with Kefar Kanna, and the email to set a password is sent |
| C35-AC2 | E | C35-R5 | the email address already has an account | a Platform Admin adds an Operator with it | nothing is created and a message says the address is already used |
| C35-AC3 | X | C35-R4, C35-R5 | a Platform Admin adds an Operator | no area is chosen | the account is created and is marked as having no area |
| C35-AC4 | H | C35-R6 | an Operator has Nazareth | a Platform Admin adds Haifa and saves | the Operator sees reports of both areas at the next request |
| C35-AC5 | H | C35-R7 | an Operator has changed statuses in the past | a Platform Admin turns the account off and confirms | the Operator loses access at the next request; the past changes and notes are still in the history |
| C35-AC6 | H | C35-R7 | an Operator's account is off | a Platform Admin turns it on | the Operator can sign in again with the same areas |
| C35-AC7 | X | C35-R8 | an Operator is the only active one of an open area | a Platform Admin starts to turn the account off or to remove the area | a warning names the area before confirming; afterwards the area list shows the warning |
| C35-AC8 | X | C35-R13 | two administrators have the same Operator open and the first has saved | the second saves | the save is refused and the current values are shown |

**Manage served areas**
*As a Platform Admin, I want to add and open areas, so that Residents can report there.*

| AC | Type | Requirement | Given | When | Then |
|---|---|---|---|---|---|
| C35-AC9 | H | C35-R9 | a valid border file for Nazareth | a Platform Admin enters three names and uploads it | the border is shown on a map; after saving, Nazareth is listed as closed |
| C35-AC10 | E | C35-R9 | a file that is not a border, or whose border crosses itself or overlaps another area | a Platform Admin uploads it | it is refused, the reason is named, and nothing is saved |
| C35-AC11 | E | C35-R11 | an area has no active Operator | a Platform Admin opens it | it stays closed and a message says to assign an Operator first |
| C35-AC12 | H | C35-R11 | a closed area has an active Operator | a Platform Admin opens it | Residents can submit reports there |
| C35-AC13 | H | C35-R11 | an open area has 3 unfinished reports | a Platform Admin starts to close it and confirms | the confirmation says that 3 reports will be rejected; afterwards new reports there are refused and the 3 reports are Rejected (C34-AC17) |
| C35-AC14 | H | C35-R10 | an area has reports | a Platform Admin replaces its border | existing reports keep their area and new reports use the new border |

**Keep the admin app safe**
*As the team, we want only the two of us to have these powers, and a record of every change.*

| AC | Type | Requirement | Given | When | Then |
|---|---|---|---|---|---|
| C35-AC15 | E | C35-R1 | an Operator account | it signs in to the admin web app | a message says it has no access and it is signed out |
| C35-AC16 | E | C35-R1, C35-R3 | a Resident, an Operator or no account | an admin request is sent directly to the data service | it is refused and nothing changes |
| C35-AC17 | E | C35-R2 | a Platform Admin is signed in | a request to give any account the Platform Admin role is sent, by any means | it is refused |
| C35-AC18 | H | C35-R12 | a Platform Admin changed an Operator's areas | the record is inspected | it shows who, what, the previous and new areas, and the date and time |
| C35-AC19 | E | C35-R12 | saving fails part-way | a Platform Admin saves a change | neither the change nor its record is stored, and an error with Retry is shown |
| C35-AC20 | E | C35-R12 | a record exists | any account requests to change or delete it | the request is refused |

**Look at reports**
*As a Platform Admin, I want to read reports of every area, so that I can check that the service works.*

| AC | Type | Requirement | Given | When | Then |
|---|---|---|---|---|---|
| C35-AC21 | H | C35-R14 | reports exist in Haifa and Tiberias | a Platform Admin filters by Haifa and opens a report | the report is shown as C-34 describes, with no action that changes it |
| C35-AC22 | H | C35-R15 | the interface is in Hebrew | a Platform Admin adds an Operator with the keyboard only | every step can be completed and the layout is right-to-left |
| C35-AC23 | E | C35-R15 | the connection is off | a Platform Admin opens the Operator list | an error with Retry is shown |

## Screens and texts

| Screen | Purpose | Actions |
|---|---|---|
| **ADM-01 Sign In** | Admin sign-in; choose the language | Sign in · reset password |
| **ADM-02 Operators** | All Operators with areas and state | Add · open · refresh |
| **ADM-03 Operator** | Add or edit one Operator | Name, email (new only), areas · save · send the email again · turn off or on |
| **ADM-04 Areas** | All areas with state, Operators and warnings | Add · open one · refresh |
| **ADM-05 Area** | Add or edit one area | Three names · upload a border file · see it on a map · save · open or close the area |
| **ADM-06 Reports** | Read-only reports of every area | Filter by area · open a report |

**Permission matrix** (in the style of PRD Section 4; proposed)

| Action | Guest | Resident | Municipal Operator | Platform Admin |
|---|:---:|:---:|:---:|:---:|
| View a report's photos, exact location and history | No | Own reports only | Reports of their areas | All reports, read only |
| Change a report's status, add a note, hide it | No | No | Reports of their areas | No |
| Create a report | No (asked to sign in) | Yes | No | No |
| Add, change, turn off or on an Operator | No | No | No | Yes |
| Assign areas to an Operator | No | No | No | Yes |
| Add, change, open or close an area | No | No | No | Yes; closing rejects its unfinished reports |
| Grant the Platform Admin role | No | No | No | No (by hand, outside every app) |
| See a Resident's email address | No | Own | No | No |
| Delete a report or a history entry | No | No | No | No |

**What is needed first.** If time is short, build in this order and stop where needed:

| Part | Need |
|---|---|
| Script that loads areas, Operators and administrators | Needed in every case; it is also the fallback for the demonstration |
| ADM-01 to ADM-03, with the record of changes | First |
| ADM-04 and ADM-05 | Second |
| ADM-06 | Last |

## Data touched

- **Operator account**: display name, email address, areas, on or off.
- **Served area**: three names, border, open or closed.
- **Admin record**: who, what, previous and new values, date and time; cannot be changed.
- **Report** (read only): the fields of FR-44; never a Resident's email address.

## Non-functional requirements that apply

- NFR-S1 to NFR-S3, NFR-S7, NFR-S8 (security). No secret is in the web app.
- NFR-V3, NFR-V7, NFR-V9 (privacy); NFR-C1, NFR-R4 (connection).
- NFR-A1 to NFR-A13; FR-61 to FR-64 (languages).

## Edge cases

- The invitation email does not arrive: it can be sent again (C35-R5).
- An Operator is added before their area is open: they see no reports yet, and the area can now be opened.
- The new border no longer contains some existing reports: they keep their area.
- Closing an area is interrupted: the area already counts as closed, and the service continues until no unfinished report is left.
- More reports arrive between the confirmation and the closing: they are rejected too.
- An administrator loses access to their account: the other one, or the script, restores it.
- The email address belongs to a Resident: it is refused; the Operator uses another address.

## Scope

**In scope:** sign-in for the two administrators, managing Operators and areas, reading reports, and the record of changes.

**Out of scope**
- Changing reports in any way (D-147), except that closing an area rejects its unfinished reports (D-161).
- Managing Residents or their accounts.
- Drawing a border by hand (D-159).
- A screen for the record of changes; it is inspected in the database.
- Any connection to a real municipal system.
- Granting the Platform Admin role in an application.

## Existing documents that must change

These are not changed yet. They are updated once the decisions are approved. PRD v1.2 is never edited.

| Document | Change |
|---|---|
| C-01 Accounts | Operator accounts can be created by a Platform Admin; the notice of FR-71 names administrators |
| C-29 History and authorisation | The Platform Admin role and its tests |
| ARCHITECTURE.md, DESIGN-SYSTEM.md, X-01 | See issue #49 |

**Deviations from PRD v1.2:** Section 4 (no Administrator role; Operator accounts created outside the application) and Section 7.5 (Won't: "A separate web dashboard, and an Administrator role"). NFR-S2 still holds: only the team provides Operator accounts.

## Dependencies

- C-01 (sign-in and password reset), C-29 (authorisation), C-34 (what the assigned areas mean). C-33 uses the areas.

## Open questions

- The source of the four border files. OpenStreetMap is a candidate and requires a credit; settled when the feature is built. It does not change the requirements.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| It takes too much time | High | Medium | Built after the Must features; the order above; the script as fallback |
| An administrator account is stolen | Low | High | Two accounts, strong passwords, no change rights on reports, every admin change recorded |
| A wrong border is uploaded | Medium | Medium | Checks and a map view before saving; the area starts closed |
| An area is closed by mistake | Low | High | The confirmation names the number of reports and says that it cannot be undone; the closing is recorded |

## Demonstration notes

For the demo script, once the feature is built. It does not exist in the current MVP.

1. Sign in to the admin web app. Open **Areas**, add an area with its three names and its border
   file, check it on the map, and save. The area is closed.
2. Open **Operators**, add an Operator and choose the new area. Set the password from the email.
3. Back in **Areas**, open the area. A Resident can now report there, and only that Operator sees it.

**Fallback:** the script loads the four areas and one Operator for each before the demonstration.

---
*Status: DRAFT — awaiting Saeed's review. Technical plan pending.*
