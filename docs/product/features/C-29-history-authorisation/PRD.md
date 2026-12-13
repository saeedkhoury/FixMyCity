# C-29 History and authorisation — Feature PRD

| Item | Value |
|---|---|
| Feature | C-29 — History of status changes and Operator actions, and authorisation where the data is held |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-58, FR-59, FR-60 |
| Owned acceptance criteria (D-137) | AC-16.5, AC-19.1 to AC-19.9 (10) |
| Referenced, owned elsewhere | FR-46, FR-47, FR-49 to FR-51 status changes (C-18) and FR-48 rejection reason (C-19); FR-70 hiding (C-13); FR-38 Residents see only their own reports (C-08); FR-67 public fields (C-13); FR-05 roles (C-01); FR-39, FR-40 edit and withdraw (C-09, Should); FR-53 category correction (C-20, Should); FR-55 link duplicate (C-22, Should) |
| Screens and wireframes | All screens; history shown on SCR-11 Report Detail (WF-05) and SCR-13 Operator Report Detail (WF-07) |
| Responsible student | **Saeed Khoury** — specification and development (Sprint 01, 2026-12-13). |
| Specification | [`specs/C-29-history-authorisation/spec.md`](../../../../specs/C-29-history-authorisation/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | Implemented with stated gaps in the Sprint 01 MVP — see [Implementation](#implementation-sprint-01) |

## Problem

US-16 asks for every handling step to be recorded "so that the Resident can see progress", and US-19
asks that reports and details are "available only to me and to Operators". C-29 requires a history
entry saved together with each listed change and never edited or deleted (FR-58, FR-59), and checks
every request where the data is held, so that hiding a screen is never the only protection (FR-60,
PRD Section 10.1).

## Evidence

- Assumption — needs validation via the automated authorisation tests of NFR-S1 and the forced
  failure test of NFR-R2. No interviews were held (OQ-20); the need comes from US-16, US-19, the
  permission matrix of PRD Section 4 and goal G-3.

## Users

- **Resident** — relies on the private fields of their reports (photos, exact location, history,
  notes, display name) being available only to them and to Operators, while the public summary of
  FR-67 appears in City Reports; reads the history of their own reports.
- **Municipal Operator** — creates history entries through their actions, and is limited by role.
- **Guest** — may read only what FR-65 and FR-67 allow.

## Hypothesis

We believe **an atomic, permanent history and permission checks where the data is held** will **make
every handling step traceable and every report's private fields protected** for **Residents, Operators and Guests**.
We'll know we're right when **all ten owned acceptance criteria pass, 100% of the forbidden requests
in AC-19.1 to AC-19.7 are refused where the data is held (NFR-S1), and a forced failure never leaves
a status change without its history entry (NFR-R2)**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 10 of 10 | Acceptance and authorisation tests | D-137 |
| Forbidden requests refused where the data is held | 100% of AC-19.1 to AC-19.7, AC-27.4 and AC-28.4 | Automated tests that send the requests directly | NFR-S1 |
| Status changes saved without their history entry, or the reverse | 0 | Test with a forced failure between the two (AC-16.5) | NFR-R2 |
| Status changes recorded and visible to the owner | 100% | Tests after Operator changes | G-3 |
| City Reports data limited to the public fields | 100% | AC-19.8 | NFR-V8 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.6. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-58 | Every status change, and every change made under FR-39, FR-40, FR-53, FR-55 and FR-70, adds a history entry holding who made it (Resident or Operator), what changed, the previous and new values, any note or reason, and the date and time. A change and its history entry are saved together or not at all. | Both |
| FR-59 | History entries cannot be edited or deleted by any user. | Both |
| FR-60 | Every request to read or change data is checked at the place where the data is held: against the signed-in account's role and ownership, or, for a request without an account, against what FR-65 and FR-67 allow. A request the account is not permitted to make is refused, whichever screen or tool it comes from. A user cannot change their own role. | All |

**Referenced, owned elsewhere:** FR-46, FR-47, FR-49 to FR-51 (C-18) and FR-48 (C-19) and FR-70 (C-13) — the changes that
create history entries in the Must scope; FR-39, FR-40, FR-53 and FR-55 (C-09, C-20, C-22, Should) —
further changes that will create entries; FR-38 (C-08), FR-67 (C-13) and FR-05 (C-01) — the rules
that FR-60 enforces.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.6.

**US-16 — Move a report through its statuses** · FR-46, FR-47, FR-58 · SCR-13, SCR-14
*As a Municipal Operator, I want to record each step of handling, so that the Resident can see
progress.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-16.1 | H | — | — | (see C-18) | C-18 |
| AC-16.2 | H | — | — | (see C-18) | C-18 |
| AC-16.3 | E | — | — | (see C-18) | C-18 |
| AC-16.4 | X | — | — | (see C-18) | C-18 |
| AC-16.5 | E | The save fails part-way | The Operator saves a status change | Neither the status nor the history changes; an error with Retry is shown | C-29 |

**US-19 — Keep every account within its permissions** · FR-05, FR-38, FR-51, FR-59, FR-60, FR-67 · all screens
*As a Resident, I want my reports and details to be available only to me and to Operators, so that I
can report without exposing myself to other users.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-19.1 | E | A signed-in Resident | Their account requests another Resident's report beyond the public fields of FR-67 and the limited fields of FR-22 and FR-55 (photos, exact location, history, notes or name), by any means | The request is refused and none of those data is returned | C-29 |
| AC-19.2 | E | A signed-in Resident | Their account requests a status change on any report, other than withdrawing their own Submitted report (FR-40, Should), by any means | The request is refused; status and history are unchanged | C-29 |
| AC-19.3 | E | Any signed-in user | Their account requests a change of its own role | The request is refused | C-29 |
| AC-19.4 | E | A signed-in Operator | Their account requests deletion of a report or a history entry, or a change to a photo or description | The request is refused | C-29 |
| AC-19.5 | E | No user is signed in | A report photo is requested | The request is refused | C-29 |
| AC-19.6 | E | No user is signed in | A report's photos, exact location, history, Operator notes or reporter's name is requested, by any means | The request is refused and no data is returned | C-29 |
| AC-19.7 | E | No user is signed in | A report is created or a status is changed, by any means | The request is refused and nothing is stored | C-29 |
| AC-19.8 | X | Any user, signed in or not | The data returned for City Reports is inspected in a test | It contains only the fields listed in FR-67 | C-29 |
| AC-19.9 | H | A signed-in Resident | They open one of their own reports | Its photos, location, description, status and complete history are returned (FR-35) | C-29 |

**Criteria owned elsewhere that also verify C-29:** AC-16.1 (a history entry with actor, previous
and new status, date and time, C-18); AC-14.2 and AC-14.6 (the owner reads the history, C-08);
AC-27.1, AC-27.3 and AC-27.4 (hiding recorded in the history; hiding refused to Residents and
Guests, C-13); AC-28.4 (priority requests refused, C-27, Should); AC-01.4 (registration creates
Resident accounts only, C-01).

## Screens

| Screen | C-29 content | Wireframe |
|---|---|---|
| SCR-11 Report Detail and SCR-13 Operator Report Detail | The history: each entry with actor (Resident or Operator), what changed, previous and new values, note or reason, date and time; no way to edit or delete an entry | WF-05, WF-07 |
| SCR-14 Update Status | When a save fails part-way: neither status nor history changes, and an error with Retry is shown (AC-16.5) | WF-08 |
| All screens | Hiding a screen or action is never the only protection: every request is also checked where the data is held (PRD Section 10.1) | — |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report History Entry:** actor, action, previous and new values, note or reason, date and time;
  created together with the change it records; never edited or deleted by any user (FR-58, FR-59).
- **User Profile:** role — read on every request; never changed by its own user (FR-60, NFR-S2).
- **Report, Report Photo:** every read or change checked against role and ownership, or, without an
  account, against the public fields (FR-60, FR-67).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Reliability | NFR-R2 (a status change and its history entry saved together or not at all) |
| Security | NFR-S1 (forbidden requests refused where the data is held), NFR-S2 (no self-change of role; Operator accounts provided by the team), NFR-S5 (photos only to the owner and Operators), NFR-S7, NFR-S8 |
| Privacy | NFR-V3 (Operators see no account detail beyond the display name), NFR-V7 (retention of reports and history), NFR-V8 (only public fields without an account) |
| Quality | NFR-Q2 (authorisation and privacy test levels) |

## Edge cases (from the acceptance criteria and the requirements above)

- A save fails between the status and the history entry: neither changes; error with Retry
  (AC-16.5).
- A Resident requests another resident's report beyond the public fields of FR-67 and the limited
  fields of FR-22 and FR-55, a status change other than withdrawing their own Submitted report
  (FR-40, Should), or a change of their own role, by any means: refused (AC-19.1 to AC-19.3).
- An Operator requests deletion of a report or a history entry, or a change to a photo or
  description: refused (AC-19.4).
- No account: photos, exact location, history, notes, names, creating reports or changing status are
  refused; City Reports returns only the public fields (AC-19.5 to AC-19.8).
- A Resident's own report returns all its details (AC-19.9).
- History entries of a deleted account keep their action, values and time, with the actor shown as
  "Resident (deleted account)", until the report's retention ends (FR-74 (2), DP-14, C-01).

## Scope

**In scope (Must):** history entries for every status change and for the listed changes, saved
atomically (FR-58); immutable history (FR-59); and checks of every request where the data is held,
including that no user changes their own role (FR-60).

**Out of scope**
- The status rules themselves — C-18, C-19; hiding — C-13.
- An Administrator role — Won't in this version (PRD Section 7.5); audit screens — not in PRD v1.2.
- The concrete security rules and data-service configuration — technical plan (constraints in
  ADR-0001: server-side Operator role, status and history written together).

## Dependencies

- **C-01** (accounts and roles); **C-18**, **C-19**, **C-13** (changes that create entries);
  **C-08**, **C-17** (history display); the backend decision (D-135, ADR-0001), which
  constrains the technical plan only.

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Atomic history | Every listed change is saved with its history entry or not at all; entries cannot be edited or deleted | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 2 | Authorisation where the data is held | Every forbidden request in AC-19.1 to AC-19.7 is refused even when sent directly; City Reports returns only public fields | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |

## Implementation (Sprint 01)

Built in the FixMyCity Flutter app (`lib/`, pull request #38). The MVP uses synthetic data, a simulated sign-in, a simulated device position and a simulated AI; the resident app and the municipal CRM share data through a local demo server (`tool/demo.sh`), which accepts the account and role that the app sends without checking them (see C-29). **Done** = the requirement as written in PRD v1.2 is met, shown by the tests listed or by the Try-it step; **Partial** = works with the gap stated below. Demo accounts: Resident `dana@example.com` / `resident123`, Operator `operator@example.com` / `operator123`.

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-58 | Partial | A history entry with date, time and author is saved together with each status change, hiding or showing, and duplicate link | `lib/domain/models.dart`, `lib/data/report_repository.dart` | `test/report_repository_test.dart` |
| FR-59 | Partial | No screen or request edits or deletes a history entry | `lib/domain/models.dart`, `lib/data/report_repository.dart`, `lib/server/demo_server.dart` | — (no edit or delete request exists) |
| FR-60 | Partial | The repository checks the role and the owner on every read and write; the demo server applies the same rules to the account and role named in each request | `lib/data/report_repository.dart`, `lib/server/demo_server.dart`, `lib/data/report_gateway.dart` | `test/report_repository_test.dart`, `test/demo_server_test.dart`, `test/gateway_race_test.dart` (a stale poll cannot undo a saved change) |

**Try it:** In the CRM, as the Operator, change the status of one of the Resident's reports with a note; in the app, as the Resident, open that report: the history shows the change with date, time and note. Refused requests (a Resident changing a status, reading another Resident's report) are shown by `test/report_repository_test.dart` and `test/demo_server_test.dart`.

**Known gaps and deviations**

- FR-60: sign-in is simulated, so the demo server believes the account and role that each request names; a request that claims the Operator role or another account is accepted. Report photos are fetched by their random address without any check (AC-19.5, NFR-S5). Real server-side identity comes with Firebase Authentication (ADR-0001).
- FR-58: when a duplicate report is moved to another original, the history records the new original but not the previous one.
- FR-59: the CRM's "Reset demo data" (Operators only) replaces all reports and their history with the starting data, and the demo server keeps data in memory only, so history is lost when it stops.
- FR-58 and AC-16.5: the repository replaces the report and its history in one step, but no test forces a failure between the two, and a failed save shows a message without a Retry button.

## Open questions

- [ ] OQ-24 — Technical design questions that affect enforcement (for example how conflicting
  changes are detected) are answered in the technical plan; they do not change these requirements.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| A rule gap lets a Resident read another resident's report | Low | High | Automated authorisation tests send every forbidden request directly (NFR-S1); security review before release |
| A status change is saved without its history entry | Low | High | Atomic saving (FR-58, NFR-R2); forced-failure test AC-16.5 |
| An account gains the Operator role | Low | High | No user can change their own role and Operator accounts exist only when the team provides them (NFR-S2, AC-19.3) |

## Traceability

| Item | Links |
|---|---|
| Goals | G-3 (PRD v1.2 Appendix A) |
| Requirements | FR-58, FR-59, FR-60 (owned); FR-05, FR-38, FR-39, FR-40, FR-46 to FR-51, FR-53, FR-55, FR-67, FR-70 (referenced) |
| Stories | US-16 (shared with C-18), US-19 |
| Acceptance criteria | AC-16.5, AC-19.1 to AC-19.9 |
| Screens / wireframes | All screens; SCR-11 / WF-05; SCR-13 / WF-07; SCR-14 / WF-08 |
| Decisions | D-137 (criterion ownership: AC-16.5 assigned to C-29), D-135 / ADR-0001 (backend decision; technical plan only) |
| Open questions | OQ-24 |

---
*Status: Implemented with stated gaps in the Sprint 01 MVP. The requirements are those of PRD v1.2; gaps are listed under Implementation.*
