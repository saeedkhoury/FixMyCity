# C-08 My Reports — Feature PRD

| Item | Value |
|---|---|
| Feature | C-08 — My Reports and Report Detail with timestamped history |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-34, FR-35, FR-37, FR-38 |
| Owned acceptance criteria (D-137) | AC-14.1, AC-14.2, AC-14.4, AC-14.5, AC-14.6 (5) |
| Referenced, owned elsewhere | FR-36 "Updated" marker and count (C-10); FR-58 history entries and FR-60 server-side checks (C-29); FR-46, FR-47, FR-49 to FR-51 status changes and notes (C-18), FR-48 rejection reason (C-19); FR-67 public summary in City Reports (C-13); FR-22 duplicate suggestions (C-12, Should); FR-39, FR-40 Edit and Withdraw (C-09, Should); FR-55 duplicate link (C-22, Should) |
| Screens and wireframes | SCR-05 My Reports (WF-02), SCR-11 Report Detail (WF-05) |
| Responsible student | **Fdl Abo Shaheen** — specification and development (Sprint 01, 2026-12-13). |
| Specification | [`specs/C-08-my-reports/spec.md`](../../../../specs/C-08-my-reports/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | Implemented with stated gaps in the Sprint 01 MVP — see [Implementation](#implementation-sprint-01) |

## Problem

PRD Section 3.1 says residents have "limited means to learn whether anything was done", and
Section 3.3 states the need to "see what happened to it without calling again". US-14 asks to see
the status and history of one's reports "so that I know what happened without calling". C-08 gives
each Resident a list of their own reports and a detail screen with the current status and the
complete, timestamped history, and keeps other residents' reports private except for the public
summary (FR-38).

## Evidence

- Assumption — needs validation via the usability session at stage I-10. No interviews were held
  (OQ-20); the need comes from PRD Section 3 and US-14 ("so that I know what happened without
  calling").

## Users

- **Resident** — opens My Reports (SCR-05) and Report Detail (SCR-11) for their own reports.
- **Not for:** Guests — My Reports shows a prompt to sign in or create an account instead (SCR-05,
  C-13); Municipal Operators — they use Operator Reports (C-15) and Operator Report Detail (C-17);
  My Reports is not offered to them (AC-02.2).

## Hypothesis

We believe **a private list and a detail screen with the complete timestamped history** will
**remove the need to call and ask** for **Residents who submitted reports**.
We'll know we're right when **all five owned acceptance criteria pass and 100% of Operator status
changes are visible to the owner with date and time (G-3)**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 5 of 5 | Acceptance tests | D-137 |
| Status changes visible to the owner with date and time | 100% | Test after Operator changes | G-3 |
| My Reports ready after sign-in | Within 3 seconds for an account with 20 reports | Timed runs on the reference network | NFR-P1 |
| Latest status visible after opening or refreshing | Within 5 seconds | Timed runs after an Operator change | NFR-P5 |
| Other residents' reports exposed | 0 | Authorisation tests (AC-19.1, C-29) | FR-38, NFR-S1 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.4. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-34 | My Reports lists only the signed-in Resident's reports, each with its category, current status and submission date, most recently submitted first (DP-03). When there are no reports, the screen says so and offers New Report. | Resident |
| FR-35 | The Resident can open any of their reports and see its photos, category, location, description, current status and complete history, with the date and time of every entry and any Operator note or rejection reason. | Resident |
| FR-37 | Opening or refreshing My Reports or Report Detail shows the status currently stored for each report. | Resident |
| FR-38 | A Resident cannot view, change or receive any other resident's report through the application, except the public summary of FR-67 and the limited information in FR-22 and FR-55. | Resident |

**Referenced, owned elsewhere:** FR-36 (C-10) — the "Updated" marker and count on the same list;
FR-58 and FR-60 (C-29) — what each history entry holds and the server-side enforcement of FR-38;
FR-46, FR-47, FR-49 to FR-51 (C-18) and FR-48 (C-19) — the status changes, notes and reasons shown; FR-67 (C-13),
FR-22 (C-12, Should) and FR-55 (C-22, Should) — the only exceptions to FR-38; FR-39 and FR-40 (C-09,
Should) — Edit and Withdraw on Report Detail.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.5.

**US-14 — Follow my reports** · FR-34 to FR-38 · SCR-05, SCR-11
*As a Resident, I want to see the status and history of my reports, so that I know what happened
without calling.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-14.1 | H | A Resident has submitted reports | They open My Reports | Only their own reports are listed, each with category, status and submission date, newest first | C-08 |
| AC-14.2 | H | A report has had two status changes | The Resident opens it | Report Detail shows the current status and a history with three entries, each with date and time, and any note | C-08 |
| AC-14.3 | — | "Updated" marker | — | (see C-10) | C-10 |
| AC-14.4 | X | A Resident has no reports | They open My Reports | The screen says there are no reports yet and offers New Report | C-08 |
| AC-14.5 | E | The device has no connection | The Resident opens or refreshes My Reports | A connection-error state with Retry is shown; no stored data is presented as current | C-08 |
| AC-14.6 | X | A report was rejected with a reason | Its owner opens it | The status Rejected and the reason are shown in the history | C-08 |

**Criteria owned elsewhere that also verify C-08:** AC-05.1 (a new report is first in My Reports,
C-03); AC-14.3 ("Updated" marker, C-10); AC-16.1 (the owner sees In Review after an Operator change,
C-18); AC-17.1 to AC-17.3 (rejection reason, C-19 and C-18); AC-19.1 (a Resident's request for
another resident's report is refused, C-29); AC-22.1 (a category correction shown in the history,
C-20, Should).

## Screens

| Screen | C-08 content | Wireframe |
|---|---|---|
| SCR-05 My Reports | The signed-in Resident's reports, newest first, each with category, status (icon and label) and submission date; Refresh; the empty state with New Report; loading and connection-error states with Retry. On the same list, owned elsewhere: the "Updated" marker and count (C-10). A Guest sees a sign-in prompt instead (C-13) | WF-02 |
| SCR-11 Report Detail | Photos, category, location, description, current status and the complete history — each entry with date and time and any note or rejection reason; back to My Reports. Edit and Withdraw appear only while the status is Submitted and only when C-09 (Should) is built | WF-05 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report (read):** category, location text or coordinates, description, status, submission date,
  photos. The owner never sees the Operator's priority or the AI-suggested priority (FR-54, FR-73).
- **Report History Entry (read):** actor, action, previous and new values, note or reason, date and
  time (FR-58).
- **Report (write, owned by C-10):** when the owner last viewed it — updated when Report Detail is
  opened.

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | NFR-P1 (My Reports within 3 seconds for 20 reports), NFR-P4, NFR-P5 (latest status within 5 seconds) |
| Reliability and connection | NFR-R4 (15-second limit), NFR-C1 (connection-error state with Retry, never stale data as current), NFR-C3 |
| Security | NFR-S1 (forbidden requests refused where the data is held), NFR-S5 (photos only to the owner and Operators) |
| Privacy | NFR-V6 (no report kept on the device), NFR-V7 (retention) |
| Accessibility | NFR-A1 to NFR-A13, in particular status by icon and label, not colour alone (NFR-A7), photo descriptions (NFR-A5) and reading order of the history in both directions (NFR-A9) |
| Languages | FR-61 to FR-64 (C-28): dates and times in the interface language; Operator notes shown as written (FR-63) |

## Edge cases (from the acceptance criteria and the requirements above)

- No reports: the empty state offers New Report (AC-14.4).
- No connection: a connection-error state with Retry; nothing stored is presented as current
  (AC-14.5, NFR-C1).
- A rejected report: Rejected and the reason appear in the history (AC-14.6).
- An Operator changes the status while the Resident has the screen open: the stored status appears
  on the next opening or refresh (FR-37); no live push is required in the Must scope.
- A request for another resident's report by any means is refused where the data is held (FR-38,
  FR-60; AC-19.1, owned by C-29).
- A note written in another language is shown as written, not translated (FR-63, PRD Section 7.5).
- Withdrawn and Duplicate statuses appear only when C-09 and C-22 are built (PRD Section 7.3).

## Scope

**In scope (Must):** the Resident's own report list (FR-34), Report Detail with the complete
timestamped history (FR-35), showing the stored status on opening and refreshing (FR-37), and
keeping other residents' reports private (FR-38).

**Out of scope**
- The "Updated" marker and count — C-10 (FR-36); push notifications — C-11 (Could).
- Editing or withdrawing a report — C-09 (Should).
- The public City Reports list — C-13; the Operator's views — C-15, C-17.
- Search, filters or sorting choices in My Reports — not in PRD v1.2 (newest first only, DP-03).

## Dependencies

- **C-03** (reports exist); **C-18**, **C-19** (status changes, notes, reasons); **C-29** (history
  entries and server-side authorisation); **C-10** (markers on the same list); **C-13** (Guest
  prompt on SCR-05); **C-28** (three languages and right-to-left).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | My Reports list | A Resident sees only their own reports, newest first, with empty, loading and error states | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 2 | Report Detail and history | A Resident opens a report and sees the complete timestamped history with notes and reasons | complete (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 3 | Current and private | Opening or refreshing shows the stored status; other residents' reports are refused | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |

## Implementation (Sprint 01)

Built in the FixMyCity Flutter app (`lib/`, pull request #38). The MVP uses synthetic data, a simulated sign-in, a simulated device position and a simulated AI; the resident app and the municipal CRM share data through a local demo server (`tool/demo.sh`), which accepts the account and role that the app sends without checking them (see C-29). **Done** = the requirement as written in PRD v1.2 is met, shown by the tests listed or by the Try-it step; **Partial** = works with the gap stated below. Demo accounts: Resident `dana@example.com` / `resident123`, Operator `operator@example.com` / `operator123`.

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-34 | Done | My Reports lists the Resident's own reports, newest first, with an empty state | `lib/ui/screens/my_reports_screen.dart`, `lib/data/report_repository.dart (myReports)` | `test/report_repository_test.dart` |
| FR-35 | Done | Report Detail shows the current status and the complete history, each entry with date and time, note and reason | `lib/ui/screens/report_detail_screen.dart` | Try-it step; `test/report_detail_tabs_test.dart` (the history tab opens) |
| FR-37 | Partial | Opening or refreshing shows the status the app last received; the app asks the demo server for changes every few seconds | `lib/ui/screens/my_reports_screen.dart`, `lib/state/app_state.dart`, `lib/data/report_gateway.dart` | Try-it step |
| FR-38 | Partial | The repository and the demo server return only the signed-in Resident's own reports | `lib/data/report_repository.dart`, `lib/server/demo_server.dart` | `test/report_repository_test.dart`, `test/demo_server_test.dart` |

**Try it:** Sign in as the Resident → My Reports → open a report: status and timestamped history. In the CRM, change its status; back in the app, refresh: the new status and history entry appear.

**Known gaps and deviations**

- FR-37 and AC-14.5: when the demo server cannot be reached, the app shows one app-wide banner ("Cannot reach the server. Reports are not synced yet; retrying…") and keeps the last data it received on screen; this screen has no connection-error state with Retry and no loading state of its own. The banner appears on the main tab screens, including My Reports, but not on Report Detail, which keeps the last data without a warning.
- FR-38: the demo server believes the account and role that the request names (see C-29), so a request that claims another account can read its reports.
- Addition beyond PRD v1.2: My Reports has All, Active and Resolved filter chips.
- Data is synthetic and held in memory or by the local demo server (no Firebase yet).

## Open questions

- None specific to C-08. The provisional time targets NFR-P1 and NFR-P5 are confirmed by timed
  runs.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| A query returns other residents' reports | Low | High | Ownership enforced where the data is held (FR-60), authorisation tests AC-19.1 (C-29) |
| The Resident sees an outdated status and believes nothing happened | Medium | Medium | Stored status on every opening and refresh (FR-37, NFR-P5); "Updated" markers (C-10) |
| Operator notes reveal more than intended to the Resident | Low | Medium | Notes are written for the Resident and shown as written; guidance for Operators in C-18 |

## Traceability

| Item | Links |
|---|---|
| Goals | G-3 (PRD v1.2 Appendix A) |
| Requirements | FR-34, FR-35, FR-37, FR-38 (owned); FR-22, FR-36, FR-39, FR-40, FR-46 to FR-51, FR-55, FR-58, FR-60, FR-67 (referenced) |
| Stories | US-14 (shared with C-10) |
| Acceptance criteria | AC-14.1, AC-14.2, AC-14.4, AC-14.5, AC-14.6 |
| Screens / wireframes | SCR-05 / WF-02; SCR-11 / WF-05 |
| Decisions | D-137 (criterion ownership), DP-03 (newest first) |
| Open questions | — |

---
*Status: Implemented with stated gaps in the Sprint 01 MVP. The requirements are those of PRD v1.2; gaps are listed under Implementation.*
