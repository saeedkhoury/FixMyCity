# C-21 Operator priority — Feature PRD

| Item | Value |
|---|---|
| Feature | C-21 — Operator priority |
| Priority | Should (PRD v1.2 Section 7.3) |
| Owned requirements | FR-54 |
| Owned acceptance criteria (D-137) | AC-22.2 (1) |
| Referenced, owned elsewhere | FR-73 AI-suggested priority, which the Operator may follow or not (C-27); FR-52 filters (C-16), FR-53 category correction (C-20) — same story US-22; FR-58 history (C-29); FR-67 priority never public (C-13) |
| Screens and wireframes | SCR-13 Operator Report Detail — set priority *(Should)* (WF-07) |
| Lead | Saeed Khoury (Municipal Operator side) — PRD Section 1 |
| Specification | [`specs/C-21-operator-priority/spec.md`](../../../../specs/C-21-operator-priority/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; technical plan pending |

## Problem

US-22 asks to set a priority "so that I can handle the most important reports first". C-21 lets an
Operator set Low, Medium or High on a report that is In Review or In Progress; it is unset by default
and never shown to Residents (FR-54).

## Evidence

- Assumption — needs validation when the feature is scheduled. No interviews were held (OQ-20); the
  need comes from US-22 ("so that I can handle the most important reports first").

## Users

- **Municipal Operator** — sets the priority on SCR-13.
- **Not for:** Residents and Guests (never shown).

## Hypothesis

We believe **an internal Low, Medium or High priority set by Operators** will **help them handle the
most important reports first** for **Municipal Operators**.
We'll know we're right when **AC-22.2 passes and 0 Resident or Guest views or data contain the
priority** (*a handling-time target is TBD*).

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 1 of 1 | Acceptance test | D-137 |
| Resident or Guest data containing the priority | 0% | Inspection of returned data | FR-54, FR-67 |
| Priorities set on Submitted or final reports | 0 | AC-22.3 (C-20) plus direct requests | FR-54 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.5. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-54 | An Operator can set a priority of Low, Medium or High on a report that is In Review or In Progress. The priority is unset by default and is never shown to Residents. | Operator |

**Referenced, owned elsewhere:** FR-73 (C-27) — the AI-suggested priority is shown separately and the
Operator decides; FR-52 (C-16) and FR-53 (C-20) — the other parts of US-22; FR-58 (C-29); FR-67
(C-13) — priority is never in City Reports.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.7.

**US-22 (Should) — Correct, prioritise and filter** · FR-52 to FR-54 · SCR-12, SCR-13
*As a Municipal Operator, I want to correct a category, set a priority and filter the list, so that I
can handle the most important reports first.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-22.1 | H | — | — | (see C-20) | C-20 |
| AC-22.2 | H | A report is In Progress | The Operator sets the priority to High | Operators see High; the owner sees no priority | C-21 |
| AC-22.3 | X | — | — | (see C-20) | C-20 |
| AC-22.4 | H | — | — | (see C-16) | C-16 |
| AC-22.5 | E | — | — | (see C-20) | C-20 |

**Criteria owned elsewhere that also verify C-21:** AC-22.3 (the priority action is not offered on a
Submitted report and a request is refused, C-20); AC-28.1 (the AI-suggested priority is shown apart
from the report's own priority, which is still unset, C-27).

## Screens

| Screen | C-21 content | Wireframe |
|---|---|---|
| SCR-13 Operator Report Detail | Set priority: Low, Medium or High; unset by default; offered only for In Review and In Progress | WF-07 (Should-have actions dashed) |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report:** the Operator's priority (*Should*); seen only by Operators (FR-54).
- Whether a priority change adds a history entry is not stated in FR-54 or FR-58 (FR-58 lists FR-39,
  FR-40, FR-53, FR-55 and FR-70, not FR-54) — *TBD with the team*.

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Privacy | NFR-V8 (no priority in public data), NFR-V3 |
| Security | FR-60 (priority never returned to Residents or Guests, checked where the data is held, C-29) |
| Accessibility | NFR-A7 (priority not by colour alone), NFR-A5 |

## Edge cases (from the acceptance criteria and the requirements above)

- The owner sees no priority (AC-22.2).
- Submitted report: no priority action (AC-22.3, C-20).
- An AI-suggested priority exists: it is shown separately; the Operator's priority stays unset until
  set (AC-28.1, C-27).

## Scope

**In scope (Should):** the Operator-set priority on In Review and In Progress reports (FR-54).

**Out of scope**
- The AI-suggested priority — C-27; sorting or filtering by priority — not in PRD v1.2 (FR-52 names
  status and category only).

## Dependencies

- **C-17** (Operator report detail), **C-29** (checks). Built only after the MVP works.

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Operator priority | An Operator sets Low, Medium or High on a report under review; Residents never see it | pending | — |

## Open questions

- [ ] **The MVP demonstration differs from FR-54 — team decision needed.** On branch `feat/mvp-demo`
  (not committed), the CRM and the mobile Operator list show a priority computed automatically from
  the number of duplicate reports (Elevated from one duplicate, High from three) and rank problems by
  it. FR-54 defines a priority **set by an Operator** (Low, Medium or High, unset by default). Until
  the team records a decision, this PRD and the spec follow FR-54.
- [ ] Does a priority change add a history entry? (FR-58 does not list FR-54.)
- [ ] Can a priority, once set, be changed or cleared? (FR-54 says only "unset by default".)

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Two different "priority" concepts confuse Operators | Medium | Medium | Resolve the MVP deviation above; label the AI suggestion separately (C-27) |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-54 (owned); FR-52, FR-53, FR-58, FR-67, FR-73 (referenced) |
| Stories | US-22 (shared with C-16, C-20) |
| Acceptance criteria | AC-22.2 |
| Screens / wireframes | SCR-13 / WF-07 |
| Decisions | D-137 (AC-22.2 assigned to C-21) |
| Open questions | none numbered in PRD v1.2; 3 open team questions without a PRD number (listed under Open questions) |

---
*Status: DRAFT — requirements only. Technical plan pending (`/speckit-plan` after stage 2).*
