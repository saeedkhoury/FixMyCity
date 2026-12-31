# C-05 Automatic location — Feature PRD

| Item | Value |
|---|---|
| Feature | C-05 — Automatic location when permission is granted |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-14 |
| Owned acceptance criteria (D-137) | AC-07.2, AC-07.5 (2) |
| Referenced, owned elsewhere | FR-15 manual location (C-06); FR-68 public street or area and the address lookup (C-13); FR-17 location required (C-03); FR-21 adjusting the position on a map (C-07, Should); FR-22 duplicate check that needs coordinates (C-12, Should); FR-76 City Reports map (C-31, Should) |
| Screens and wireframes | SCR-06 New Report, Location section (WF-03, WF-04) |
| Lead | Fdl Abo Shaheen (Resident side: creating a report, location) — PRD Section 1 |
| Responsible student | **Fdl Abo Shaheen** — specification and development (second submission, 2026-12-29). |
| Specification | [`specs/C-05-automatic-location/spec.md`](../../../../specs/C-05-automatic-location/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | Implemented with stated gaps (2026-12-27): AC-07.5 in part. Tried on the Android emulator (2026-12-31), not on a real phone yet — see [Implementation](#implementation-2026-12-27) |

## Problem

PRD Section 3.1 describes residents who must "describe the place and the defect in words", and
staff who receive reports "whose location ... is unclear". When the Resident has allowed location
access, C-05 attaches the device's current position and shows that it was obtained (FR-14). If no
position arrives within 10 seconds, or access is refused, manual entry is offered (C-06), so
location never blocks a report (PRD Section 12).

## Evidence

- Assumption — needs validation via the timed trials of G-1 and the usability session at stage
  I-10. No interviews were held (OQ-20); the need comes from US-05, US-07 and the
  device-capability table of PRD Section 12.

## Users

- **Resident** — allows location access when New Report first needs a position, and sees that a
  position was obtained.
- **Not for:** Guests and Municipal Operators (they do not create reports). Operators see the
  stored position through C-17; it is never public (FR-67).

## Hypothesis

We believe **attaching the device position automatically, with a 10-second limit and a manual
fallback** will **make reports precise without slowing them down** for **Residents who allow
location access**.
We'll know we're right when **both owned acceptance criteria pass and the reporting flow meets the
90-second median of G-1**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 2 of 2 | Acceptance tests | D-137 |
| Time until manual entry is offered when no position is found | 10 seconds | Test with a simulated position that never arrives | FR-14, AC-07.2 |
| Time to report (whole flow) | Median of 90 seconds or less | Timed trials | G-1, NFR-U1 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.2. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-14 | When the Resident has allowed location access, the application obtains the device's current position, shows that a position was obtained, and attaches it to the report. If no position is obtained within 10 seconds, or access is refused, the application offers manual location entry. | Resident |

**Referenced, owned elsewhere:** FR-15 (C-06) — typing the location instead of, or in addition to,
the detected position; FR-68 (C-13) — the public street or area, filled in from the position by the
address lookup (EXT-10); FR-17 (C-03) — submission refused without a location; FR-21 (C-07,
Should), FR-22 (C-12, Should) and FR-76 (C-31, Should) — later uses of the coordinates.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.2.

**US-07 — Give the location when automatic detection is refused or fails** · FR-14, FR-15 · SCR-06, SCR-08
*As a Resident, I want to type the location myself, so that I can report without sharing my
device's position or when it cannot be found.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-07.1, AC-07.3, AC-07.4 | — | Manual location | — | (see C-06) | C-06 |
| AC-07.2 | E | Location access is allowed | No position is obtained within 10 seconds | Manual entry is offered; the rest of the form is unchanged | C-05 |
| AC-07.5 | H | Location access is allowed and a position is obtained within 10 seconds | The Resident opens New Report | The form shows that a position was obtained, and the public street or area is filled in (FR-14, FR-68) | C-05 |

**Criteria owned elsewhere that also verify C-05:** AC-05.1 (a report submitted after a position
was obtained, C-03); AC-07.1 (location access refused: manual entry offered, C-06); AC-26.3 (the
public street or area from a detected position, without a house number, C-13); AC-21.1 and AC-21.2
(duplicate suggestions only with coordinates, C-12, Should).

## Screens

| Screen | C-05 content | Wireframe |
|---|---|---|
| SCR-06 New Report — Location | A status line that shows a position is being obtained and then that a position was obtained (text and icon, never colour alone, NFR-A7); after 10 seconds without a position, or when access is refused, the manual-entry option (C-06). The public street or area filled in from the position appears next to it (C-13). Location permission is asked the first time New Report needs a position, never at first launch (PRD Section 12) | WF-03, WF-04 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report:** coordinates when available and the location source (detected or typed). Coordinates
  are seen only by the owner and Operators; they are never shown in City Reports (FR-67).
- **Report Photo:** unaffected — location metadata inside photos is removed (NFR-V1, C-04); the
  position comes only from FR-14.

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | NFR-P4 (feedback within 300 ms); the 10-second limit of FR-14 |
| Privacy | NFR-V8 (no coordinates in City Reports data), NFR-V9 (positions are personal data; only what is needed is collected); permission asked in context (PRD Section 12) |
| Security | NFR-S8 (a location that is not empty is checked where the data is held) |
| Accessibility | NFR-A5 (labelled status), NFR-A7 (not by colour alone), NFR-A8; NFR-A6 by interpretation (it names status changes and AI results; announcing "position obtained" the same way is the team's reading) |
| Languages | FR-61 to FR-64 (C-28) |

## Edge cases (from the acceptance criteria and the requirements above)

- No position within 10 seconds: manual entry is offered and the rest of the form is unchanged
  (AC-07.2).
- Access refused: manual entry is offered immediately (FR-14; AC-07.1, owned by C-06). Refusal
  never prevents a report (PRD Section 12).
- A position is obtained but the Resident judges it wrong: they enter the location manually
  (AC-07.3, owned by C-06).
- A position is obtained but the address lookup returns no street or is unavailable: the Resident
  enters the street or area (FR-68, C-13).
- Real GPS behaviour is listed as untested unless verified on a physical device (OQ-23); the
  emulator and simulator use a simulated position.

## Scope

**In scope (Must):** obtaining the device position when location access is allowed, showing that a
position was obtained, attaching it to the report, and offering manual entry after 10 seconds or on
refusal (FR-14).

**Out of scope**
- Typing the location and its validation — C-06 (FR-15).
- Filling in and correcting the public street or area — C-13 (FR-68).
- Adjusting the position on a map — C-07 (Should, FR-21); the City Reports map — C-31 (Should).
- Tracking the position in the background or after submission — not in PRD v1.2.

## Dependencies

- **C-03** (the report form); **C-06** (manual entry, the fallback); **C-13** (street or area from
  the position, EXT-10); **C-17** (Operators see the location); **C-28** (three languages and
  right-to-left).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Position attached | With location allowed, New Report shows that a position was obtained and the report carries it | done | — |
| 2 | Time limit and fallback | After 10 seconds without a position, or on refusal, manual entry is offered without changing the rest of the form | done | — |

## Implementation (2026-12-27)

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-14 | Done; tried on the Android emulator, **not on a real phone yet** | "Use current location" asks for permission and for the position only when it is pressed, waits at most 10 seconds and attaches the position to the report | `lib/data/location_service.dart`, `lib/ui/screens/new_report_screen.dart` | `test/location_test.dart` (a simulated phone) |

- A refusal, no position and a position outside the served area each have their own message in three
  languages, and typing the location always stays possible (AC-07.1, AC-07.2).
- AC-07.5 is met only in part: no address lookup is chosen (OQ-04), so the Resident types the street.
- The 10 seconds start after the permission question is answered.
- Settings → Demo controls → "Use a demo position in Tiberias" answers with a fixed place. Switch it on
  before a demonstration held outside Tiberias, because reports are accepted only there.
- In a browser the position works only on `localhost` or a secure (https) address.
- Fdl Abo Shaheen tried "Use current location" on the Android emulator (2026-12-31), with its GPS set to
  Tiberias and the demo control off: the app showed "Current location detected" and the map opened with
  the pin in Tiberias.
- A position that is a little wrong can be corrected with the pin on the map (C-07). The report stores
  whether the device found the position or the Resident chose it.

| Criterion | Result |
|---|---|
| AC-07.2 | Passes with a simulated phone that never answers, and on an Android emulator whose GPS gave no position (2026-12-29): the app said so and offered the other ways |
| AC-07.5 | **In part:** the form shows that a position was obtained; the street is typed by the Resident, because no address lookup is chosen (OQ-04) |

**Try it:** Settings → Demo controls → "Use a demo position in Tiberias" → New → Use current location.
On a phone, leave that control off to use the real position; outside Tiberias the app explains that the
place is not served.

## Open questions

- [ ] OQ-23 — Are physical Android and iOS devices available to test the real position?
- [ ] OQ-04 — Which address lookup (EXT-10) is used? It fills in the public street or area of
  AC-07.5, so AC-07.5 cannot be tested end to end until it is answered (decision before stage I-3,
  PRD Section 11.3).
- [ ] When the 10 seconds of FR-14 start is not defined in PRD v1.2; tests start them when New
  Report requests the position.
- [ ] OQ-10 — Which city and neighbourhood does the demonstration use? (Affects test positions and
  the address lookup.)

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| A position is obtained but is inaccurate | Medium | Medium | The Resident can enter the location manually (C-06) and correct the street or area (C-13) |
| Residents feel the position is too personal | Low | Medium | Permission asked in context; manual entry always available; coordinates never public (FR-67) |
| Positions cannot be tested on real hardware | Medium | Low | Simulated positions on emulators; untested items listed (OQ-23) |

## Traceability

| Item | Links |
|---|---|
| Goals | G-1, G-2 (PRD v1.2 Appendix A) |
| Requirements | FR-14 (owned); FR-15, FR-17, FR-21, FR-22, FR-68, FR-76 (referenced) |
| Stories | US-07 (shared with C-06) |
| Acceptance criteria | AC-07.2, AC-07.5 |
| Screens / wireframes | SCR-06 / WF-03, WF-04 |
| Decisions | D-137 (criterion ownership) |
| Open questions | OQ-04, OQ-10, OQ-23; 1 open team question without a PRD number (listed under Open questions) |

---
*Status: implemented on 2026-12-27 with the gaps stated above.*
