# C-16 Operator filtering — Feature PRD

| Item | Value |
|---|---|
| Feature | C-16 — Operator filtering by status and category |
| Priority | Should (PRD v1.2 Section 7.3) |
| Owned requirements | FR-52 |
| Owned acceptance criteria (D-137) | AC-22.4 (1) |
| Referenced, owned elsewhere | FR-43 Operator Reports list (C-15); FR-13 the six categories (C-03); FR-46 statuses (C-18); FR-53 category correction (C-20), FR-54 priority (C-21) — same story US-22; FR-61 status and category names in three languages (C-28) |
| Screens and wireframes | SCR-12 Operator Reports — filter *(Should)* (WF-06, filters dashed) |
| Lead | Saeed Khoury (Municipal Operator side: the report queue) — PRD Section 1 |
| Specification | [`specs/C-16-operator-filter/spec.md`](../../../../specs/C-16-operator-filter/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; technical plan pending |

## Problem

US-22 asks for filters "so that I can handle the most important reports first". C-16 lets an Operator
filter the Operator list (C-15) by status and by category (FR-52).

## Evidence

- Assumption — needs validation when the feature is scheduled. No interviews were held (OQ-20); the
  need comes from US-22 ("so that I can handle the most important reports first").

## Users

- **Municipal Operator** — filters Operator Reports (SCR-12).
- **Not for:** Guests and Residents.

## Hypothesis

We believe **filters by status and category** will **let Operators find the reports they need
faster** for **Municipal Operators**.
We'll know we're right when **AC-22.4 passes** (*a time-saving target is TBD*).

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 1 of 1 | Acceptance test | D-137 |
| Filtered lists containing reports outside the filter | 0 | Tests with seeded reports | FR-52 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.5. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-52 | An Operator can filter the list by status and by category. | Operator |

**Referenced, owned elsewhere:** FR-43 (C-15) — the list being filtered; FR-13 (C-03) and FR-46 (C-18)
— the category and status values; FR-53 (C-20) and FR-54 (C-21) — the other parts of US-22.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.7.

**US-22 (Should) — Correct, prioritise and filter** · FR-52 to FR-54 · SCR-12, SCR-13
*As a Municipal Operator, I want to correct a category, set a priority and filter the list, so that I
can handle the most important reports first.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-22.1 | H | — | — | (see C-20) | C-20 |
| AC-22.2 | H | — | — | (see C-21) | C-21 |
| AC-22.3 | X | — | — | (see C-20) | C-20 |
| AC-22.4 | H | Reports exist in several statuses | The Operator filters by In Review | Only In Review reports are listed | C-16 |
| AC-22.5 | E | — | — | (see C-20) | C-20 |

## Screens

| Screen | C-16 content | Wireframe |
|---|---|---|
| SCR-12 Operator Reports | Filter by status and by category; the filtered list keeps the order of FR-43 (newest first) | WF-06 (filters dashed: Should-have) |

## Data touched

- **Report (read):** status and category. Nothing is written.

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | NFR-P8 (list paging) |
| Accessibility | NFR-A3, NFR-A5, NFR-A7 |
| Languages | FR-61 (status and category names in three languages, C-28) |

## Edge cases (from the acceptance criteria and the requirements above)

- Filter by In Review: only In Review reports (AC-22.4).
- A filter that matches no report: *TBD — not specified in PRD v1.2*; the empty state of FR-43 is the
  nearest existing behaviour.
- Combining a status filter with a category filter: FR-52 allows filtering "by status and by
  category"; whether both apply together is *TBD with the team*.

## Scope

**In scope (Should):** filtering the Operator list by status and by category (FR-52).

**Out of scope**
- Search by text, filters by date or area — not in PRD v1.2.
- Sorting other than newest first — not in PRD v1.2 (DP-03).

## Dependencies

- **C-15** (Operator Reports). Built only after the MVP works.

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Filters | An Operator filters the list by status and by category | pending | — |

## Open questions

- [ ] Do status and category filters combine, and what does an empty filtered list show? (Not
  specified in PRD v1.2.)

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| An active filter hides new reports from the Operator | Medium | Low | The active filter is visible on the list (design detail at planning) |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-52 (owned); FR-13, FR-43, FR-46, FR-53, FR-54, FR-61 (referenced) |
| Stories | US-22 (shared with C-20, C-21) |
| Acceptance criteria | AC-22.4 |
| Screens / wireframes | SCR-12 / WF-06 |
| Decisions | D-137 (AC-22.4 assigned to C-16) |
| Open questions | none numbered in PRD v1.2; 1 open team question without a PRD number (listed under Open questions) |

---
*Status: DRAFT — requirements only. Technical plan pending (`/speckit-plan` after stage 2).*
