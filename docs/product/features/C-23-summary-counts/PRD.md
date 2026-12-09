# C-23 Operator summary counts — Feature PRD

| Item | Value |
|---|---|
| Feature | C-23 — Operator summary counts |
| Priority | Could (PRD v1.2 Section 7.3) |
| Owned requirements | FR-56 |
| Owned acceptance criteria (D-137) | None — PRD v1.2 has no story or acceptance criteria for C-23; they are written when the feature is scheduled (PRD Section 9) |
| Referenced, owned elsewhere | FR-43 Operator Reports (C-15); FR-13 categories (C-03); FR-46 statuses (C-18) |
| Screens and wireframes | SCR-16 Operator Summary *(Could; no wireframe)*, opened from SCR-12 |
| Lead | Not assigned in PRD v1.2 (Could); Operator side is Saeed Khoury (PRD Section 1) |
| Specification | [`specs/C-23-summary-counts/spec.md`](../../../../specs/C-23-summary-counts/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; acceptance criteria pending (team); not scheduled |

## Problem

FR-56 lets an Operator view the number of reports by status and by category. PRD v1.2 gives no
further rationale; this feature is a Could-have.

## Evidence

- Assumption — needs validation if the feature is scheduled. No interviews were held (OQ-20).

## Users

- **Municipal Operator** — opens Operator Summary from Operator Reports.
- **Not for:** Guests and Residents.

## Hypothesis

We believe **counts by status and category** will **give Operators an overview of the workload** for
**Municipal Operators** (*measurable outcome TBD when scheduled*).

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Acceptance criteria for FR-56 passing | All (to be written) | Acceptance tests | PRD Section 9 |
| Counts equal to the reports they describe, once the team defines which reports are counted | 100% | Tests with seeded data | FR-56 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.5. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-56 | An Operator can view the number of reports by status and by category. | Operator |

## User stories and acceptance criteria

**None in PRD v1.2** ("written when a feature is scheduled", PRD Section 9). Not invented here.

**What the criteria must cover**, taken only from FR-56:
1. An Operator views the number of reports by status.
2. An Operator views the number of reports by category.

## Data touched

- **Report (read):** status and category counts. Nothing is written.

## Non-functional requirements that apply

Owned by X-01 (D-139): NFR-C1, NFR-A5, NFR-A7.

Referenced: FR-60 (only Operators may read the counts, C-29); FR-61 (C-28).

## Edge cases

- No reports: *TBD — not specified; the empty-state rule of FR-43 is the nearest*.
- Whether hidden, withdrawn or duplicate reports are counted: *TBD — not specified in PRD v1.2*.

## Scope

**In scope (Could):** counts by status and by category (FR-56). **Out of scope:** charts, trends over
time, export — not in PRD v1.2; a web dashboard — after the first version (PRD Section 7.4).

## Dependencies

- **C-15**. Built only after the MVP works (PRD Section 7.3).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 0 | Acceptance criteria | The team writes and approves the story and criteria for FR-56 | pending | — |
| 1 | Summary counts | Operators see counts by status and by category | pending | — |

## Open questions

- [ ] Story and acceptance criteria for FR-56 (when scheduled).
- [ ] Which reports are counted (hidden, withdrawn, duplicate), whether counts follow the list's
  filters (C-16), and the empty state.
- [ ] Lead.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Counts disagree with the list | Low | Low | Counts tested against seeded data |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-56 (owned); FR-13, FR-43, FR-46 (referenced) |
| Stories / criteria | None yet |
| Screens | SCR-16 / — |
| Decisions | D-137 |
| Open questions | none numbered in PRD v1.2; 3 open team questions without a PRD number (listed under Open questions) |

---
*Status: DRAFT — requirements only; Could; acceptance criteria pending team approval.*
