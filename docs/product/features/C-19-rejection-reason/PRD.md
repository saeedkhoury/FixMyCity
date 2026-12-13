# C-19 Rejection with a reason — Feature PRD

| Item | Value |
|---|---|
| Feature | C-19 — Rejection with a mandatory reason |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-48 |
| Owned acceptance criteria (D-137) | AC-17.1, AC-17.2 (2) |
| Referenced, owned elsewhere | FR-46 transitions to Rejected, FR-49 final status (C-18); FR-58 history entry (C-29); FR-35 the owner reads the reason (C-08); FR-67 reasons never public (C-13); FR-55 Duplicate instead of Rejected for duplicates (C-22, Should) |
| Screens and wireframes | SCR-14 Update Status (WF-08) |
| Responsible student | **Saeed Khoury** — specification and development (Sprint 01, 2026-12-13). |
| Specification | [`specs/C-19-rejection-reason/spec.md`](../../../../specs/C-19-rejection-reason/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | Implemented in the Sprint 01 MVP — see [Implementation](#implementation-sprint-01) |

## Problem

US-17 asks the Operator to give a reason when rejecting "so that the Resident understands the
decision". Rejected is a final status (FR-49). C-19 requires a reason of 1 to 500 characters and
shows it to the report's owner in the history (FR-48).

## Evidence

- Assumption — needs validation via the end-to-end scenario at stage I-10. No interviews were held
  (OQ-20); the need comes from US-17 ("so that the Resident understands the decision").

## Users

- **Municipal Operator** — enters the reason when choosing Rejected on Update Status.
- **Resident** — reads the reason in the report's history (C-08).
- **Not for:** Guests and other Residents — reasons are never shown in City Reports (FR-67).

## Hypothesis

We believe **a mandatory, visible rejection reason** will **help Residents understand final
decisions without calling** for **Residents whose reports are rejected**.
We'll know we're right when **both owned acceptance criteria pass and 100% of rejected reports
carry a reason the owner can read**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 2 of 2 | Acceptance tests | D-137 |
| Rejected reports with a reason visible to the owner | 100% | Inspection of rejected reports in tests | FR-48 |
| Rejections without a reason that are saved, including direct requests | 0 | AC-17.2 plus direct requests | FR-48, NFR-S8 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.5. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-48 | Changing a status to Rejected requires a reason of 1 to 500 characters that does not consist only of spaces. The report's owner sees the reason in the history. | Operator |

**Referenced, owned elsewhere:** FR-46 and FR-49 (C-18) — when Rejected may be chosen and that it is
final; FR-58 (C-29) — the history entry that holds the reason; FR-35 (C-08) — the owner's view of
the history; FR-67 (C-13) — rejection reasons are never shown in City Reports; FR-55 (C-22, Should)
— the Duplicate status for duplicates.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.6.

**US-17 — Reject a report with a reason** · FR-48, FR-49 · SCR-14
*As a Municipal Operator, I want to give a reason when I reject a report, so that the Resident
understands the decision.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-17.1 | H | A report is In Review | The Operator chooses Rejected, enters a reason and saves | The status is Rejected; the owner sees the reason in the history | C-19 |
| AC-17.2 | E | The Operator chose Rejected | The reason is empty or contains only spaces | The change is refused with a message next to the reason field | C-19 |
| AC-17.3 | — | No change after Rejected | — | (see C-18) | C-18 |

**Criteria owned elsewhere that also verify C-19:** AC-14.6 (the owner sees Rejected and the reason,
C-08); AC-17.3 (no further change after Rejected, C-18); AC-19.6 and AC-19.8 (reasons are not
returned without an account or in City Reports, C-29).

## Screens

| Screen | C-19 content | Wireframe |
|---|---|---|
| SCR-14 Update Status | When Rejected is chosen, a required reason field (1 to 500 characters, with the count) and a message next to the field when it is empty or only spaces; Save refused until a valid reason is given | WF-08 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report History Entry:** the reason, with the Operator as actor, Rejected as new status, date and
  time (FR-58).
- **Report:** status Rejected.

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Security | NFR-S8 (the reason is checked where the data is held, not only in the application) |
| Privacy | NFR-V8 (reasons never in City Reports data) |
| Accessibility | NFR-A5 (labelled field), NFR-A8 (the message says how to correct) |
| Languages | FR-61 to FR-64 (C-28): the reason shown as written (FR-63) |

## Edge cases (from the acceptance criteria and the requirements above)

- Empty or only spaces: refused with a message next to the reason field (AC-17.2).
- More than 500 characters: outside FR-48 and refused (NFR-S8).
- Rejected is final: no further status change is offered (AC-17.3, C-18).
- A report that duplicates another: with C-22 (Should) the Operator can use Duplicate instead of
  Rejected (FR-55).

## Scope

**In scope (Must):** the mandatory reason for Rejected and its visibility to the owner (FR-48).

**Out of scope**
- The transitions and final statuses — C-18; the history storage — C-29.
- Predefined reason lists or templates — not in PRD v1.2.
- Appeals or reopening a rejected report — not in PRD v1.2 (FR-49).

## Dependencies

- **C-18** (Update Status and transitions); **C-29** (history entry); **C-08** (owner's view);
  **C-28** (three languages and right-to-left).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Reason required | Rejected cannot be saved without a valid reason, and the owner reads it in the history | complete (Sprint 01) | [Implementation](#implementation-sprint-01) |

## Implementation (Sprint 01)

Built in the FixMyCity Flutter app (`lib/`, pull request #38). The MVP uses synthetic data, a simulated sign-in, a simulated device position and a simulated AI; the resident app and the municipal CRM share data through a local demo server (`tool/demo.sh`), which accepts the account and role that the app sends without checking them (see C-29). **Done** = the requirement as written in PRD v1.2 is met, shown by the tests listed or by the Try-it step; **Partial** = works with the gap stated below. Demo accounts: Resident `dana@example.com` / `resident123`, Operator `operator@example.com` / `operator123`.

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-48 | Done | Rejected requires a reason of 1 to 500 characters that is not only spaces; it is stored in the history and shown to the owner | `lib/data/report_repository.dart`, `lib/crm/crm_actions.dart`, `lib/ui/screens/operator_screens.dart` | `test/report_repository_test.dart` (blank reason refused); the accepted reason and the 500 limit are Try-it steps |

**Try it:** In the CRM, as the Operator, open the Resident's report that is In Progress → Update status → Rejected without a reason (refused) → add a reason → save; in the app, as the Resident (`dana@example.com`), open that report: the reason appears in its history.

**Known gaps and deviations**

- None beyond those shared by every status change (C-18, C-29).

## Open questions

- None specific to C-19.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Reasons are too short to help the Resident | Medium | Low | The field allows up to 500 characters (FR-48); PRD v1.2 sets no minimum quality, so the remaining risk is accepted |

## Traceability

| Item | Links |
|---|---|
| Goals | G-3 (PRD v1.2 Appendix A) |
| Requirements | FR-48 (owned); FR-35, FR-46, FR-49, FR-55, FR-58, FR-67 (referenced) |
| Stories | US-17 (shared with C-18) |
| Acceptance criteria | AC-17.1, AC-17.2 |
| Screens / wireframes | SCR-14 / WF-08 |
| Decisions | D-137 (criterion ownership) |
| Open questions | — |

---
*Status: Implemented in the Sprint 01 MVP. The requirements are those of PRD v1.2; gaps are listed under Implementation.*
