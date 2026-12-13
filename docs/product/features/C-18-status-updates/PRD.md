# C-18 Operator status updates — Feature PRD

| Item | Value |
|---|---|
| Feature | C-18 — Operator status updates with optional notes |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-46, FR-47, FR-49, FR-50, FR-51 |
| Owned acceptance criteria (D-137) | AC-16.1 to AC-16.4, AC-17.3, AC-18.1 to AC-18.4 (9) |
| Referenced, owned elsewhere | FR-48 rejection reason (C-19); FR-58 history entry saved with the change, FR-59 and FR-60 (C-29); FR-36 "Updated" marker (C-10); FR-44 Operator report detail (C-17); FR-40 Withdraw (C-09, Should); FR-55 In Review to Duplicate (C-22, Should) |
| Screens and wireframes | SCR-13 Operator Report Detail (WF-07), SCR-14 Update Status (WF-08) |
| Responsible student | **Saeed Khoury** — specification and development (Sprint 01, 2026-12-13). |
| Specification | [`specs/C-18-status-updates/spec.md`](../../../../specs/C-18-status-updates/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | Implemented with stated gaps in the Sprint 01 MVP — see [Implementation](#implementation-sprint-01) |

## Problem

PRD Section 3.1 says residents have "limited means to learn whether anything was done", and US-16
asks the Operator to record each step "so that the Resident can see progress". C-18 lets the Operator
move a report along the allowed statuses with an optional note (FR-46, FR-47), keeps final statuses
final (FR-49), prevents one Operator from overwriting another's change (FR-50), and stops Operators
from deleting reports or changing what the Resident provided (FR-51).

## Evidence

- Assumption — needs validation via the end-to-end scenario at stage I-10. No interviews were held
  (OQ-20); the need comes from PRD Section 3, DG-03 (report lifecycle) and stories US-16 to US-18.

## Users

- **Municipal Operator** — chooses the next status, optionally adds a note, and saves on Update
  Status (SCR-14).
- **Resident** — sees the new status, the note and an "Updated" marker (C-08, C-10); cannot change
  status except Withdraw (C-09, Should).
- **Not for:** Guests.

## Hypothesis

We believe **a controlled status workflow with optional notes and conflict protection** will **make
every handling step visible and trustworthy** for **Residents and Operators**.
We'll know we're right when **all nine owned acceptance criteria pass and 100% of Operator status
changes are recorded in the history and visible to the owner with date and time (G-3)**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 9 of 9 | Acceptance tests | D-137 |
| Status changes recorded and visible to the owner | 100% with date and time | Test after Operator changes | G-3 |
| Disallowed transitions that are saved | 0 | Direct requests in tests (AC-16.4) | FR-46, FR-60 (C-29), NFR-S8 |
| Concurrent changes that overwrite an earlier change | 0 | AC-18.1, AC-18.2 | FR-50 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.5. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-46 | An Operator can change a report's status only along these transitions: Submitted to In Review; In Review to In Progress, Resolved or Rejected; In Progress to Resolved or Rejected. Any other change is refused. (In Review to Duplicate is added by FR-55.) | Operator |
| FR-47 | With a status change the Operator can add a note of at most 500 characters, which the report's owner sees in the history. A note cannot be added without a status change. | Operator |
| FR-49 | A report whose status is Resolved, Rejected, Duplicate or Withdrawn cannot be moved to any other status. | Both |
| FR-50 | If a report has changed since the Operator opened it, the Operator's status change is refused; the Operator is told that the report has changed and is shown its current state before trying again. An earlier change is never overwritten. | Operator |
| FR-51 | An Operator cannot delete a report and cannot change a report's photos or description. | Operator |

**Referenced, owned elsewhere:** FR-48 (C-19) — the mandatory reason for Rejected on the same
screen; FR-58 (C-29) — the history entry saved together with each change, and FR-59 and FR-60 —
history integrity and server-side checks; FR-36 (C-10) — the owner's "Updated" marker; FR-44 (C-17)
— the screen Update Status is opened from; FR-40 (C-09, Should) — the Resident's Withdraw; FR-55
(C-22, Should) — In Review to Duplicate.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.6.

**US-16 — Move a report through its statuses** · FR-46, FR-47, FR-58 · SCR-13, SCR-14
*As a Municipal Operator, I want to record each step of handling, so that the Resident can see
progress.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-16.1 | H | A report has the status Submitted | The Operator chooses In Review and saves | The status is In Review; the history has a new entry with the Operator as actor, Submitted as previous and In Review as new status, and the date and time; the owner sees In Review with an "Updated" marker | C-18 |
| AC-16.2 | H | A report is In Review | The Operator chooses In Progress, adds a note of up to 500 characters and saves | The owner sees the note in the history | C-18 |
| AC-16.3 | E | The Operator is writing a note | They type a 501st character | The character is not accepted | C-18 |
| AC-16.4 | X | A report has the status Submitted | The Operator opens Update Status | Only In Review is offered; a request to move it directly to Resolved is refused and nothing is saved | C-18 |
| AC-16.5 | — | Save fails part-way | — | (see C-29) | C-29 |

**US-17 — Reject a report with a reason** · FR-48, FR-49 · SCR-14
*As a Municipal Operator, I want to give a reason when I reject a report, so that the Resident
understands the decision.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-17.1, AC-17.2 | — | Rejection reason | — | (see C-19) | C-19 |
| AC-17.3 | X | A report is Rejected | The Operator opens it | No status change is offered | C-18 |

**US-18 — Not overwrite another Operator's change** · FR-49, FR-50 · SCR-13, SCR-14
*As a Municipal Operator, I want to be stopped when a report has changed under me, so that two
people never record conflicting steps.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-18.1 | X | Two Operators have the same Submitted report open, and the first saves In Review | The second saves a status change | The second change is refused; the Operator is told the report has changed and sees its current state | C-18 |
| AC-18.2 | X | A report was Resolved by one Operator while another had it open as In Progress | The other tries to save Rejected | The change is refused and the status stays Resolved | C-18 |
| AC-18.3 | H | Two Operators have different reports open | Each saves an allowed status change | Both changes are saved, each with its own history entry | C-18 |
| AC-18.4 | E | An Operator's change was refused because the report had changed | They review the current state and save an allowed change | The new change is saved; the earlier change by the other Operator is unchanged | C-18 |

**Criteria owned elsewhere that also verify C-18:** AC-16.5 (a status change and its history entry
saved together or not at all, C-29); AC-19.2 (a Resident's status-change request refused, C-29);
AC-19.4 (an Operator's request to delete a report or change a photo or description refused, C-29 —
verifies FR-51); AC-14.2 and AC-14.3 (the owner sees the history and the marker, C-08, C-10);
AC-15.3 (opening without acting changes nothing, C-17).

## Screens

| Screen | C-18 content | Wireframe |
|---|---|---|
| SCR-13 Operator Report Detail | Update status, offered only while the status is not final (AC-17.3); no delete action and no way to change photos or description (FR-51) | WF-07 |
| SCR-14 Update Status | Only the allowed next statuses (FR-46); an optional note with the count "N / 500"; Save and Cancel; the message that the report has changed, with its current state, when a conflict is detected (FR-50); error with Retry if saving fails (AC-16.5, C-29). Owned elsewhere: the reason field for Rejected (C-19) | WF-08 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report:** status (one of Submitted, In Review, In Progress, Resolved, Rejected; Duplicate and
  Withdrawn only with C-22 and C-09).
- **Report History Entry:** the Operator as actor, previous and new status, the note, date and time,
  saved together with the status (FR-58, NFR-R2; C-29).
- Photos and description are never written by an Operator (FR-51).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | NFR-P4, NFR-P5 (the owner sees the new status within 5 seconds of refreshing) |
| Reliability | NFR-R2 (status and history entry saved together), NFR-R4 (15-second limit with Retry) |
| Security | FR-60 (disallowed transitions refused where the data is held, C-29); NFR-S1 through AC-19.2 (a Resident's status change) and AC-19.4 (an Operator deleting a report or changing a photo or description, FR-51); NFR-S8 (notes of at most 500 characters checked where the data is held) |
| Accessibility | NFR-A6 (status changes announced), NFR-A7, NFR-A8, NFR-A10 (applies if Update Status is presented as a dialog; SCR-14 is listed as a screen) |
| Languages | FR-61 to FR-64 (C-28): status names in three languages; notes shown as written (FR-63) |

## Edge cases (from the acceptance criteria and the requirements above)

- Submitted offers only In Review; a direct request for Resolved is refused (AC-16.4).
- A 501st note character is not accepted (AC-16.3); a note without a status change cannot be saved
  (FR-47).
- Final statuses (Resolved, Rejected, Duplicate, Withdrawn) offer no change (AC-17.3, FR-49).
- Two Operators on the same report: the second save is refused and shows the current state
  (AC-18.1, AC-18.2); after review an allowed change succeeds (AC-18.4).
- Two Operators on different reports: both changes saved (AC-18.3).
- The save fails part-way: neither status nor history changes (AC-16.5, C-29).
- An Operator tries to delete a report or edit its photos or description by any means: refused
  (FR-51, AC-19.4).

## Scope

**In scope (Must):** the allowed status transitions (FR-46), optional notes (FR-47), final statuses
(FR-49), conflict protection between Operators (FR-50), and the limits on Operator actions (FR-51).

**Out of scope**
- The mandatory rejection reason — C-19 (FR-48).
- History storage and atomic saving — C-29 (FR-58 to FR-60).
- Withdraw by the Resident — C-09 (Should); Duplicate status — C-22 (Should).
- Reopening a final report, assigning reports, deadlines — not in PRD v1.2 (no guaranteed response
  time, PRD Section 7.5).

## Dependencies

- **C-17** (opens Update Status); **C-19** (reason on the same screen); **C-29** (history, atomic
  save, server-side checks); **C-08**, **C-10** (the owner sees the change); **C-28** (three
  languages and right-to-left).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Allowed transitions | Update Status offers only the allowed next statuses; final statuses offer none; other changes are refused | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 2 | Notes | An Operator adds an optional note of up to 500 characters that the owner sees | complete (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 3 | Conflict protection | A change to a report that changed meanwhile is refused and shows the current state | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |

## Implementation (Sprint 01)

Built in the FixMyCity Flutter app (`lib/`, pull request #38). The MVP uses synthetic data, a simulated sign-in, a simulated device position and a simulated AI; the resident app and the municipal CRM share data through a local demo server (`tool/demo.sh`), which accepts the account and role that the app sends without checking them (see C-29). **Done** = the requirement as written in PRD v1.2 is met, shown by the tests listed or by the Try-it step; **Partial** = works with the gap stated below. Demo accounts: Resident `dana@example.com` / `resident123`, Operator `operator@example.com` / `operator123`.

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-46 | Done | Only the allowed next statuses are offered and accepted | `lib/domain/rules.dart (nextStatuses)`, `lib/data/report_repository.dart`, `lib/ui/screens/operator_screens.dart` | `test/rules_test.dart`, `test/report_repository_test.dart`, `test/widget_test.dart` |
| FR-47 | Done | Optional note of up to 500 characters with a status change, shown to the owner in the history | `lib/data/report_repository.dart`, `lib/crm/crm_actions.dart` | `test/report_repository_test.dart` (note stored); the 500 limit is a Try-it step |
| FR-49 | Partial | Resolved, Rejected, Duplicate and Withdrawn are final: any change is refused | `lib/domain/rules.dart (isFinal)`, `lib/data/report_repository.dart` | `test/rules_test.dart`, `test/report_repository_test.dart` |
| FR-50 | Partial | A save based on an older version of the report is refused | `lib/data/report_repository.dart`, `lib/server/demo_server.dart` | `test/report_repository_test.dart`, `test/demo_server_test.dart` |
| FR-51 | Done | Operators have no action to delete a report or change its photos or description | `lib/data/report_repository.dart`, `lib/crm/crm_report_page.dart` | Try-it step (no such action exists) |

**Try it:** As the Operator: Update status on a Submitted report (only In Review is offered) → add a note → save; the history shows it with date and time, and the Resident sees the note.

**Known gaps and deviations**

- FR-49 and AC-17.3: in the CRM, a final report still shows the "Update status" button; pressing it explains that the status is final and changes nothing. The app's Operator screen offers no change.
- FR-50: after a refused save the CRM shows a message; the current state appears with the next automatic refresh (a few seconds), not at once.
- AC-16.5 and SCR-14: a failed save shows a message without a Retry button; the Operator saves again.
- The CRM can also reject a report as "Duplicate of …" (MVP duplicate flow, team decision pending under C-22).

## Open questions

- None specific to C-18.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Two Operators record conflicting steps | Medium | High | FR-50 refusal with the current state; AC-18.1, AC-18.2 |
| A disallowed transition is saved through a direct request | Low | High | Transitions enforced where the data is held (FR-60, C-29); AC-16.4 |
| A note contains wording that confuses or upsets the Resident | Low | Medium | Notes are optional and shown as written; team guidance for Operators during the demo |

## Traceability

| Item | Links |
|---|---|
| Goals | G-3 (PRD v1.2 Appendix A) |
| Requirements | FR-46, FR-47, FR-49, FR-50, FR-51 (owned); FR-36, FR-40, FR-44, FR-48, FR-55, FR-58 to FR-60 (referenced) |
| Stories | US-16 (shared with C-29), US-17 (shared with C-19), US-18 |
| Acceptance criteria | AC-16.1 to AC-16.4, AC-17.3, AC-18.1 to AC-18.4 |
| Screens / wireframes | SCR-13 / WF-07; SCR-14 / WF-08 |
| Decisions | D-137 (criterion ownership) |
| Open questions | — |

---
*Status: Implemented with stated gaps in the Sprint 01 MVP. The requirements are those of PRD v1.2; gaps are listed under Implementation.*
