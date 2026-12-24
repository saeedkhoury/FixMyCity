# C-34 Operator area scoping — Feature PRD

| Item | Value |
|---|---|
| Feature | C-34 — An Operator sees and changes only the reports of the areas assigned to them |
| Priority | Should, after the Must features (D-160). New scope beyond PRD v1.2 |
| Owned requirements | C34-R1 to C34-R13 |
| Owned acceptance criteria | C34-AC1 to C34-AC23 (23) |
| Referenced, owned elsewhere | FR-38, FR-58 to FR-60 (C-08, C-29); FR-39 (C-09, Should); FR-43 (C-15); FR-44, FR-45 (C-17); FR-46 to FR-51 (C-18, C-19); FR-52 to FR-56 (C-16, C-20 to C-23, Should or Could); FR-57 (C-26, Could); FR-22 (C-12, Should); FR-67, FR-70 (C-13); FR-73 (C-27, Should); FR-76 (C-31, Should); coverage check (C-33); assigning areas (C-35) |
| Screens | SCR-12 to SCR-16 (Operator screens) and the Operator console |
| Lead | Fdl Abo Shaheen (documents); implementation lead not assigned yet |
| Specification | [`specs/C-34-operator-area-scoping/spec.md`](../../../../specs/C-34-operator-area-scoping/spec.md) — governs implementation |
| Source of truth | [Decision register](../../DECISION-REGISTER.md) (D-147, D-148, D-151, D-153, D-154, D-156, D-157, D-158, D-160, D-161), [ADR-0002](../../../architecture/adr/0002-admin-app-and-area-scoping.md) and [PRD v1.2](../../PRD.md) |
| Status | DRAFT — based on decisions that stay PROPOSED until both team members agree; technical plan pending |

PRD v1.2 has no requirement for this feature, so its requirements and criteria have their own numbers (C34-R, C34-AC). FR-, AC- and NFR- numbers always mean PRD v1.2.

## Problem

PRD v1.2 lets every Operator see all reports, because it has one municipality. With several areas, that
would show each municipality's staff the photos, exact locations and names from every other one. The
MVP limits only the map: an Operator still receives all reports.

## Evidence

- Assumption, not validated with users. No interviews were held (OQ-20). The need comes from the team
  (issue #47).

## Users

- **Municipal Operator** — works on the reports of the assigned areas only.
- **Resident** — their photos and exact location reach only the Operators of their area and the two administrators.
- **Platform Admin** — reads reports of every area and changes none (D-147; screens in C-35).

## Hypothesis

We believe **limiting each Operator to their own areas, where the data is held,** will **keep each
area's reports private and its list useful**. We'll know we're right when **every forbidden request
in the tests is refused and reveals nothing**.

## Success metrics

| Metric | Target | How measured |
|---|---|---|
| Owned acceptance criteria passing | 23 of 23 | Acceptance tests |
| Forbidden cross-area requests that succeed | 0 | Authorisation tests that send requests directly to the data service |
| Refusals that reveal that a report exists in another area | 0 | Comparing the answers for another area's report and for a report that does not exist |
| Stored reports with exactly one area | 100% | Inspection of stored test data |

## Requirements (owned)

| ID | Requirement | Users |
|---|---|---|
| C34-R1 | Every stored report has exactly one area. It is set where the data is held, at submission, from the coverage check (C-33). An area sent by the application is never trusted. The report also records whether the area came from the position or from the Resident's choice. | Resident |
| C34-R2 | A report keeps its area for its whole life. An edit of a Submitted report (FR-39) whose new location is in another area, or outside every open area, is refused with a message that says to withdraw the report and send a new one; the report keeps its previous values. An edit inside the same area works as FR-39 describes. | Resident |
| C34-R3 | An Operator can have one or several areas. An Operator can read and change a report only when its area is one of theirs. This applies to every item of the table "What the rule covers", and to any later feature that shows reports to Operators. | Operator |
| C34-R4 | The rule is checked where the data is held on every request (FR-60). A refused request for another area's report gives the same answer as a request for a report that does not exist. | Operator |
| C34-R5 | Duplicate links (FR-55), duplicate suggestions to Residents (FR-22) and AI duplicate proposals to Operators (FR-57) use only reports of the same area. | Both |
| C34-R6 | Counts and summaries shown to an Operator are calculated only from reports of their areas. No total that includes other areas is shown. | Operator |
| C34-R7 | An Operator with several areas sees one list, newest first, with the area's name on each report. Choosing one of their areas as a filter is offered when they have more than one. | Operator |
| C34-R8 | An Operator without areas can sign in and sees no reports, only a message that no area is assigned and to contact the team. No default area is used. | Operator |
| C34-R9 | When an area is removed from an Operator, or their account is turned off, the change applies to their next request, also when they are signed in. An open report of that area closes with a message, and a change that was not saved is refused. | Operator |
| C34-R10 | A report in the wrong area is rejected by its Operator with a reason (FR-48). It is not moved. The rejection screen offers the prepared reason "This place is in another municipality. Please send a new report and choose the correct municipality.", which the Operator can edit. | Operator |
| C34-R11 | When an area is closed (C-35), each of its reports that is Submitted, In Review or In Progress becomes Rejected with the fixed reason "FixMyCity no longer serves this area, so this report was closed." The service makes the change: the history entry names FixMyCity, not a person, and the owner gets the "Updated" marker (FR-36). Finished reports do not change. The area's Operators can still read its reports. A report whose area is open but has no Operator stays Submitted until one is assigned. | Operator |
| C34-R12 | A Platform Admin can read the reports of every area with the fields of FR-44, their photos and history. Every request by a Platform Admin to change a report is refused. Closing an area is not such a request: the service rejects the reports (C34-R11). | Admin |
| C34-R13 | City Reports, as a list and as a map, stays the same for everyone: all areas, with the fields of FR-67 only. An Operator can hide or show (FR-70) only reports of their own areas. | All |

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case.

**Work only on my areas**
*As a Municipal Operator, I want to see only the reports of my areas, so that I handle what is mine and others' reports stay private.*

| AC | Type | Requirement | Given | When | Then |
|---|---|---|---|---|---|
| C34-AC1 | H | C34-R1, C34-R3 | reports exist in Nazareth and Haifa | Operator A opens Operator Reports | only the Nazareth reports are listed |
| C34-AC2 | H | C34-R3, C34-R7 | an Operator has Nazareth and Kefar Kanna | they open Operator Reports | the reports of both are in one list, newest first, each with its area's name |
| C34-AC3 | H | C34-R7 | an Operator has two areas | they choose one of them as the filter | only its reports are listed; other areas are not offered |
| C34-AC4 | H | C34-R6 | Nazareth has 3 reports and Haifa has 5 | Operator A opens the summary or the dashboard | every count is calculated from 3 reports |
| C34-AC5 | H | C34-R3 | reports exist in Nazareth and Haifa | Operator A opens the Operator map | no Haifa report is shown or counted |
| C34-AC6 | H | C34-R13 | reports exist in Nazareth and Haifa | Operator A opens City Reports | the reports of both are listed with the fields of FR-67 only |

**Refuse requests across areas**
*As a Resident, I want only my area's staff to see my photos and exact location, so that my data is not spread.*

| AC | Type | Requirement | Given | When | Then |
|---|---|---|---|---|---|
| C34-AC7 | E | C34-R3, C34-R4 | Operator A knows the identifier of a Haifa report | their account requests the report, its history or its photos, by any means | the request is refused and none of these data is returned |
| C34-AC8 | E | C34-R4 | Operator A requests a Haifa report and then a report that does not exist | both answers are compared | they are the same |
| C34-AC9 | E | C34-R3 | a Haifa report is In Review | Operator A's account requests a change of its status, category or priority, or hiding, by any means | the request is refused; the report and its history are unchanged |
| C34-AC10 | E | C34-R3, C34-R6 | reports exist in Haifa | Operator A's account requests a list or a count that includes Haifa | the whole request is refused |
| C34-AC11 | E | C34-R5 | Operator A has a Nazareth report In Review | they request a duplicate link to a Haifa report | the request is refused and no Haifa report is offered for selection |
| C34-AC12 | X | C34-R5 | a similar report exists only in another area | a Resident submits, or AI duplicate proposals are made | the other area's report is not suggested |
| C34-AC13 | E | C34-R1 | a request sent directly to the data service names Haifa for a position in Nazareth | the report is stored | its area is Nazareth |

**Handle changes of areas and accounts**
*As the team, we want changes of areas to apply at once, so that nobody keeps access they should not have.*

| AC | Type | Requirement | Given | When | Then |
|---|---|---|---|---|---|
| C34-AC14 | X | C34-R8 | an Operator has no area | they sign in | the message that no area is assigned is shown, with no reports and no counts |
| C34-AC15 | X | C34-R9 | an Operator has a Nazareth report open | Nazareth is removed from them and they save a status change | the change is refused, the report closes with a message, and the report is unchanged |
| C34-AC16 | X | C34-R9 | an Operator is signed in | their account is turned off and they refresh the list | no report is returned |
| C34-AC17 | X | C34-R11 | an area has one report in each of Submitted, In Review, In Progress and Resolved | the area is closed | the first three are Rejected with the fixed reason and a history entry that names FixMyCity; the Resolved report is unchanged; its Operator can still open all four |
| C34-AC18 | X | C34-R11 | the only Operator of an area is turned off | a Resident submits a report there | it is stored as Submitted and is visible to an Operator as soon as one is assigned |

**Keep one area for each report**
*As a Resident, I want to know what to do when my report is in the wrong place, so that it reaches the right people.*

| AC | Type | Requirement | Given | When | Then |
|---|---|---|---|---|---|
| C34-AC19 | H | C34-R2 | a report in Nazareth is Submitted | its owner changes the location to another place in Nazareth | the edit is saved and the history shows it |
| C34-AC20 | E | C34-R2 | a report in Nazareth is Submitted | its owner changes the location to a place in Haifa | the edit is refused with the message to withdraw and send a new report; the report is unchanged |
| C34-AC21 | H | C34-R10 | a report In Review is in the wrong area | the Operator rejects it with the prepared reason | the owner sees the status Rejected and the reason |

**Let an administrator look, not change**
*As a Platform Admin, I want to read reports of every area, so that I can check that the service works.*

| AC | Type | Requirement | Given | When | Then |
|---|---|---|---|---|---|
| C34-AC22 | H | C34-R12 | reports exist in Nazareth and Haifa | a Platform Admin opens a report of each | the fields of FR-44, the photos and the history are shown; the Resident's email address is not |
| C34-AC23 | E | C34-R12 | a Platform Admin is signed in | their account requests any change to a report, by any means | the request is refused and the report is unchanged |

## Screens and texts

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

## Data touched

- **Report**: its area (set once) and the source of the area.
- **Operator account** (read): assigned areas, on or off.
- **Served area** (read): name, open or closed.
- Lists, photos and history of a report follow the rule of their report.

## Non-functional requirements that apply

- NFR-S1, NFR-S2, NFR-S8 (checks where the data is held); NFR-S5 changes: a photo is served to its owner, the Operators of its area and Platform Admins.
- NFR-V3, NFR-V8, NFR-V9 (privacy); NFR-P8 (first 20 reports within 3 seconds, also with several areas).
- NFR-A1 to NFR-A13; FR-61 to FR-64 (languages).

## Edge cases

- The Operator has several areas and one is removed: the others keep working.
- A border is replaced later: existing reports keep their area; only new reports use the new border.
- An Operator saves a status change while the area closes: the change that arrives second is refused (FR-50). No unfinished report is left in a closed area.
- A closed area is opened again: its rejected reports stay Rejected (FR-49), and their owners can send new reports.
- A report without an area cannot be created. Demonstration data is given an area when it is loaded.
- C-09 (withdraw) is a Should feature. Until it is built, the message for an edit into another area cannot appear, because editing is part of the same feature.
- A Resident's status notifications (C-11, Could) concern their own reports only and are not affected.

## Scope

**In scope:** the area of a report, the visibility rule for Operators and Platform Admins, its enforcement, and the related messages.

**Out of scope**
- Moving a report to another area (D-156).
- Assigning a report to one Operator inside an area.
- Managing Operators and areas — C-35.
- Changes to City Reports.

## Existing documents that must change

These are not changed yet. They are updated once the decisions are approved. PRD v1.2 is never edited.

| Document | Change |
|---|---|
| C-15 to C-23 | "All reports" becomes "all reports of the Operator's areas" |
| C-09 Edit or withdraw | No edit into another area |
| C-12, C-22, C-26 Duplicates | Only within one area |
| C-13 City Reports | Hide and show only in the Operator's areas |
| C-19 Rejection | The prepared reason for a wrong area |
| C-18 Status updates | Closing an area moves unfinished reports to Rejected, also from Submitted |
| C-08 My Reports | The "Updated" marker and the fixed reason when an area closes |
| C-27 AI priority | Visible to the area's Operators |
| C-29 History and authorisation | The area check and its tests; history entries made by the service |
| C-01 Accounts (FR-71) | The notice names administrators |

**Deviations from PRD v1.2:** Section 4 (Operator row and permission matrix), FR-43, FR-44, FR-52, FR-55, FR-56 and AC-15.1 ("all reports"); FR-39 (no edit into another area); FR-46 and FR-58 (closing an area rejects unfinished reports, and the history names the service); FR-22 (same area only); FR-71 and NFR-S5 (administrators can read). The register lists them under D-144 to D-161.

## Dependencies

- C-33 (the area of a new report), C-29 (authorisation), C-35 or a script (Operators and their areas).

## Open questions

- None for the requirements.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| A new screen or count forgets the rule | Medium | High | The rule sits where the data is held; the cross-area tests run for every Operator feature |
| An administrator account is misused | Low | High | Two accounts only, granted by hand; no change rights; the notice names administrators |
| Several areas make the list slow | Low | Medium | Paging (NFR-P8), timed runs |

## Notes for the technical plan

[ADR-0002](../../../architecture/adr/0002-admin-app-and-area-scoping.md) describes the rules and functions
that enforce this feature, and the emulator tests with Operator A and Operator B. In the MVP code,
`areaOf` falls back to Tiberias and the demo server does not filter by area; both must change.

---
*Status: DRAFT — awaiting Saeed's review. Technical plan pending.*
