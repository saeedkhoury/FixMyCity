# C-15 Operator report list — Feature PRD

| Item | Value |
|---|---|
| Feature | C-15 — Operator report list |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-43 |
| Owned acceptance criteria (D-137) | AC-15.1, AC-15.5, AC-15.6 (3) |
| Referenced, owned elsewhere | FR-44, FR-45 Operator report detail (C-17); FR-02 Operator sign-in lands on Operator Reports (C-01); FR-60 server-side role checks (C-29); FR-52 filters (C-16, Should); FR-54 priority (C-21, Should); FR-56 summary counts (C-23, Could) |
| Screens and wireframes | SCR-12 Operator Reports (WF-06) |
| Responsible student | **Saeed Khoury** — specification and development (Sprint 01, 2026-12-13). |
| Specification | [`specs/C-15-operator-list/spec.md`](../../../../specs/C-15-operator-list/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | Implemented with stated gaps in the Sprint 01 MVP — see [Implementation](#implementation-sprint-01) |

## Problem

PRD Section 3.1 says call-centre staff "receive reports whose location or nature is unclear, and must
record them, route them and follow them up". US-15 asks to see all reports "so that I can decide what
to handle". C-15 gives the (simulated) municipal Operator one list with the reports of all residents,
newest first, each with category, status, submission date and location (FR-43).

## Evidence

- Assumption — needs validation via the end-to-end scenario and the usability session at stage
  I-10. No interviews were held (OQ-20); the need comes from PRD Section 3 and US-15. The municipal
  side is simulated by team members (FR-71).

## Users

- **Municipal Operator** — opens Operator Reports (SCR-12) after sign-in and opens reports from it.
- **Not for:** Guests and Residents — Operator Reports is not offered to them, and a request for it
  is refused where the data is held (FR-60, C-29).

## Hypothesis

We believe **one list of all residents' reports, newest first** will **let an Operator see what is
waiting and choose what to handle** for **Municipal Operators**.
We'll know we're right when **all three owned acceptance criteria pass and the list shows its first
20 of 500 reports within 3 seconds (NFR-P8)**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 3 of 3 | Acceptance tests | D-137 |
| First page of the list | First 20 reports within 3 seconds, next 20 at the end of the list, for 500 reports | Timed runs with seeded data | NFR-P8 |
| List requests by non-Operators that succeed | 0 | Authorisation tests (C-29) | FR-60; NFR-S1 through AC-19.1 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.5. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-43 | Operator Reports lists the reports of all residents in one list, each with its category, current status, submission date and location, most recently submitted first (DP-03). When there are no reports, the screen says so. | Operator |

**Referenced, owned elsewhere:** FR-44 and FR-45 (C-17) — what an Operator sees on opening a report
and that opening changes nothing; FR-02 (C-01) — an Operator's sign-in opens Operator Reports;
FR-60 (C-29) — only Operator accounts may read the list; FR-52 (C-16, Should) — filtering;
FR-54 (C-21, Should) — priority; FR-56 (C-23, Could) — summary counts reached from this screen.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.6.

**US-15 — See every submitted report** · FR-43 to FR-45 · SCR-12, SCR-13
*As a Municipal Operator, I want to see all reports and their details, so that I can decide what to
handle.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-15.1 | H | Reports from several Residents exist | An Operator opens Operator Reports | All of them are listed with category, status, submission date and location | C-15 |
| AC-15.2 to AC-15.4 | — | Operator report detail | — | (see C-17) | C-17 |
| AC-15.5 | X | No reports exist | The Operator opens Operator Reports | The screen says there are no reports | C-15 |
| AC-15.6 | E | The device has no connection | The Operator opens or refreshes the list | A connection-error state with Retry is shown | C-15 |

**Criteria owned elsewhere that also verify C-15:** AC-02.2 (an Operator's sign-in opens Operator
Reports and does not offer New Report or My Reports, C-01); AC-25.4 (the same from a Guest's New
Report, C-13); AC-19.1 to AC-19.7 (forbidden requests refused where the data is held, C-29).

## Screens

| Screen | C-15 content | Wireframe |
|---|---|---|
| SCR-12 Operator Reports | One list with the reports of all residents, newest first, each with category, status (icon and label), submission date and location; Refresh; opening a report goes to SCR-13; loading, empty and connection-error states; the next 20 reports load at the end of the list (NFR-P8). Navigation: Operator Reports, City Reports, Settings. Filters (C-16, Should) and Summary (C-23, Could) appear only when built | WF-06 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report (read):** category, status, submission date, location (text, or the street or area and
  coordinates when available) of every report, including reports hidden from City Reports.
- Nothing is written by this feature.

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | NFR-P4, NFR-P8 (first 20 within 3 seconds, paging for 500 reports) |
| Reliability and connection | NFR-R4, NFR-C1 (connection-error state with Retry, never stale data as current) |
| Security | NFR-S1, NFR-S2 (only team-provided Operator accounts) |
| Privacy | NFR-V3 (no Resident account details beyond the display name; the list shows none) |
| Accessibility | NFR-A1 to NFR-A13, in particular status by icon and label (NFR-A7) |
| Languages | FR-61 to FR-64 (C-28) |

## Edge cases (from the acceptance criteria and the requirements above)

- No reports: the screen says so (AC-15.5).
- No connection: error with Retry (AC-15.6).
- 500 reports: paging of 20 at a time (NFR-P8).
- Reports hidden from City Reports are still listed for Operators (FR-43 lists all reports; hiding
  changes nothing else, FR-70).
- A Resident or Guest requests the list by any means: refused where the data is held (FR-60, C-29).

## Scope

**In scope (Must):** one list of all residents' reports, newest first, with category, status,
submission date and location, and its empty and error states (FR-43).

**Out of scope**
- Report detail — C-17; status updates — C-18.
- Filtering by status and category — C-16 (Should); priority — C-21 (Should); summary counts — C-23
  (Could).
- Assigning reports to Operators or areas — not in PRD v1.2 (routing is after the first version,
  PRD Section 7.4).
- A web dashboard — Won't in this version (PRD Section 7.5).

## Dependencies

- **C-01** (Operator sign-in); **C-03** (reports exist); **C-17** (opening a report); **C-29**
  (role checks where the data is held); **C-28** (three languages and right-to-left).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Operator list | An Operator sees all reports, newest first, with empty, error and paging behaviour | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |

## Implementation (Sprint 01)

Built in the FixMyCity Flutter app (`lib/`, pull request #38). The MVP uses synthetic data, a simulated sign-in, a simulated device position and a simulated AI; the resident app and the municipal CRM share data through a local demo server (`tool/demo.sh`), which accepts the account and role that the app sends without checking them (see C-29). **Done** = the requirement as written in PRD v1.2 is met, shown by the tests listed or by the Try-it step; **Partial** = works with the gap stated below. Demo accounts: Resident `dana@example.com` / `resident123`, Operator `operator@example.com` / `operator123`.

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-43 | Partial | CRM Reports Queue: every report with category, status, date and location, sortable "Newest first"; app Operator Reports: one row per problem, the most-reported first; both have an empty state | `lib/crm/crm_queue.dart`, `lib/ui/screens/operator_screens.dart`, `lib/data/report_repository.dart` | `test/report_repository_test.dart`, `test/crm_test.dart` |

**Try it:** Open the CRM (`http://localhost:8091/crm/` with `tool/demo.sh`) and sign in as the Operator → Reports Queue → sort "Newest first": every report in one list. In the app, sign in as the Operator: Operator Reports shows one row per problem.

**Known gaps and deviations**

- Deviation from FR-43: by default both lists put the most-reported problem first (MVP duplicate flow), and the app folds duplicate reports under their original; the FR-43 order is the CRM's "Newest first" sort. Team decision pending (C-12, C-21, C-22).
- AC-15.6: When the demo server cannot be reached, the app shows one app-wide banner ("Cannot reach the server. Reports are not synced yet; retrying…") and keeps the last data it received on screen; this screen has no connection-error state with Retry and no loading state of its own.
- NFR-P8: the list is not shown 20 reports at a time.

## Open questions

- None specific to C-15. NFR-P8 is provisional and confirmed by timed runs.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| The list is slow with many reports | Medium | Medium | Paging of 20 (NFR-P8); timed runs with 500 seeded reports |
| A non-Operator reads the list | Low | High | Role enforced where the data is held (FR-60), authorisation tests (C-29) |

## Traceability

| Item | Links |
|---|---|
| Goals | G-3 (PRD v1.2 Appendix A) |
| Requirements | FR-43 (owned); FR-02, FR-44, FR-45, FR-52, FR-54, FR-56, FR-60 (referenced) |
| Stories | US-15 (shared with C-17) |
| Acceptance criteria | AC-15.1, AC-15.5, AC-15.6 |
| Screens / wireframes | SCR-12 / WF-06 |
| Decisions | D-137 (criterion ownership), DP-03 (newest first), DP-05 (empty state) |
| Open questions | — |

---
*Status: Implemented with stated gaps in the Sprint 01 MVP. The requirements are those of PRD v1.2; gaps are listed under Implementation.*
