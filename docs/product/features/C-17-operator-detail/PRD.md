# C-17 Operator report detail — Feature PRD

| Item | Value |
|---|---|
| Feature | C-17 — Operator report detail |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-44, FR-45 |
| Owned acceptance criteria (D-137) | AC-15.2, AC-15.3, AC-15.4 (3) |
| Referenced, owned elsewhere | FR-43 Operator Reports (C-15); FR-46, FR-47, FR-49 to FR-51 Update status (C-18), FR-48 rejection reason (C-19); FR-70 Hide from City Reports (C-13); FR-26, FR-32 AI suggestion and its record (C-24); FR-58 history (C-29); FR-53 category correction (C-20, Should); FR-54 priority (C-21, Should); FR-55 link duplicate (C-22, Should); FR-73 AI-suggested priority (C-27, Should) |
| Screens and wireframes | SCR-13 Operator Report Detail (WF-07) |
| Responsible student | **Saeed Khoury** — specification and development (Sprint 01, 2026-12-13). |
| Specification | [`specs/C-17-operator-detail/spec.md`](../../../../specs/C-17-operator-detail/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | Implemented with stated gaps in the Sprint 01 MVP — see [Implementation](#implementation-sprint-01) |

## Problem

US-15 asks to see each report's details "so that I can decide what to handle". C-17 shows one report
with its photos, category (and whether it came from an accepted AI suggestion), location,
description and history, with the reporter's display name as the only account detail (FR-44,
NFR-V3), and guarantees that opening it changes nothing (FR-45).

## Evidence

- Assumption — needs validation via the end-to-end scenario at stage I-10. No interviews were held
  (OQ-20); the need comes from US-15, the permission matrix of PRD Section 4 and NFR-V3.

## Users

- **Municipal Operator** — opens a report from Operator Reports (SCR-12) and reads it on SCR-13.
- **Not for:** Guests and Residents (a Resident's own view is Report Detail, C-08; another
  resident's report is refused, FR-38).

## Hypothesis

We believe **a complete report view that shows only the reporter's display name and never changes
the report** will **let Operators judge a report fairly without collecting personal data** for
**Municipal Operators**.
We'll know we're right when **all three owned acceptance criteria pass and no screen or data
returned to an Operator contains a Resident's email address (NFR-V3)**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 3 of 3 | Acceptance tests | D-137 |
| Operator data containing Resident account details beyond the display name | 0% | Inspection of screens and returned data | NFR-V3 |
| Status or history changes caused by opening a report | 0 | AC-15.3 | FR-45 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.5. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-44 | An Operator can open any report and see its photos, category, whether the category came from an accepted AI suggestion ("AI Suggested") and what the AI suggested, its location (the text, and coordinates when available), description, the reporter's display name, current status and complete history. The Resident's email address and other account details are never shown; the description and photos are shown as the Resident provided them (FR-69). | Operator |
| FR-45 | Opening or viewing a report changes neither its status nor what its owner may do with it. | Operator |

**Referenced, owned elsewhere:** FR-43 (C-15) — the list that opens SCR-13; FR-46, FR-47, FR-49 to FR-51 (C-18) and FR-48 (C-19) — Update status, reached from SCR-13; FR-70 (C-13) — Hide from or Show in City
Reports on the same screen; FR-26 and FR-32 (C-24) — the AI suggestion and its recorded outcome that
FR-44 displays; FR-58 (C-29) — the history entries shown; FR-53, FR-54, FR-55 and FR-73 (C-20, C-21,
C-22, C-27, Should) — further actions on SCR-13.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.6.

**US-15 — See every submitted report** · FR-43 to FR-45 · SCR-12, SCR-13
*As a Municipal Operator, I want to see all reports and their details, so that I can decide what to
handle.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-15.1 | — | Operator Reports list | — | (see C-15) | C-15 |
| AC-15.2 | H | A report exists | The Operator opens it | Photos, category, location, description, the reporter's display name, status and history are shown; the reporter's email address and other account details are not shown, and the description appears as the Resident wrote it (FR-44) | C-17 |
| AC-15.3 | X | A report has the status Submitted | The Operator opens it and goes back without acting | The status is still Submitted and the history has no new entry | C-17 |
| AC-15.4 | H | A report's category came from an accepted AI suggestion | The Operator opens it | "AI Suggested" and the suggested category are shown | C-17 |
| AC-15.5, AC-15.6 | — | Empty list, no connection | — | (see C-15) | C-15 |

**Criteria owned elsewhere that also verify C-17:** AC-01.5 (Operators see a changed display name,
C-02); AC-07.4 (typed location shown without coordinates, C-06); AC-27.1 and AC-27.5 (hide and show
actions on this screen, C-13); AC-16.1 to AC-16.4 (Update status from this screen, C-18); AC-19.5
(photos served only to the owner and Operators, C-29); AC-28.1 (AI-suggested priority shown
separately, C-27, Should).

## Screens

| Screen | C-17 content | Wireframe |
|---|---|---|
| SCR-13 Operator Report Detail | Photos, category with the "AI Suggested" mark and the suggested category when the category came from an accepted suggestion, location (text, and coordinates when available), description as written, the reporter's display name only, current status, whether the report is public, and the complete history; back to SCR-12. Actions on the same screen, owned elsewhere: Update status (C-18), Hide from or Show in City Reports (C-13); Should-have: correct category (C-20), set priority (C-21), AI-suggested priority (C-27), link duplicate (C-22) | WF-07 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report (read):** category, the category as submitted, AI-suggested category with its time and
  outcome, location text and coordinates, description, status, whether hidden, dates and times.
- **Report Photo (read):** one to three photos, served only to the owner and Operators (NFR-S5).
- **User Profile (read):** the reporter's display name only (NFR-V3).
- **Report History Entry (read):** all entries.
- Nothing is written by opening or viewing (FR-45).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | NFR-P4 |
| Reliability and connection | NFR-R4, NFR-C1 (connection-error state with Retry) |
| Security | NFR-S1, NFR-S5 (photos have no public address) |
| Privacy | NFR-V3 (no account detail except the display name; text and photos shown as provided) |
| Accessibility | NFR-A5 (photo descriptions and the "AI Suggested" mark announced as such), NFR-A7, NFR-A9 |
| Languages | FR-61 to FR-64 (C-28): user text shown as written (FR-63) |

## Edge cases (from the acceptance criteria and the requirements above)

- Opening a Submitted report and going back: no status change and no history entry (AC-15.3).
- A typed-only location: text shown, no coordinates (AC-07.4, C-06).
- A category the Resident chose manually: no "AI Suggested" mark (FR-44, AC-15.4).
- An AI suggestion that was shown but not accepted: what the AI suggested is still visible (FR-44,
  FR-32).
- A report whose owner deleted their account: shown as "Deleted account" (DP-14, C-01).
- A description with offensive text or personal data: shown as written; the Operator can hide it
  from City Reports (C-13).

## Scope

**In scope (Must):** the Operator's full view of one report with only the reporter's display name
(FR-44), and the guarantee that viewing changes nothing (FR-45).

**Out of scope**
- The list — C-15; changing status — C-18, C-19; hiding — C-13.
- Category correction, priority, AI-suggested priority and linking duplicates — C-20, C-21, C-27,
  C-22 (Should).
- Contacting the Resident — Won't (no chat, PRD Section 7.5).

## Dependencies

- **C-15** (opens the detail); **C-24** (AI suggestion record); **C-29** (history and role checks);
  **C-18**, **C-13** (actions on the same screen); **C-28** (three languages and right-to-left).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Operator report view | An Operator opens a report and sees all its details with the display name only and the AI-suggestion mark | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 2 | Read-only viewing | Opening and leaving a report changes neither status nor history | complete (Sprint 01) | [Implementation](#implementation-sprint-01) |

## Implementation (Sprint 01)

Built in the FixMyCity Flutter app (`lib/`, pull request #38). The MVP uses synthetic data, a simulated sign-in, a simulated device position and a simulated AI; the resident app and the municipal CRM share data through a local demo server (`tool/demo.sh`), which accepts the account and role that the app sends without checking them (see C-29). **Done** = the requirement as written in PRD v1.2 is met, shown by the tests listed or by the Try-it step; **Partial** = works with the gap stated below. Demo accounts: Resident `dana@example.com` / `resident123`, Operator `operator@example.com` / `operator123`.

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-44 | Partial | Photos, category, location, description and history, with the display name as the only account detail. The app shows "AI Suggested"; the CRM shows the AI suggestion with a tick when it was accepted | `lib/ui/screens/operator_screens.dart`, `lib/ui/screens/report_detail_screen.dart`, `lib/crm/crm_report_page.dart` | Try-it step |
| FR-45 | Done | Opening and leaving a report changes neither its status nor its history | `lib/ui/screens/operator_screens.dart`, `lib/crm/crm_report_page.dart` | Try-it step |

**Try it:** Sign in as the Operator → open a report that used the AI suggestion: "AI Suggested", the photos and details, and the Resident's display name only → go back: the status and history are unchanged.

**Known gaps and deviations**

- FR-44 and AC-15.4: the CRM labels the field "AI suggestion" and marks an accepted suggestion with a tick, without the words "AI Suggested".
- No automated test covers AC-15.2 (display name only) or AC-15.3 (opening changes nothing); both are checked with the Try-it step.
- The app and CRM detail also show MVP-only items (linked duplicates and their count, priority) that belong to C-21 and C-22, pending the team decision.

## Open questions

- None specific to C-17.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Account details reach the Operator through returned data even if not displayed | Low | High | Operators receive only the display name (NFR-V3), checked by inspection of returned data |
| Opening a report records a read event as a status change | Low | Medium | FR-45; AC-15.3 checked with the Try-it step (no automated test yet) |

## Traceability

| Item | Links |
|---|---|
| Goals | G-3 (PRD v1.2 Appendix A) |
| Requirements | FR-44, FR-45 (owned); FR-26, FR-32, FR-43, FR-46 to FR-51, FR-53 to FR-55, FR-58, FR-70, FR-73 (referenced) |
| Stories | US-15 (shared with C-15) |
| Acceptance criteria | AC-15.2, AC-15.3, AC-15.4 |
| Screens / wireframes | SCR-13 / WF-07 |
| Decisions | D-137 (criterion ownership), DP-14 ("Deleted account") |
| Open questions | — |

---
*Status: Implemented with stated gaps in the Sprint 01 MVP. The requirements are those of PRD v1.2; gaps are listed under Implementation.*
