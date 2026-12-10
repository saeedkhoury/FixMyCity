# C-31 City Reports map — Feature PRD

| Item | Value |
|---|---|
| Feature | C-31 — Map view of City Reports, at street or area level only |
| Priority | Should (PRD v1.2 Section 7.3; the list itself is Must, D-134) |
| Owned requirements | FR-76 |
| Owned acceptance criteria (D-137) | None — PRD v1.2 has no story or acceptance criteria for C-31 yet; they are written when the feature is scheduled (PRD Section 9) |
| Referenced, owned elsewhere | FR-67 public fields and the City Reports list, FR-68 public street or area, FR-70 hiding (C-13); FR-40 withdrawn reports (C-09); FR-21 map pin sharing the map service (C-07); FR-62 maps not mirrored (C-28) |
| Screens and wireframes | SCR-18 City Reports — "switch to the map" (dashed Map action in WF-11) |
| Lead | Saeed Khoury (City Reports, FR-65, FR-67, FR-70, D-143) — not assigned for FR-76 in PRD v1.2; to be confirmed when scheduled |
| Specification | [`specs/C-31-city-reports-map/spec.md`](../../../../specs/C-31-city-reports-map/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; acceptance criteria pending (team); technical plan pending |

## Problem

FR-76 adds a map view of City Reports. To keep exact locations private (NFR-V8), it places each report
only at the centre of its public street or area — never at its own coordinates — shows only the
public fields, and keeps the list as a way to reach every report without dragging (NFR-A11).

## Evidence

- Assumption — needs validation when the feature is scheduled. No interviews were held (OQ-20); the
  map view was kept as Should by team decision D-134.

## Users

- **Guest, Resident and Municipal Operator** — anyone who opens City Reports ("All" in FR-76).

## Hypothesis

We believe **a street-level map of City Reports** will **help people see where problems are already
reported without exposing anyone's exact location** for **all users of City Reports**.
We'll know we're right when **the acceptance criteria the team writes for FR-76 pass and 100% of map
markers sit at a street or area centre with only the FR-67 fields** (*TBD — agreed when scheduled*).

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Acceptance criteria for FR-76 passing | All (to be written) | Acceptance tests | PRD Section 9 |
| Markers placed at a report's own coordinates | 0 | Inspection of map data | FR-76 |
| Map data beyond the FR-67 fields | 0% | Inspection of returned data | NFR-V8 |
| Actions that require a dragging gesture | 0 | Review of every gesture | NFR-A11 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.8. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-76 | City Reports can be shown on a map as well as a list. Each report appears as one marker at the centre of its public street or area (FR-68), never at its own coordinates, and selecting a marker shows only the fields of FR-67. Hidden and withdrawn reports are not shown. The list stays available, so the map is never the only way to reach a report and no action needs a dragging gesture (NFR-A11). | All |

**Referenced, owned elsewhere:** FR-67, FR-68 and FR-70 (C-13) — the public fields, the street or area
and hiding; FR-40 (C-09, Should) — withdrawn reports; FR-21 (C-07, Should) — the same map service
(EXT-8). The centre of a street or area comes from the forward address lookup (EXT-10, *Should*).

## User stories and acceptance criteria

**None in PRD v1.2.** The PRD states that the stories for the City Reports map "are written when a
feature is scheduled" (PRD Section 9). This document does not invent them.

**What the criteria must cover**, taken only from the wording of FR-76 (for the team to turn into
Given/When/Then criteria, with at least one happy path, one error and one edge case each):

1. City Reports can be shown on a map as well as a list.
2. Each report is one marker at the centre of its public street or area, never at its own
   coordinates.
3. Selecting a marker shows only the FR-67 fields.
4. Hidden and withdrawn reports are not shown.
5. The list stays available; the map is never the only way to reach a report; no action needs a
   dragging gesture.

## Screens

| Screen | C-31 content | Wireframe |
|---|---|---|
| SCR-18 City Reports | A switch between list and map; markers at street or area centres; selecting a marker shows the FR-67 fields; the list remains | WF-11 (Map action dashed: Should-have) |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report (read):** the FR-67 fields and the public street or area; never coordinates, typed
  location or account data.
- **Address lookup (EXT-10):** receives only a street or area name and returns its centre; never
  account data, photos or descriptions.

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Privacy | NFR-V8 (only the FR-67 fields, also on the map), NFR-V9 |
| Accessibility | NFR-A11 (no dragging), NFR-A5 (markers labelled), NFR-A3 |
| Performance and connection | NFR-P8 (the list), NFR-C1 |
| Languages | FR-62 (maps not mirrored, C-28) |

## Edge cases (from the requirements above)

- Several reports on the same street share the street's centre, each as its own marker (FR-76:
  "each report appears as one marker").
- The forward address lookup has no centre for a street or area: *TBD — not specified in PRD v1.2;
  the team decides when scheduling* (the list remains, FR-76).
- Hidden or withdrawn reports do not appear (FR-76).
- The map service is unavailable: the list remains (EXT-8).

## Scope

**In scope (Should):** the map view of City Reports at street or area level only (FR-76).

**Out of scope**
- The City Reports list, its fields and hiding — C-13 (Must).
- Exact positions on any public map — excluded by FR-76.
- Choosing the map and address services — OQ-16, OQ-04.

## Dependencies

- **C-13** (list, public fields, street or area, hiding); **EXT-8** map service (OQ-16); **EXT-10**
  forward address lookup (OQ-04). Built only after the MVP works.

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 0 | Acceptance criteria | The team writes and approves the story and criteria for FR-76 | pending | — |
| 1 | Street-level map | City Reports switches to a map with street or area markers and the public fields only | pending | — |

## Open questions

- [ ] **Story and acceptance criteria for FR-76** — to be written and approved by the team when the
  feature is scheduled.
- [ ] What the map shows for a report whose street or area has no centre from the lookup (not
  specified in PRD v1.2).
- [ ] OQ-16 — Which map service is used? OQ-04 — which address lookup?
- [ ] Lead for FR-76 (not assigned in PRD Section 1).

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| A marker reveals a Resident's home | Low | High | Street or area centre only, never own coordinates (FR-76); no house numbers (FR-68) |
| Many markers at one street centre are hard to tell apart | Medium | Low | The list stays available (FR-76) |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-76 (owned); FR-21, FR-40, FR-62, FR-67, FR-68, FR-70 (referenced) |
| Stories | None yet |
| Acceptance criteria | None yet |
| Screens / wireframes | SCR-18 / WF-11 |
| Decisions | D-134 (map stays Should), D-137 |
| Open questions | OQ-04, OQ-16; 3 open team questions without a PRD number (listed under Open questions) |

---
*Status: DRAFT — requirements only; acceptance criteria pending team approval. Technical plan pending.*
