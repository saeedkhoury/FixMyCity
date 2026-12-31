# C-07 Map pin — Feature PRD

| Item | Value |
|---|---|
| Feature | C-07 — Adjust the location with a pin on a map |
| Priority | Should (PRD v1.2 Section 7.3; only after the MVP works) |
| Owned requirements | FR-21 |
| Owned acceptance criteria (D-137) | C07-A1 to C07-A7 (7), written when the feature was scheduled (PRD Section 9); approved by the team (2026-12-30) |
| Referenced, owned elsewhere | FR-14 detected position (C-05); FR-15 typed location (C-06); FR-68 public street or area from a position (C-13); FR-76 City Reports map, sharing the map service (C-31) |
| Screens and wireframes | SCR-08 Set Location — the map with a movable pin, dashed in WF-16 |
| Lead | Fdl Abo Shaheen (Resident side: creating a report, location) — PRD Section 1 |
| Responsible student | **Fdl Abo Shaheen** — specification and development (second submission, 2026-12-29). |
| Specification | [`specs/C-07-map-pin/spec.md`](../../../../specs/C-07-map-pin/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds only the story and criteria that PRD Section 9 leaves to this moment |
| Status | Implemented (2026-12-29) and tried on the Android emulator (2026-12-30), not on a real phone yet — see [Implementation](#implementation-2026-12-29) |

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
We'll know we're right when **all seven acceptance criteria pass and NFR-A11 holds on SCR-08**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Acceptance criteria for FR-21 passing | 7 of 7 | Acceptance tests | PRD Section 9 |
| Actions that require a dragging gesture on SCR-08 | 0 | Review of every gesture | NFR-A11 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.2. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-21 | The Resident can adjust the report's position on a map. The position can also be set without a dragging gesture. | Resident |

**Referenced, owned elsewhere:** FR-14 (C-05) — the detected position the map starts from; FR-15
(C-06) — typed location, which stays available; FR-68 (C-13) — the public street or area is looked up
when a position was obtained, not again after a map adjustment (D-174); FR-76 (C-31) — the City Reports map, which uses the same map service (EXT-8).

## User stories and acceptance criteria

**US-07a (Should) — Point at the place on a map** · FR-21 · SCR-08
*As a Resident, I want to point at the problem on a map, so that the city finds the exact place even
when my detected position is wrong or missing.*

PRD v1.2 has no story for FR-21 (PRD Section 9), so the story and the criteria below were written when
the feature was scheduled (2026-12-29). Saeed Khoury confirmed them by approving
the pull request (2026-12-30).

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| C07-A1 | H | Set Location is open, with or without a detected position | The Resident taps a place on the map and confirms | The report carries that position, and the form says that it was chosen on the map | C-07 |
| C07-A2 | H | A Resident cannot drag or cannot see the map well | They use the buttons to put the pin on the map and to move it north, south, west or east | The position changes in the same way; no action needs a dragging gesture (NFR-A11) | C-07 |
| C07-A3 | E | The map cannot be loaded | The Resident opens Set Location | A message says so, typing the location still works, and a position that was already set is kept | C-07 |
| C07-A4 | E | The pin is near the border of the served area | The Resident places or moves it outside | The move is refused with a message and the pin stays where it was | C-07 |
| C07-A5 | E | There is no pin and no text | The Resident confirms | Set Location stays open and says that one of the two is needed | C-07 |
| C07-A6 | X | The interface is in Arabic or Hebrew | The Resident uses the map | The map and the arrow buttons are not mirrored: west stays on the left (FR-62) | C-07 |
| C07-A7 | X | A report has a position chosen on the map | An Operator, and then a Guest, looks at it | The Operator sees the coordinates and that they were chosen on the map; City Reports shows no coordinates (FR-67) | C-07 |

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
- An address lookup for the chosen place — EXT-10, OQ-04.

## Dependencies

- **C-05**, **C-06**, **C-13** (public street or area); **EXT-8** map service
  (OQ-16). Built only after the MVP works (PRD Section 7.2).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 0 | Acceptance criteria | The story and criteria for FR-21 are written | done, approved 2026-12-30 | — |
| 1 | Map pin | The Resident adjusts the position on a map, with or without dragging | done | — |

## Implementation (2026-12-29)

Built in the FixMyCity Flutter app with the packages that the CRM map already uses (`flutter_map`,
`latlong2`); no package was added.

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-21 | Done | "Choose on the map" opens Set Location with a street map. A tap places the pin and the map follows it. Buttons put a pin in the middle, move it in four directions, zoom and remove it. Typing the location stays on the same screen; a pin, a text or both can be confirmed | `lib/ui/screens/set_location_screen.dart`, `lib/ui/location_pin_map.dart`, `lib/ui/map_parts.dart`, `lib/state/new_report_controller.dart` | `test/map_pin_test.dart` |

| Criterion | Result |
|---|---|
| C07-A1 to C07-A7 | Pass, each with a test in `test/map_pin_test.dart` |

**Try it:** sign in as the Resident (`dana@example.com` / `resident123`) → New → Location → Choose on
the map → tap a place → Confirm. The form says "Position chosen on the map".

- One press of an arrow moves the pin a fixed distance on the screen, so zooming in makes the steps
  smaller.
- Dragging the map with a finger works too, but is never needed.
- The report stores whether the device found the position or the Resident chose it (PRD Section 11.1,
  location source).
- The same map is used when a Submitted report is edited (C-09).

**Known limits**

- Fdl Abo Shaheen tried the pin on the Android emulator (2026-12-30) and it worked. A real phone and a
  screen reader were not tried yet.
- Without an internet connection there is no map; typing remains.

## Open questions

- [x] Does Saeed agree with the story, the criteria C07-A1 to C07-A7 and D-173 and D-174? **Yes**,
  by approving the pull request (2026-12-30).
- [x] OQ-16 — Which map service is used? **OpenStreetMap**, as in the CRM, for the demonstration
  (D-173). A real roll-out needs its own or a paid map server.
- [x] Is the public street or area (FR-68) looked up again after the position is adjusted? **No**, there
  is no address lookup yet (OQ-04). A street that was filled in stays and can be corrected (D-174).

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| A map that only supports dragging excludes some users | Medium | Medium | FR-21 second sentence and NFR-A11; checked when choosing the map service (Section 11.3) |
| Map service cost or limits | Low | Low | OpenStreetMap needs no key or payment but allows only light use; the address of the map server can be changed when the app is built (`MAP_TILES`); manual entry remains (EXT-8) |
| OpenStreetMap learns which part of the city is looked at, and the network address of the phone | Medium | Low | The map is loaded only when the Resident opens Set Location; no account, report or photo is sent (D-173) |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-21 (owned); FR-14, FR-15, FR-68, FR-76 (referenced) |
| Stories | US-07a (written in this document) |
| Acceptance criteria | C07-A1 to C07-A7 |
| Screens / wireframes | SCR-08 / WF-16 |
| Decisions | D-137 (criterion ownership), D-173 (map service), D-174 (street and border) |
| Open questions | OQ-16 (answered for C-07 by D-173); no address lookup is chosen yet (OQ-04) |

---
*Status: implemented on 2026-12-29 with the limits stated above; the criteria were approved on 2026-12-30.*
