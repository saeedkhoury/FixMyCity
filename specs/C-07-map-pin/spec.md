# Feature Specification: C-07 Map pin

**Feature Branch**: `docs/feature-C-07-map-pin` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Implemented 2026-12-29; acceptance criteria proposed, confirmed by approving the pull request

**Input**: User description: "C-07 Adjust the location with a pin on a map, for FixMyCity (Should). Source of truth: PRD v1.2 FR-21. PRD v1.2 has no story or acceptance criteria for C-07; they are written when the feature is scheduled."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-07-map-pin/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Adjust the report's position on a map (Priority: P1)

*US-07a, written in the feature PRD because PRD v1.2 has no story for FR-21 (Section 9).* The Resident corrects the report's position on a map, with or
without dragging.

**Why this priority**: It is the whole of FR-21 (Should-have, built only after the MVP works).

**Independent Test**: Open Set Location, tap the map, confirm and submit; repeat with the buttons only;
repeat without an internet connection.

**Acceptance Scenarios** (written 2026-12-29, approved 2026-12-30; PRD v1.2 has none for FR-21):

1. **C07-A1** — **Given** Set Location is open, with or without a detected position, **When** The Resident taps a place on the map and confirms, **Then** The report carries that position, and the form says that it was chosen on the map
2. **C07-A2** — **Given** A Resident cannot drag or cannot see the map well, **When** They use the buttons to put the pin on the map and to move it north, south, west or east, **Then** The position changes in the same way; no action needs a dragging gesture (NFR-A11)
3. **C07-A3** — **Given** The map cannot be loaded, **When** The Resident opens Set Location, **Then** A message says so, typing the location still works, and a position that was already set is kept
4. **C07-A4** — **Given** The pin is near the border of the served area, **When** The Resident places or moves it outside, **Then** The move is refused with a message and the pin stays where it was
5. **C07-A5** — **Given** There is no pin and no text, **When** The Resident confirms, **Then** Set Location stays open and says that one of the two is needed
6. **C07-A6** — **Given** The interface is in Arabic or Hebrew, **When** The Resident uses the map, **Then** The map and the arrow buttons are not mirrored: west stays on the left (FR-62)
7. **C07-A7** — **Given** A report has a position chosen on the map, **When** An Operator, and then a Guest, looks at it, **Then** The Operator sees the coordinates and that they were chosen on the map; City Reports shows no coordinates (FR-67)

---

### Edge Cases

- A Resident who cannot drag sets the position another way (FR-21, NFR-A11).
- The map service is unavailable: manual entry remains (EXT-8; FR-15, owned by C-06).
- In Arabic and Hebrew the map is not mirrored (FR-62, owned by C-28).
- Coordinates never appear in City Reports (FR-67, NFR-V8).
- The public street or area (FR-68) is not looked up again after the position is adjusted; a street that was filled in stays and can be corrected (D-174).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.2 (owned by C-07).

- **FR-21**: The Resident can adjust the report's position on a map. The position can also be set without a dragging gesture.

**Referenced, owned by other features**: FR-14 (C-05), FR-15 (C-06), FR-68 (C-13), FR-76 (C-31), FR-62 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-A3, NFR-A5, NFR-A11, NFR-V8.

### Key Entities

- **Report**: coordinates and location source (PRD Section 11.1).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: C07-A1 to C07-A7 pass.
- **SC-002**: 0 actions on SCR-08 require a dragging gesture (NFR-A11).

## Assumptions

- C-07 is built only after the MVP works end to end (PRD Section 7.2).
- The map service is OpenStreetMap for the demonstration (D-173, answers OQ-16); the requirements do not depend on it.
