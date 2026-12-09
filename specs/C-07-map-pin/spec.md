# Feature Specification: C-07 Map pin

**Feature Branch**: `docs/feature-C-07-map-pin` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Draft — acceptance criteria pending (team)

**Input**: User description: "C-07 Adjust the location with a pin on a map, for FixMyCity (Should). Source of truth: PRD v1.2 FR-21. PRD v1.2 has no story or acceptance criteria for C-07; they are written when the feature is scheduled."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-07-map-pin/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Adjust the report's position on a map (Priority: P1)

*No PRD story yet (PRD Section 9).* The Resident corrects the report's position on a map, with or
without dragging.

**Why this priority**: It is the whole of FR-21 (Should-have, built only after the MVP works).

**Independent Test**: [NEEDS CLARIFICATION: the team writes the story and its Given/When/Then
acceptance criteria for FR-21 when C-07 is scheduled (PRD Section 9); they must cover adjusting the
position on a map, and setting it without a dragging gesture (NFR-A11)]

**Acceptance Scenarios**: none in PRD v1.2 — to be written and approved by the team.

---

### Edge Cases

- A Resident who cannot drag sets the position another way (FR-21, NFR-A11).
- The map service is unavailable: manual entry remains (EXT-8; FR-15, owned by C-06).
- In Arabic and Hebrew the map is not mirrored (FR-62, owned by C-28).
- Coordinates never appear in City Reports (FR-67, NFR-V8).
- Whether the public street or area (FR-68) is looked up again after the position is adjusted is not stated in PRD v1.2; the team decides when C-07 is scheduled.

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

- **SC-001**: All acceptance criteria the team approves for FR-21 pass.
- **SC-002**: 0 actions on SCR-08 require a dragging gesture (NFR-A11).

## Assumptions

- C-07 is built only after the MVP works end to end (PRD Section 7.2).
- The map service is chosen later (OQ-16); requirements do not depend on it.
