# C-07 Map pin — Feature PRD

| Item | Value |
|---|---|
| Feature | C-07 — Adjust the location with a pin on a map |
| Priority | Should (PRD v1.2 Section 7.3; only after the MVP works) |
| Owned requirements | FR-21 |
| Owned acceptance criteria (D-137) | None — PRD v1.2 has no story or acceptance criteria for C-07 yet; they are written when the feature is scheduled (PRD Section 9) |
| Referenced, owned elsewhere | FR-14 detected position (C-05); FR-15 typed location (C-06); FR-68 public street or area from a position (C-13); FR-76 City Reports map, sharing the map service (C-31) |
| Screens and wireframes | SCR-08 Set Location — the map with a movable pin, dashed in WF-16 |
| Lead | Fdl Abo Shaheen (Resident side: creating a report, location) — PRD Section 1 |
| Specification | [`specs/C-07-map-pin/spec.md`](../../../../specs/C-07-map-pin/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; acceptance criteria pending (team); technical plan pending |

## Problem

A detected position may be wrong (AC-07.3), and typed text (C-06) is not a position. FR-21 lets the
Resident adjust the report's position on a map. Because no action may require a dragging gesture
(NFR-A11), the position must also be settable without dragging.

## Evidence

- Assumption — needs validation when the feature is scheduled. No interviews were held (OQ-20); the
  need comes from PRD Section 7.3 and the accessibility requirement NFR-A11.

## Users

- **Resident** — adjusts the position on Set Location (SCR-08) while creating a report.
- **Not for:** Guests and Municipal Operators (Operators see the stored position through C-17).

## Hypothesis

We believe **a map pin that can be placed with or without dragging** will **make report positions
more precise** for **Residents whose detected position is wrong or missing**.
We'll know we're right when **the acceptance criteria the team writes for FR-21 pass and NFR-A11
holds on SCR-08** (*TBD — measurable outcome to be agreed when the feature is scheduled*).

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Acceptance criteria for FR-21 passing | All (to be written) | Acceptance tests | PRD Section 9 |
| Actions that require a dragging gesture on SCR-08 | 0 | Review of every gesture | NFR-A11 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.2. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-21 | The Resident can adjust the report's position on a map. The position can also be set without a dragging gesture. | Resident |

**Referenced, owned elsewhere:** FR-14 (C-05) — the detected position the map starts from; FR-15
(C-06) — typed location, which stays available; FR-68 (C-13) — the public street or area is looked up
when a position was obtained (whether again after a map adjustment is open); FR-76 (C-31) — the City Reports map, which uses the same map service (EXT-8).

## User stories and acceptance criteria

**None in PRD v1.2.** The PRD states that the stories for the map pin "are written when a feature is
scheduled" (PRD Section 9). This document does not invent them.

**What the criteria must cover**, taken only from the wording of FR-21 and NFR-A11 (for the team to
turn into Given/When/Then criteria, with at least one happy path, one error and one edge case each,
as PRD Section 9 requires):

1. The Resident adjusts the report's position on a map (FR-21, first sentence).
2. The position can be set without a dragging gesture (FR-21, second sentence; NFR-A11).

## Screens

| Screen | C-07 content | Wireframe |
|---|---|---|
| SCR-08 Set Location | A map with a movable pin, plus a way to set the position without dragging; the typed location of C-06 stays on the same screen | WF-16 (map dashed: Should-have) |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report:** coordinates and the location source. Coordinates are never shown in City Reports
  (FR-67).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Accessibility | NFR-A11 (no dragging needed), NFR-A3, NFR-A5 |
| Privacy | NFR-V8 (no coordinates in City Reports data) |
| Languages | FR-62 (maps are not mirrored in right-to-left layouts, C-28) |

## Edge cases (from the requirements above)

- A Resident who cannot drag sets the position another way (FR-21, NFR-A11).
- The map service is unavailable: manual entry remains (EXT-8, FR-15).
- In Arabic and Hebrew the map is not mirrored (FR-62).

## Scope

**In scope (Should):** adjusting the report's position on a map, with a non-dragging alternative
(FR-21).

**Out of scope**
- Obtaining the position — C-05; typed location — C-06; the City Reports map — C-31.
- Choosing the map service — OQ-16 (technical decision).

## Dependencies

- **C-05**, **C-06**, **C-13** (public street or area; whether it is refreshed after a map adjustment is open); **EXT-8** map service
  (OQ-16). Built only after the MVP works (PRD Section 7.2).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 0 | Acceptance criteria | The team writes and approves the story and criteria for FR-21 | pending | — |
| 1 | Map pin | The Resident adjusts the position on a map, with or without dragging | pending | — |

## Open questions

- [ ] **Story and acceptance criteria for FR-21** — to be written and approved by the team when the
  feature is scheduled (PRD Section 9).
- [ ] OQ-16 — Which map service is used?
- [ ] Is the public street or area (FR-68) looked up again after the position is adjusted on the
  map? PRD v1.2 says only that the lookup runs "when a position was obtained" — TBD with the team.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| A map that only supports dragging excludes some users | Medium | Medium | FR-21 second sentence and NFR-A11; checked when choosing the map service (Section 11.3) |
| Map service cost or limits | Low | Low | Built only if scheduled; manual entry remains (EXT-8) |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-21 (owned); FR-14, FR-15, FR-68, FR-76 (referenced) |
| Stories | None yet |
| Acceptance criteria | None yet |
| Screens / wireframes | SCR-08 / WF-16 |
| Decisions | D-137 (criterion ownership) |
| Open questions | OQ-16; 2 open team questions without a PRD number (listed under Open questions) |

---
*Status: DRAFT — requirements only; acceptance criteria pending team approval. Technical plan pending.*
