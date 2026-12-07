# C-20 Category correction — Feature PRD

| Item | Value |
|---|---|
| Feature | C-20 — Operator correction of the category |
| Priority | Should (PRD v1.2 Section 7.3) |
| Owned requirements | FR-53 |
| Owned acceptance criteria (D-137) | AC-22.1, AC-22.3, AC-22.5 (3) |
| Referenced, owned elsewhere | FR-13 the six categories (C-03); FR-32 the recorded submitted category (C-24); FR-58 history (C-29); FR-35 the owner reads the history (C-08); FR-52 filters (C-16), FR-54 priority (C-21) — same story US-22 |
| Screens and wireframes | SCR-13 Operator Report Detail — correct category *(Should)* (WF-07) |
| Lead | Saeed Khoury (Municipal Operator side) — PRD Section 1 |
| Specification | [`specs/C-20-category-correction/spec.md`](../../../../specs/C-20-category-correction/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; technical plan pending |

## Problem

Residents and the AI suggestion sometimes choose the wrong category, for example "Sidewalks" for a
pothole in the road. A wrong category hides the report from the right team and distorts any counts.
C-20 lets an Operator correct the category once review has started, records the change openly in the
history, and keeps the category the Resident submitted, so the AI evaluation and the Resident's
original choice are never overwritten.

## Evidence

- Assumption — needs validation when the feature is scheduled. No interviews were held (OQ-20); the
  need comes from US-22 and Section 11.4 ("An Operator can later correct a category").

## Users

- **Municipal Operator** — corrects the category on SCR-13.
- **Resident** — sees the correction in the history (C-08).
- **Not for:** Guests.

## Hypothesis

We believe **an Operator category correction that is visible and keeps the original** will **put
reports in the right category without hiding what the Resident chose** for **Operators and
Residents**.
We'll know we're right when **all three owned acceptance criteria pass and the submitted category
stays recorded in 100% of corrected reports (FR-53, FR-32)**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 3 of 3 | Acceptance tests | D-137 |
| Corrected reports that lose the submitted category | 0 | Inspection after correction | FR-53, FR-32 |
| Corrections on Submitted or final reports that are saved | 0 | AC-22.3 plus direct requests | FR-53, NFR-S1 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.5. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-53 | An Operator can correct the category of a report that is In Review or In Progress to another of the six values. The history records the previous and the new category; the owner sees the correction in the history; the category the Resident submitted stays recorded. | Operator |

**Referenced, owned elsewhere:** FR-13 (C-03) — the six categories; FR-32 (C-24) — the submitted
category is never changed by a correction; FR-58 (C-29) — the history entry; FR-35 (C-08) — the
owner's view; FR-52 (C-16) and FR-54 (C-21) — the other parts of US-22.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.7.

**US-22 (Should) — Correct, prioritise and filter** · FR-52 to FR-54 · SCR-12, SCR-13
*As a Municipal Operator, I want to correct a category, set a priority and filter the list, so that I
can handle the most important reports first.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-22.1 | H | A report is In Review | The Operator corrects its category | The history records the previous and new category; the owner sees the correction in the history; the category the Resident submitted stays recorded | C-20 |
| AC-22.2 | H | — | — | (see C-21) | C-21 |
| AC-22.3 | X | A report is Submitted | The Operator looks for the correction and priority actions | They are not offered, and a request for them is refused | C-20 |
| AC-22.4 | H | — | — | (see C-16) | C-16 |
| AC-22.5 | E | An Operator corrects the category of a report In Review | They choose the category the report already has | The change is refused with a message; no history entry is added | C-20 |

AC-22.3 covers both the correction and the priority actions; it is owned here (D-137) and also
verifies C-21.

## Screens

| Screen | C-20 content | Wireframe |
|---|---|---|
| SCR-13 Operator Report Detail | Correct category, offered only for In Review and In Progress reports; a choice of the six categories; a message when the chosen category is the current one | WF-07 (Should-have actions dashed) |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report:** category (corrected); the category as submitted stays unchanged.
- **Report History Entry:** previous and new category, the Operator as actor, date and time (FR-58).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Security | NFR-S1 (refused where the data is held unless In Review or In Progress), NFR-S8 (category from the six) |
| Reliability | NFR-R2 applies by analogy: the change and its history entry are saved together (FR-58) |
| Accessibility | NFR-A8, NFR-A10 |

## Edge cases (from the acceptance criteria and the requirements above)

- Submitted report: the action is not offered and a request is refused (AC-22.3).
- The same category as now: refused with a message, no history entry (AC-22.5).
- Final statuses (Resolved, Rejected, Duplicate, Withdrawn): FR-53 allows only In Review or In
  Progress, so no correction.
- The AI evaluation uses the submitted category, which a correction never changes (FR-32).

## Scope

**In scope (Should):** the Operator's category correction with history (FR-53).

**Out of scope**
- The Resident's own category change while Submitted — C-09 (FR-39).
- Filters and priority — C-16, C-21.

## Dependencies

- **C-17** (Operator report detail), **C-29** (history and checks), **C-24** (submitted category
  record). Built only after the MVP works.

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Category correction | An Operator corrects the category of an In Review or In Progress report; the history shows it; the submitted category stays recorded | pending | — |

## Open questions

- None specific to C-20.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Corrections silently change the AI evaluation data | Low | Medium | Submitted category recorded separately (FR-32, FR-53) |

## Traceability

| Item | Links |
|---|---|
| Goals | G-3, G-6 (the submitted category stays available for evaluation) |
| Requirements | FR-53 (owned); FR-13, FR-32, FR-35, FR-52, FR-54, FR-58 (referenced) |
| Stories | US-22 (shared with C-16, C-21) |
| Acceptance criteria | AC-22.1, AC-22.3, AC-22.5 |
| Screens / wireframes | SCR-13 / WF-07 |
| Decisions | D-137 |
| Open questions | — |

---
*Status: DRAFT — requirements only. Technical plan pending (`/speckit-plan` after stage 2).*
