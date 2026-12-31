# C-06 Manual location — Feature PRD

| Item | Value |
|---|---|
| Feature | C-06 — Manual location when location is refused, unavailable or wrong |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-15 |
| Owned acceptance criteria (D-137) | AC-06.3, AC-07.1, AC-07.3, AC-07.4 (4) |
| Referenced, owned elsewhere | FR-14 automatic location and the hand-over after 10 seconds or refusal (C-05); FR-17 location required (C-03); FR-68 public street or area, entered by the Resident when the location was only typed (C-13); FR-44 the location shown to Operators (C-17); FR-21 map pin on the same screen (C-07, Should) |
| Screens and wireframes | SCR-06 New Report, Location section (WF-03, WF-04); SCR-08 Set Location (WF-16) |
| Responsible student | **Fdl Abo Shaheen** — specification and development (Sprint 01, 2026-12-13). |
| Specification | [`specs/C-06-manual-location/spec.md`](../../../../specs/C-06-manual-location/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | Implemented in the Sprint 01 MVP — see [Implementation](#implementation-sprint-01) |

## Problem

A Resident may refuse location access, no position may be found, or the detected position may be
wrong (PRD Section 12; AC-07.1 to AC-07.3). US-07 asks to type the location "so that I can report
without sharing my device's position or when it cannot be found". C-06 lets a Resident type a street,
an address, a landmark or a named public place, and keeps typed text as text, never presented as
coordinates or a verified address (FR-15).

## Evidence

- Assumption — needs validation via the usability session at stage I-10. No interviews were held
  (OQ-20); the need comes from US-07 ("so that I can report without sharing my device's position or
  when it cannot be found") and PRD Section 12.

## Users

- **Resident** — types the location on Set Location (SCR-08) when location access is refused,
  unavailable or wrong.
- **Municipal Operator** — reads the typed location as text on the report (AC-07.4, shown through
  C-17).
- **Not for:** Guests (they do not create reports).

## Hypothesis

We believe **a typed location with clear guidance, always shown as text** will **let every Resident
report a place without sharing their position** for **Residents who refuse, lack or distrust
automatic location**.
We'll know we're right when **all four owned acceptance criteria pass and a Resident who refused
location access can submit a report (AC-07.1)**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 4 of 4 | Acceptance tests | D-137 |
| Reports with a typed location that show coordinates | 0% | Operator view of typed-only reports | AC-07.4 |
| Feedback after confirming the location | Within 300 ms | Timed runs and screen recording | NFR-P4 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.2. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-15 | The Resident can type the location, in addition to or instead of the detected position, without granting location access. The screen shows guidance to enter a street, an address, a landmark or a named public place. Text that is empty or contains only spaces is refused. Typed text is stored and displayed as text, and is never presented as coordinates or as a verified address. | Resident |

**Referenced, owned elsewhere:** FR-14 (C-05) — offers manual entry after 10 seconds without a
position or on refusal; FR-17 (C-03) — submission refused without a location; FR-68 (C-13) — when
the location was only typed, the Resident also enters the public street or area; FR-44 (C-17) — the
Operator report detail; FR-21 (C-07, Should) — the map pin on Set Location.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.2.

**US-06 — Be told exactly what is missing** · FR-17, FR-15 · SCR-06
*As a Resident, I want the form to tell me what is missing, so that I can fix it and submit.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-06.1, AC-06.2, AC-06.4, AC-06.5 | — | Missing fields on submit | — | (see C-03) | C-03 |
| AC-06.3 | X | The Resident typed only spaces as the location | They confirm the location | The location is refused; the guidance on what to enter is shown | C-06 |

**US-07 — Give the location when automatic detection is refused or fails** · FR-14, FR-15 · SCR-06, SCR-08
*As a Resident, I want to type the location myself, so that I can report without sharing my
device's position or when it cannot be found.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-07.1 | E | The Resident has refused location access | They open New Report | Manual entry is offered with guidance; the report can be submitted with a typed location and a street or area (FR-17) | C-06 |
| AC-07.2 | — | No position within 10 seconds | — | (see C-05) | C-05 |
| AC-07.3 | X | A position was obtained but the Resident judges it wrong | They choose Enter manually and type a location | The typed text is saved with the report and shown as typed text, not as coordinates | C-06 |
| AC-07.4 | X | A report was submitted with a typed location only | An Operator opens it | The location text is shown and no coordinates are shown | C-06 |
| AC-07.5 | — | Position obtained | — | (see C-05) | C-05 |

**Criteria owned elsewhere that also verify C-06:** AC-06.4 (a missing location named next to its
field, C-03); AC-26.4 (typed location with the street or area left empty is refused, C-13); AC-21.2
(no duplicate suggestions for a typed-only location, C-12, Should).

## Screens

| Screen | C-06 content | Wireframe |
|---|---|---|
| SCR-06 New Report — Location | "Enter manually", offered when access is refused, when no position arrives in 10 seconds (C-05) and always next to a detected position; the typed location shown as text | WF-03, WF-04 |
| SCR-08 Set Location | Guidance to enter a street, an address, a landmark or a named public place; the text field; Confirm and Cancel; a message with the guidance when the text is empty or only spaces. The map with a movable pin is Should-have (C-07, dashed in WF-16) | WF-16 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report:** location text and the location source (typed, or detected and typed). Coordinates
  stay empty when the location was only typed. Location text is seen only by the owner and
  Operators; it is never shown in City Reports (FR-67), where only the street or area appears.

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | NFR-P4 (feedback within 300 ms) |
| Security | NFR-S8 (a location that is not empty is checked where the data is held) |
| Privacy | NFR-V8 (the typed location is not in City Reports data), NFR-V3 (Operators see the text as provided) |
| Accessibility | NFR-A5 (labelled field), NFR-A8 (the message says how to correct), NFR-A10 (focus kept inside Set Location if shown as a dialog), NFR-A11 (no dragging needed to give a location) |
| Languages | FR-61 to FR-64 (C-28): guidance in three languages; the typed text is shown as entered, mixed-direction text kept intact (FR-63) |

## Edge cases (from the acceptance criteria and the requirements above)

- Only spaces or empty text: refused, with the guidance shown (AC-06.3).
- Location access refused: manual entry with guidance, and the report can be submitted with a typed
  location and a street or area (AC-07.1).
- A wrong detected position: the typed text is saved and shown as text, not as coordinates
  (AC-07.3).
- A typed-only report seen by an Operator: text shown, no coordinates (AC-07.4).
- A typed location in Arabic or Hebrew, or with Latin numerals inside right-to-left text: shown as
  typed (FR-63, C-28).
- A typed location never fills in the street or area automatically; the Resident enters it (FR-68,
  C-13).

## Scope

**In scope (Must):** typing the location with guidance, with or without a detected position and
without location access; refusing empty or blank text; storing and showing typed text as text
(FR-15).

**Out of scope**
- Obtaining the device position and the 10-second limit — C-05 (FR-14).
- The public street or area — C-13 (FR-68).
- Adjusting the position with a map pin — C-07 (Should, FR-21).
- Verifying or converting typed text into coordinates (forward lookup) for a report — not in PRD
  v1.2; typed text is never presented as a verified address.

## Dependencies

- **C-03** (the report form); **C-05** (hands over to manual entry); **C-13** (street or area);
  **C-17** (Operators see the location text); **C-28** (three languages and right-to-left).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Type a location | A Resident types a location with guidance on Set Location; blank text is refused | complete (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 2 | Shown as text | A typed location is stored and shown as text to the Resident and Operators, never as coordinates | complete (Sprint 01) | [Implementation](#implementation-sprint-01) |

## Implementation (Sprint 01)

Built in the FixMyCity Flutter app (`lib/`, pull request #38). The MVP uses synthetic data, a simulated sign-in, a simulated device position and a simulated AI; the resident app and the municipal CRM share data through a local demo server (`tool/demo.sh`), which accepts the account and role that the app sends without checking them (see C-29). **Done** = the requirement as written in PRD v1.2 is met, shown by the tests listed or by the Try-it step; **Partial** = works with the gap stated below. Demo accounts: Resident `dana@example.com` / `resident123`, Operator `operator@example.com` / `operator123`.

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-15 | Done | Set Location: type a street, address or landmark with guidance; blank text is refused; the text is stored and shown as text, never as coordinates, to the Resident and to Operators. Because the device position is simulated, AC-07.1 is shown as typing offered next to "Use current location" | `lib/ui/screens/new_report_parts.dart (SetLocationScreen)`, `lib/state/new_report_controller.dart`, `lib/domain/rules.dart`, `lib/ui/screens/report_detail_screen.dart`, `lib/crm/crm_report_page.dart` | `test/rules_test.dart` (blank location refused), `test/new_report_controller_test.dart`; Try-it step for the Operator view |

**Try it:** Sign in as the Resident → New → Location → type it manually (blank text is refused) → complete and submit; open the report as the Operator: the location appears as the typed text, with no coordinates.

**Known gaps and deviations**

- The device position is simulated (FR-14, C-05), so a refusal of location access (AC-07.1) cannot happen in the MVP; typing the location is always offered next to "Use current location".
- The public street or area is entered separately (FR-68, C-13).

**Changes after Sprint 01 (2026-12-27)**

- The device position is real (D-169, C-05), so AC-07.1 can happen: a refusal is explained and typing the location stays possible. Tests: `test/location_test.dart`.
- Set Location moved to `lib/ui/screens/set_location_screen.dart` and also shows a map (C-07, 2026-12-29).
  Typing works as before; empty text is refused unless a pin is on the map. Tests: `test/map_pin_test.dart`.

## Open questions

- None specific to C-06. OQ-10 (demonstration city) affects test data only.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Typed locations are too vague for an Operator to find the place | Medium | Medium | Guidance names street, address, landmark or public place (FR-15). PRD v1.2 has no channel for an Operator to ask the Resident (chat is Won't, Section 7.5), so the remaining risk is accepted |
| Typed text is mistaken for a verified address | Low | Medium | Shown as typed text only, never as coordinates or a verified address (FR-15, AC-07.4) |

## Traceability

| Item | Links |
|---|---|
| Goals | G-1, G-2 (PRD v1.2 Appendix A) |
| Requirements | FR-15 (owned); FR-14, FR-17, FR-21, FR-44, FR-68 (referenced) |
| Stories | US-06 (shared with C-03), US-07 (shared with C-05) |
| Acceptance criteria | AC-06.3, AC-07.1, AC-07.3, AC-07.4 |
| Screens / wireframes | SCR-06 / WF-03, WF-04; SCR-08 / WF-16 |
| Decisions | D-137 (criterion ownership) |
| Open questions | OQ-10 |

---
*Status: Implemented in the Sprint 01 MVP. The requirements are those of PRD v1.2; gaps are listed under Implementation.*
