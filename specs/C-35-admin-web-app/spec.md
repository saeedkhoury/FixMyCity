# Feature Specification: C-35 Admin web app

**Feature Branch**: `docs/feature-C-35-admin-web-app` (requirements only; implementation branch created at build time)

**Created**: 2026-12-23

**Status**: Draft — based on decisions that stay PROPOSED until both team members agree

**Input**: Issue #48 and the team's answers of 2026-12-23 (D-144, D-145, D-147, D-151, D-153, D-154, D-158 to D-161).

**Sources**: [Decision register](../../docs/product/DECISION-REGISTER.md) · [ADR-0002](../../docs/architecture/adr/0002-admin-app-and-area-scoping.md) · [PRD v1.2](../../docs/product/PRD.md) · [Feature PRD](../../docs/product/features/C-35-admin-web-app/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: PRD v1.2 has no requirement for this feature, so its requirements and criteria have their own numbers (C35-R, C35-AC). FR-, AC- and NFR- numbers always mean PRD v1.2.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Manage Operators (Priority: P1)

As a Platform Admin, I want to add Operators and give them areas, so that each area's reports reach the right people.

**Why this priority**: Without Operators no area can open.

**Independent Test**: Add an Operator for Kefar Kanna, set the password from the email, sign in to the Operator console, then turn the account off.

**Acceptance Scenarios**:

1. **C35-AC1** — **Given** Kefar Kanna exists and the email address has no account, **When** a Platform Admin adds an Operator with that area, **Then** the Operator is listed with Kefar Kanna, and the email to set a password is sent
2. **C35-AC2** — **Given** the email address already has an account, **When** a Platform Admin adds an Operator with it, **Then** nothing is created and a message says the address is already used
3. **C35-AC3** — **Given** a Platform Admin adds an Operator, **When** no area is chosen, **Then** the account is created and is marked as having no area
4. **C35-AC4** — **Given** an Operator has Nazareth, **When** a Platform Admin adds Haifa and saves, **Then** the Operator sees reports of both areas at the next request
5. **C35-AC5** — **Given** an Operator has changed statuses in the past, **When** a Platform Admin turns the account off and confirms, **Then** the Operator loses access at the next request; the past changes and notes are still in the history
6. **C35-AC6** — **Given** an Operator's account is off, **When** a Platform Admin turns it on, **Then** the Operator can sign in again with the same areas
7. **C35-AC7** — **Given** an Operator is the only active one of an open area, **When** a Platform Admin starts to turn the account off or to remove the area, **Then** a warning names the area before confirming; afterwards the area list shows the warning
8. **C35-AC8** — **Given** two administrators have the same Operator open and the first has saved, **When** the second saves, **Then** the save is refused and the current values are shown

---

### User Story 2 - Manage served areas (Priority: P2)

As a Platform Admin, I want to add and open areas, so that Residents can report there.

**Why this priority**: Areas change less often than Operators and can be loaded by script at first.

**Independent Test**: Add an area from a border file, assign an Operator, open it, and close it again.

**Acceptance Scenarios**:

1. **C35-AC9** — **Given** a valid border file for Nazareth, **When** a Platform Admin enters three names and uploads it, **Then** the border is shown on a map; after saving, Nazareth is listed as closed
2. **C35-AC10** — **Given** a file that is not a border, or whose border crosses itself or overlaps another area, **When** a Platform Admin uploads it, **Then** it is refused, the reason is named, and nothing is saved
3. **C35-AC11** — **Given** an area has no active Operator, **When** a Platform Admin opens it, **Then** it stays closed and a message says to assign an Operator first
4. **C35-AC12** — **Given** a closed area has an active Operator, **When** a Platform Admin opens it, **Then** Residents can submit reports there
5. **C35-AC13** — **Given** an open area has 3 unfinished reports, **When** a Platform Admin starts to close it and confirms, **Then** the confirmation says that 3 reports will be rejected; afterwards new reports there are refused and the 3 reports are Rejected (C34-AC17)
6. **C35-AC14** — **Given** an area has reports, **When** a Platform Admin replaces its border, **Then** existing reports keep their area and new reports use the new border

---

### User Story 3 - Keep the admin app safe (Priority: P2)

As the team, we want only the two of us to have these powers, and a record of every change.

**Why this priority**: A misused admin account could give anyone access to reports.

**Independent Test**: Sign in with a Resident and an Operator account; send admin requests directly from each; make a save fail part-way.

**Acceptance Scenarios**:

1. **C35-AC15** — **Given** an Operator account, **When** it signs in to the admin web app, **Then** a message says it has no access and it is signed out
2. **C35-AC16** — **Given** a Resident, an Operator or no account, **When** an admin request is sent directly to the data service, **Then** it is refused and nothing changes
3. **C35-AC17** — **Given** a Platform Admin is signed in, **When** a request to give any account the Platform Admin role is sent, by any means, **Then** it is refused
4. **C35-AC18** — **Given** a Platform Admin changed an Operator's areas, **When** the record is inspected, **Then** it shows who, what, the previous and new areas, and the date and time
5. **C35-AC19** — **Given** saving fails part-way, **When** a Platform Admin saves a change, **Then** neither the change nor its record is stored, and an error with Retry is shown
6. **C35-AC20** — **Given** a record exists, **When** any account requests to change or delete it, **Then** the request is refused

---

### User Story 4 - Look at reports (Priority: P2)

As a Platform Admin, I want to read reports of every area, so that I can check that the service works.

**Why this priority**: The team chose read access (D-147).

**Independent Test**: Open the report list, filter by area and open a report.

**Acceptance Scenarios**:

1. **C35-AC21** — **Given** reports exist in Haifa and Tiberias, **When** a Platform Admin filters by Haifa and opens a report, **Then** the report is shown as C-34 describes, with no action that changes it
2. **C35-AC22** — **Given** the interface is in Hebrew, **When** a Platform Admin adds an Operator with the keyboard only, **Then** every step can be completed and the layout is right-to-left
3. **C35-AC23** — **Given** the connection is off, **When** a Platform Admin opens the Operator list, **Then** an error with Retry is shown

---

### Edge Cases

- The invitation email does not arrive: it can be sent again (C35-R5).
- An Operator is added before their area is open: they see no reports yet, and the area can now be opened.
- The new border no longer contains some existing reports: they keep their area.
- Closing an area is interrupted: the area already counts as closed, and the service continues until no unfinished report is left.
- More reports arrive between the confirmation and the closing: they are rejected too.
- An administrator loses access to their account: the other one, or the script, restores it.
- The email address belongs to a Resident: it is refused; the Operator uses another address.

## Requirements *(mandatory)*

### Functional Requirements

- **C35-R1** (Admin): Only an account with the Platform Admin role can use the admin web app. Any other account that signs in is told that it has no access and is signed out. The admin web app is not part of the resident app and is not linked from it.
- **C35-R2** (Admin): The Platform Admin role is granted and removed only by hand, by a trusted script outside every application. No screen offers it. A Platform Admin account is not a Resident or an Operator.
- **C35-R3** (Admin): Every admin request is checked where the data is held, whatever screen or tool sends it.
- **C35-R4** (Admin): The Operator list shows each Operator's display name, email address, areas, and whether the account is on or off. An Operator without an area is marked.
- **C35-R5** (Admin): A Platform Admin adds an Operator with a display name (FR-06 rules), an email address and zero or more areas. An email address that already has an account is refused. The new Operator receives an email to set their own password; no administrator sees or chooses it. The email can be sent again.
- **C35-R6** (Admin): A Platform Admin can change an Operator's display name and areas. The email address cannot be changed.
- **C35-R7** (Admin): A Platform Admin can turn an Operator's account off after confirming, and on again. Turned off, the Operator loses access from the next request (C-34). Status changes, notes and history entries stay. There is no permanent deletion.
- **C35-R8** (Admin): The area list shows each area's name, whether it is open or closed, and how many active Operators it has. An open area without an active Operator shows a warning. The same warning is shown before an action that would leave an open area without one.
- **C35-R9** (Admin): A Platform Admin adds an area with a name in English, Arabic and Hebrew and a border file. The border is shown on a map before saving. A file is refused, with the reason, when it is not a readable border, holds more than one shape, has fewer than three points, crosses itself, or overlaps or touches the border of another area. A new area is closed until it is opened.
- **C35-R10** (Admin): A Platform Admin can change an area's names and replace its border under the same checks. Existing reports keep their area.
- **C35-R11** (Admin): An area can be opened only when at least one active Operator is assigned to it. A Platform Admin can close an area after confirming. The confirmation says how many unfinished reports will be rejected and that this cannot be undone. The area then accepts no new reports, and the service rejects its unfinished reports (C34-R11). An area is never deleted.
- **C35-R12** (Admin): Every admin change is recorded with who made it, what changed, the previous and new values, and the date and time. The change and its record are saved together or not at all. Records cannot be changed or deleted by any user. They are deleted with the other demonstration data at the end of the course (DP-12).
- **C35-R13** (Admin): If an Operator or an area has changed since it was opened, the save is refused and the current values are shown.
- **C35-R14** (Admin): A Platform Admin can open a read-only list of the reports of every area, filter it by area, and open a report (C-34). No action that changes a report is offered.
- **C35-R15** (Admin): The admin web app follows the language, right-to-left and accessibility rules of the other screens, and can be used with a keyboard only. Without a connection, a screen shows an error with Retry and never presents data as current.

**Referenced, owned by other features**: FR-04 (password reset, C-01), FR-05 (roles, C-01), FR-44 (report fields, C-17), FR-50 (changed since opened, C-18), FR-59, FR-60 (C-29), FR-61 to FR-64 (C-28); served areas (C-33); Operator access and reading reports (C-34)

### Screens and texts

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

### Non-functional requirements that apply

- NFR-S1 to NFR-S3, NFR-S7, NFR-S8 (security). No secret is in the web app.
- NFR-V3, NFR-V7, NFR-V9 (privacy); NFR-C1, NFR-R4 (connection).
- NFR-A1 to NFR-A13; FR-61 to FR-64 (languages).

### Key Entities

- **Operator account**: display name, email address, areas, on or off.
- **Served area**: three names, border, open or closed.
- **Admin record**: who, what, previous and new values, date and time; cannot be changed.
- **Report** (read only): the fields of FR-44; never a Resident's email address.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All 23 owned acceptance criteria pass.
- **SC-002**: Time to add an Operator, assign an area and send the invitation: At most 5 minutes (provisional) (one timed run by each team member).
- **SC-003**: Admin requests from other accounts that succeed: 0 (authorisation tests that send requests directly).
- **SC-004**: Admin changes without a record: 0 (comparing changes and records in tests).

## Assumptions

- Decisions D-144, D-145, D-147, D-151, D-153, D-154, D-158 to D-161 are approved as written. If one changes, this specification changes with it.
- The feature is built after the Must features of PRD v1.2 (D-160).
- The team creates the first Platform Admin accounts by script.
