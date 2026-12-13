# Feature Specification: C-31 City Reports map

**Feature Branch**: `docs/feature-C-31-city-reports-map` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Draft — acceptance criteria pending (team)

**Input**: User description: "C-31 Map view of City Reports at street or area level only, for FixMyCity (Should). Source of truth: PRD v1.2 FR-76. PRD v1.2 has no story or acceptance criteria for C-31; they are written when the feature is scheduled."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-31-city-reports-map/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - See City Reports on a street-level map (Priority: P1)

*No PRD story yet (PRD Section 9).* Anyone switches City Reports to a map where each report is a
marker at the centre of its street or area, showing only the public fields.

**Why this priority**: It is the whole of FR-76.

**Independent Test**: [NEEDS CLARIFICATION: the team writes the story and its Given/When/Then
acceptance criteria for FR-76 when C-31 is scheduled; they must cover the map as well as the list,
markers at street or area centres and never at own coordinates, only the FR-67 fields on selection,
no hidden or withdrawn reports, and the list always available with no dragging needed]

**Acceptance Scenarios**: none in PRD v1.2 — to be written and approved by the team.

---

### Edge Cases

- Several reports on one street: each is its own marker at the street's centre (FR-76).
- The address lookup gives no centre for a street or area: [NEEDS CLARIFICATION: not specified in PRD v1.2; the team decides — the list remains available]
- Hidden and withdrawn reports are not shown (FR-76).
- The map service is unavailable: the list remains (EXT-8).
- The map is not mirrored in Arabic and Hebrew (FR-62, owned by C-28).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.8 (owned by C-31).

- **FR-76**: City Reports can be shown on a map as well as a list. Each report appears as one marker at the centre of its public street or area (FR-68), never at its own coordinates, and selecting a marker shows only the fields of FR-67. Hidden and withdrawn reports are not shown. The list stays available, so the map is never the only way to reach a report and no action needs a dragging gesture (NFR-A11).

**Referenced, owned by other features**: FR-67, FR-68, FR-70 (C-13), FR-40 (C-09, Should), FR-21 (C-07, Should), FR-62 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-V8, NFR-V9, NFR-A3, NFR-A5, NFR-A11, NFR-P8, NFR-C1.

### Key Entities

- **Report** (read only): the FR-67 fields and the public street or area; never coordinates (PRD Section 11.1).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All acceptance criteria the team approves for FR-76 pass.
- **SC-002**: 0 markers are placed at a report's own coordinates (FR-76).
- **SC-003**: 0% of map data contains fields beyond FR-67 (NFR-V8).
- **SC-004**: 0 actions require a dragging gesture (NFR-A11).

## Assumptions

- C-31 is built only after the MVP works; the City Reports list (C-13) is Must and stays available (D-134).
- The map service (OQ-16) and the forward address lookup (EXT-10, OQ-04) are chosen later.
