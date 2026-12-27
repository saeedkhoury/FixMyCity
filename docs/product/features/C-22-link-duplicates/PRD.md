# C-22 Link duplicate reports — Feature PRD

| Item | Value |
|---|---|
| Feature | C-22 — Link duplicate reports |
| Priority | Should (PRD v1.2 Section 7.3) — see the open question on the MVP below |
| Owned requirements | FR-55 |
| Owned acceptance criteria (D-137) | AC-30.1, AC-30.2, AC-30.3 (3) |
| Referenced, owned elsewhere | FR-46 transitions, FR-49 Duplicate is final (C-18); FR-58 history (C-29); FR-38 privacy of the other owner (C-08); FR-22 suggestions for Residents (C-12); FR-57 AI duplicate detection (C-26, Could) |
| Screens and wireframes | SCR-13 Operator Report Detail and SCR-14 Update Status — Duplicate; SCR-15 Link Duplicate *(Should; no wireframe in PRD v1.2)* |
| Lead | Saeed Khoury (Municipal Operator side: status updates) — PRD Section 1 |
| Specification | [`specs/C-22-link-duplicates/spec.md`](../../../../specs/C-22-link-duplicates/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; technical plan pending |

## Problem

US-30 asks to link a duplicate report to the original "so that the same issue is not handled twice".
C-22 lets an Operator move a report under review to Duplicate by selecting the original; both reports
keep their content and history, and the owner of the duplicate sees only the original's status and
category (FR-55).

## Evidence

- Assumption — needs validation when the feature is scheduled. No interviews were held (OQ-20); the
  need comes from US-30 ("so that the same issue is not handled twice").

## Users

- **Municipal Operator** — moves an In Review report to Duplicate and selects the original.
- **Resident** (owner of the duplicate) — sees the linked report's status and category.
- **Not for:** Guests.

## Hypothesis

We believe **linking a duplicate to its original** will **stop the same issue being handled twice
while keeping both Residents informed** for **Operators and Residents**.
We'll know we're right when **all three owned acceptance criteria pass and the duplicate's owner sees
nothing about the original's owner**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 3 of 3 | Acceptance tests | D-137 |
| Duplicate owners shown more than the original's status and category | 0 | Inspection of returned data | FR-55, FR-38 |
| Duplicates saved without a selected original | 0 | AC-30.2 plus direct requests | FR-55 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.5. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-55 | An Operator can move a report from In Review to Duplicate by selecting the existing report it duplicates; the change is refused if no report is selected. Both reports keep their owner, content and history. The owner of the duplicate sees the linked report's current status and category, and nothing about its owner. (Which reports may be selected: OQ-17.) | Operator |

**Referenced, owned elsewhere:** FR-46 and FR-49 (C-18) — In Review to Duplicate is the only route,
and Duplicate is final; FR-58 (C-29) — the history entry; FR-38 (C-08) — the limited information
about another resident's report; FR-22 (C-12) — Residents' own duplicate suggestions; FR-57 (C-26,
Could) — AI-proposed duplicates for Operators.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.7.

**US-30 (Should) — Link a duplicate to the original** · FR-55 · SCR-13, SCR-15
*As a Municipal Operator, I want to link a duplicate report to the original, so that the same issue
is not handled twice.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-30.1 | H | A report is In Review | The Operator chooses Duplicate and selects an existing report | The status is Duplicate; both reports keep their content and history; the owner sees the linked report's status and category only | C-22 |
| AC-30.2 | E | The Operator chose Duplicate | No report is selected | The change is refused | C-22 |
| AC-30.3 | X | A report is In Progress | The Operator opens Update Status | Duplicate is not offered, because it is reachable only from In Review (FR-55) | C-22 |

**Criteria owned elsewhere that also verify C-22:** AC-19.1 (a Resident gets another resident's
report only through the limited fields of FR-55, C-29).

## Screens

| Screen | C-22 content | Wireframe |
|---|---|---|
| SCR-13 Operator Report Detail | Update status, from which the Operator chooses Duplicate | WF-07 |
| SCR-14 Update Status | Duplicate offered only for In Review reports | WF-08 |
| SCR-15 Link Duplicate | Select the existing report, confirm, cancel; refused when no report is selected | — (none in PRD v1.2) |
| SCR-11 Report Detail (owner of the duplicate) | The linked report's current status and category only | WF-05 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report:** status Duplicate and the duplicate link (*Should*); both reports keep owner, content
  and history.
- **Report History Entry:** the link change (FR-58).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Privacy | NFR-V3; FR-38 |
| Security | NFR-S1 |
| Reliability | NFR-R2 (status change and history saved together) |
| Accessibility | NFR-A10, NFR-A11 (selecting a report needs no dragging) |

## Edge cases (from the acceptance criteria and the requirements above)

- No report selected: refused (AC-30.2).
- In Progress report: Duplicate not offered (AC-30.3).
- Duplicate is final (FR-49).
- Which reports may be selected, and whether chains are allowed: open (OQ-17).

## Scope

**In scope (Should):** the Duplicate status with a link to the original (FR-55).

**Out of scope**
- Merging reports or moving their content — FR-55 keeps both as they are.
- Residents linking their own reports — not in PRD v1.2 (see the open question below).

## Dependencies

- **C-17**, **C-18** (Update Status), **C-29** (history and checks), **C-08** (owner's view). Built
  only after the MVP works.

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Link duplicate | An Operator moves an In Review report to Duplicate with a selected original; the duplicate's owner sees the original's status and category | pending | — |

## Open questions

- [ ] OQ-17 — Which reports may be selected, and whether chains are allowed.
- [ ] **The MVP demonstration differs — team decision needed.** In the MVP (merged with pull
  request #38), duplicates were moved into the MVP: a Resident can join an existing report while
  creating one (the joined report points to the original, chains collapse to the root), Operators
  link and unlink reports in the CRM, and an Operator can also reject a report as "Duplicate of …".
  PRD v1.2 makes linking an Operator action from In Review to the Duplicate status (FR-55). This is
  open item 0 in `HANDOFF.md`; until it is decided, this PRD and the spec follow
  FR-55.

- Fixed on 2026-12-27: withdrawing an original, joining a finished problem and matching street names
  (D-162 to D-166). The question above stays open.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| The duplicate's owner learns about the original's owner | Low | Medium | Only status and category shown (FR-55); AC-19.1 |
| A wrong link hides a separate issue | Low | Medium | Only from In Review, with a selected original; history records it |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-55 (owned); FR-22, FR-38, FR-46, FR-49, FR-57, FR-58 (referenced) |
| Stories | US-30 |
| Acceptance criteria | AC-30.1, AC-30.2, AC-30.3 |
| Screens / wireframes | SCR-14 / WF-08; SCR-15 / —; SCR-11 / WF-05 |
| Decisions | D-137; MVP deviation pending |
| Open questions | OQ-17; 1 open team question without a PRD number (listed under Open questions) |

---
*Status: DRAFT — requirements only. Technical plan pending (`/speckit-plan` after stage 2).*
