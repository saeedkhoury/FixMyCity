# Feature Specification: C-34 Operator area scoping

**Feature Branch**: `docs/feature-C-34-operator-area-scoping` (requirements only; implementation branch created at build time)

**Created**: 2026-12-23

**Status**: Draft — based on decisions that stay PROPOSED until both team members agree

**Input**: Issue #47 and the team's answers of 2026-12-23 (D-147, D-148, D-151, D-153, D-154, D-156, D-157, D-158, D-160, D-161).

**Sources**: [Decision register](../../docs/product/DECISION-REGISTER.md) · [ADR-0002](../../docs/architecture/adr/0002-admin-app-and-area-scoping.md) · [PRD v1.2](../../docs/product/PRD.md) · [Feature PRD](../../docs/product/features/C-34-operator-area-scoping/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: PRD v1.2 has no requirement for this feature, so its requirements and criteria have their own numbers (C34-R, C34-AC). FR-, AC- and NFR- numbers always mean PRD v1.2.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Work only on my areas (Priority: P1)

As a Municipal Operator, I want to see only the reports of my areas, so that I handle what is mine and others' reports stay private.

**Why this priority**: It is the privacy guarantee of this feature.

**Independent Test**: Seed reports in Nazareth and Haifa. Sign in as Operator A (Nazareth) and Operator B (Haifa), and compare every list, count and map.

**Acceptance Scenarios**:

1. **C34-AC1** — **Given** reports exist in Nazareth and Haifa, **When** Operator A opens Operator Reports, **Then** only the Nazareth reports are listed
2. **C34-AC2** — **Given** an Operator has Nazareth and Kefar Kanna, **When** they open Operator Reports, **Then** the reports of both are in one list, newest first, each with its area's name
3. **C34-AC3** — **Given** an Operator has two areas, **When** they choose one of them as the filter, **Then** only its reports are listed; other areas are not offered
4. **C34-AC4** — **Given** Nazareth has 3 reports and Haifa has 5, **When** Operator A opens the summary or the dashboard, **Then** every count is calculated from 3 reports
5. **C34-AC5** — **Given** reports exist in Nazareth and Haifa, **When** Operator A opens the Operator map, **Then** no Haifa report is shown or counted
6. **C34-AC6** — **Given** reports exist in Nazareth and Haifa, **When** Operator A opens City Reports, **Then** the reports of both are listed with the fields of FR-67 only

---

### User Story 2 - Refuse requests across areas (Priority: P2)

As a Resident, I want only my area's staff to see my photos and exact location, so that my data is not spread.

**Why this priority**: A hidden button is not protection (FR-60).

**Independent Test**: Send each request directly to the data service as Operator A, using identifiers of Haifa reports.

**Acceptance Scenarios**:

1. **C34-AC7** — **Given** Operator A knows the identifier of a Haifa report, **When** their account requests the report, its history or its photos, by any means, **Then** the request is refused and none of these data is returned
2. **C34-AC8** — **Given** Operator A requests a Haifa report and then a report that does not exist, **When** both answers are compared, **Then** they are the same
3. **C34-AC9** — **Given** a Haifa report is In Review, **When** Operator A's account requests a change of its status, category or priority, or hiding, by any means, **Then** the request is refused; the report and its history are unchanged
4. **C34-AC10** — **Given** reports exist in Haifa, **When** Operator A's account requests a list or a count that includes Haifa, **Then** the whole request is refused
5. **C34-AC11** — **Given** Operator A has a Nazareth report In Review, **When** they request a duplicate link to a Haifa report, **Then** the request is refused and no Haifa report is offered for selection
6. **C34-AC12** — **Given** a similar report exists only in another area, **When** a Resident submits, or AI duplicate proposals are made, **Then** the other area's report is not suggested
7. **C34-AC13** — **Given** a request sent directly to the data service names Haifa for a position in Nazareth, **When** the report is stored, **Then** its area is Nazareth

---

### User Story 3 - Handle changes of areas and accounts (Priority: P2)

As the team, we want changes of areas to apply at once, so that nobody keeps access they should not have.

**Why this priority**: An Operator can lose an area while signed in.

**Independent Test**: Remove an area, turn an account off, and close an area while the Operator is signed in.

**Acceptance Scenarios**:

1. **C34-AC14** — **Given** an Operator has no area, **When** they sign in, **Then** the message that no area is assigned is shown, with no reports and no counts
2. **C34-AC15** — **Given** an Operator has a Nazareth report open, **When** Nazareth is removed from them and they save a status change, **Then** the change is refused, the report closes with a message, and the report is unchanged
3. **C34-AC16** — **Given** an Operator is signed in, **When** their account is turned off and they refresh the list, **Then** no report is returned
4. **C34-AC17** — **Given** an area has one report in each of Submitted, In Review, In Progress and Resolved, **When** the area is closed, **Then** the first three are Rejected with the fixed reason and a history entry that names FixMyCity; the Resolved report is unchanged; its Operator can still open all four
5. **C34-AC18** — **Given** the only Operator of an area is turned off, **When** a Resident submits a report there, **Then** it is stored as Submitted and is visible to an Operator as soon as one is assigned

---

### User Story 4 - Keep one area for each report (Priority: P2)

As a Resident, I want to know what to do when my report is in the wrong place, so that it reaches the right people.

**Why this priority**: Reports are never moved between areas (D-156, D-157).

**Independent Test**: Edit a Submitted report inside and across a border; reject a report that is in the wrong area.

**Acceptance Scenarios**:

1. **C34-AC19** — **Given** a report in Nazareth is Submitted, **When** its owner changes the location to another place in Nazareth, **Then** the edit is saved and the history shows it
2. **C34-AC20** — **Given** a report in Nazareth is Submitted, **When** its owner changes the location to a place in Haifa, **Then** the edit is refused with the message to withdraw and send a new report; the report is unchanged
3. **C34-AC21** — **Given** a report In Review is in the wrong area, **When** the Operator rejects it with the prepared reason, **Then** the owner sees the status Rejected and the reason

---

### User Story 5 - Let an administrator look, not change (Priority: P2)

As a Platform Admin, I want to read reports of every area, so that I can check that the service works.

**Why this priority**: The team chose read access without changes (D-147).

**Independent Test**: Sign in as a Platform Admin, open reports of two areas, and send change requests directly.

**Acceptance Scenarios**:

1. **C34-AC22** — **Given** reports exist in Nazareth and Haifa, **When** a Platform Admin opens a report of each, **Then** the fields of FR-44, the photos and the history are shown; the Resident's email address is not
2. **C34-AC23** — **Given** a Platform Admin is signed in, **When** their account requests any change to a report, by any means, **Then** the request is refused and the report is unchanged

---

### Edge Cases

- The Operator has several areas and one is removed: the others keep working.
- A border is replaced later: existing reports keep their area; only new reports use the new border.
- An Operator saves a status change while the area closes: the change that arrives second is refused (FR-50). No unfinished report is left in a closed area.
- A closed area is opened again: its rejected reports stay Rejected (FR-49), and their owners can send new reports.
- A report without an area cannot be created. Demonstration data is given an area when it is loaded.
- C-09 (withdraw) is a Should feature. Until it is built, the message for an edit into another area cannot appear, because editing is part of the same feature.
- A Resident's status notifications (C-11, Could) concern their own reports only and are not affected.

## Requirements *(mandatory)*

### Functional Requirements

- **C34-R1** (Resident): Every stored report has exactly one area. It is set where the data is held, at submission, from the coverage check (C-33). An area sent by the application is never trusted. The report also records whether the area came from the position or from the Resident's choice.
- **C34-R2** (Resident): A report keeps its area for its whole life. An edit of a Submitted report (FR-39) whose new location is in another area, or outside every open area, is refused with a message that says to withdraw the report and send a new one; the report keeps its previous values. An edit inside the same area works as FR-39 describes.
- **C34-R3** (Operator): An Operator can have one or several areas. An Operator can read and change a report only when its area is one of theirs. This applies to every item of the table "What the rule covers", and to any later feature that shows reports to Operators.
- **C34-R4** (Operator): The rule is checked where the data is held on every request (FR-60). A refused request for another area's report gives the same answer as a request for a report that does not exist.
- **C34-R5** (Both): Duplicate links (FR-55), duplicate suggestions to Residents (FR-22) and AI duplicate proposals to Operators (FR-57) use only reports of the same area.
- **C34-R6** (Operator): Counts and summaries shown to an Operator are calculated only from reports of their areas. No total that includes other areas is shown.
- **C34-R7** (Operator): An Operator with several areas sees one list, newest first, with the area's name on each report. Choosing one of their areas as a filter is offered when they have more than one.
- **C34-R8** (Operator): An Operator without areas can sign in and sees no reports, only a message that no area is assigned and to contact the team. No default area is used.
- **C34-R9** (Operator): When an area is removed from an Operator, or their account is turned off, the change applies to their next request, also when they are signed in. An open report of that area closes with a message, and a change that was not saved is refused.
- **C34-R10** (Operator): A report in the wrong area is rejected by its Operator with a reason (FR-48). It is not moved. The rejection screen offers the prepared reason "This place is in another municipality. Please send a new report and choose the correct municipality.", which the Operator can edit.
- **C34-R11** (Operator): When an area is closed (C-35), each of its reports that is Submitted, In Review or In Progress becomes Rejected with the fixed reason "FixMyCity no longer serves this area, so this report was closed." The service makes the change: the history entry names FixMyCity, not a person, and the owner gets the "Updated" marker (FR-36). Finished reports do not change. The area's Operators can still read its reports. A report whose area is open but has no Operator stays Submitted until one is assigned.
- **C34-R12** (Admin): A Platform Admin can read the reports of every area with the fields of FR-44, their photos and history. Every request by a Platform Admin to change a report is refused. Closing an area is not such a request: the service rejects the reports (C34-R11).
- **C34-R13** (All): City Reports, as a list and as a map, stays the same for everyone: all areas, with the fields of FR-67 only. An Operator can hide or show (FR-70) only reports of their own areas.

**Referenced, owned by other features**: FR-38, FR-58 to FR-60 (C-08, C-29); FR-39 (C-09, Should); FR-43 (C-15); FR-44, FR-45 (C-17); FR-46 to FR-51 (C-18, C-19); FR-52 to FR-56 (C-16, C-20 to C-23, Should or Could); FR-57 (C-26, Could); FR-22 (C-12, Should); FR-67, FR-70 (C-13); FR-73 (C-27, Should); FR-76 (C-31, Should); coverage check (C-33); assigning areas (C-35)

### Screens and texts

**What the rule covers**

| Item | Feature | Limited to the Operator's areas |
|---|---|---|
| List and filters | C-15, C-16 | Yes |
| Report detail, photos, history | C-17, C-29 | Yes |
| Status changes, notes, rejection | C-18, C-19 | Yes |
| Category, priority, AI-suggested priority | C-20, C-21, C-27 | Yes |
| Duplicate links and AI duplicate proposals | C-22, C-26 | Yes, and within one area |
| Counts, dashboard, analytics | C-23 and the console | Yes |
| Operator map | Console | Yes |
| Hide from City Reports | C-13 | Yes |
| City Reports list and map | C-13, C-31 | No: public for everyone, fields of FR-67 only |

The issue lists the City Reports map among the limited items. It is public (FR-76), so only the
Operator map is limited.

The Arabic and Hebrew texts are drafts; a native speaker must check them.

| Where | English | Arabic | Hebrew |
|---|---|---|---|
| No area | No area is assigned to your account. Contact the FixMyCity team. | لم يتم تعيين أي منطقة لحسابك. تواصل مع فريق FixMyCity. | לא הוקצה אזור לחשבון שלך. יש לפנות לצוות FixMyCity. |
| Report no longer available | You can no longer open this report. | لم يعد بإمكانك فتح هذا البلاغ. | אין לך עוד גישה לדיווח הזה. |
| Edit into another area | This place is in another area. Withdraw this report and send a new one. | هذا المكان يقع في منطقة أخرى. اسحب هذا البلاغ وأرسل بلاغًا جديدًا. | המקום הזה נמצא באזור אחר. יש לבטל את הדיווח ולשלוח דיווח חדש. |
| Prepared rejection reason | This place is in another municipality. Please send a new report and choose the correct municipality. | هذا المكان يتبع بلدية أخرى. يرجى إرسال بلاغ جديد واختيار البلدية الصحيحة. | המקום הזה שייך לרשות מקומית אחרת. יש לשלוח דיווח חדש ולבחור את הרשות הנכונה. |
| Reason when an area closes | FixMyCity no longer serves this area, so this report was closed. | لم يعد FixMyCity يخدم هذه المنطقة، لذلك أُغلق هذا البلاغ. | FixMyCity כבר לא פעיל באזור הזה, ולכן הדיווח נסגר. |

The prepared reason is stored as the Operator saves it, in the Operator's language, and is not
translated afterwards (FR-63). The reason when an area closes is a fixed text of the application, so it is
shown in the reader's language. Messages are announced by a screen reader and meet a contrast of 4.5:1.

### Non-functional requirements that apply

- NFR-S1, NFR-S2, NFR-S8 (checks where the data is held); NFR-S5 changes: a photo is served to its owner, the Operators of its area and Platform Admins.
- NFR-V3, NFR-V8, NFR-V9 (privacy); NFR-P8 (first 20 reports within 3 seconds, also with several areas).
- NFR-A1 to NFR-A13; FR-61 to FR-64 (languages).

### Key Entities

- **Report**: its area (set once) and the source of the area.
- **Operator account** (read): assigned areas, on or off.
- **Served area** (read): name, open or closed.
- Lists, photos and history of a report follow the rule of their report.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All 23 owned acceptance criteria pass.
- **SC-002**: Forbidden cross-area requests that succeed: 0 (authorisation tests that send requests directly to the data service).
- **SC-003**: Refusals that reveal that a report exists in another area: 0 (comparing the answers for another area's report and for a report that does not exist).
- **SC-004**: Stored reports with exactly one area: 100% (inspection of stored test data).

## Assumptions

- Decisions D-147, D-148, D-151, D-153, D-154, D-156, D-157, D-158, D-160, D-161 are approved as written. If one changes, this specification changes with it.
- The feature is built after the Must features of PRD v1.2 (D-160).
- An Operator account is created and assigned by a Platform Admin (C-35) or by a script.
