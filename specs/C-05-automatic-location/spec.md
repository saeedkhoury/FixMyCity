# Feature Specification: C-05 Automatic location

**Feature Branch**: `docs/feature-C-05-automatic-location` (requirements only; implementation branch created at build time)

**Created**: 2026-12-06

**Status**: Draft

**Input**: User description: "C-05 Automatic location for FixMyCity — attach the device position when permission is granted. Source of truth: PRD v1.2 FR-14 and the owned acceptance criteria AC-07.2 and AC-07.5 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-05-automatic-location/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Attach my position automatically (Priority: P1)

*PRD US-07 (C-05 part).* With location access allowed, New Report obtains the device position,
shows that it was obtained and attaches it to the report; the public street or area is filled in.

**Why this priority**: Gives Operators a precise location without slowing the Resident (G-1, G-2).

**Independent Test**: Allow location access with a simulated position and open New Report; check
the "position obtained" state and the filled-in street or area.

**Acceptance Scenarios**:

1. **AC-07.5** — **Given** Location access is allowed and a position is obtained within 10 seconds, **When** The Resident opens New Report, **Then** The form shows that a position was obtained, and the public street or area is filled in (FR-14, FR-68)

---

### User Story 2 - Fall back when no position is found (Priority: P1)

*PRD US-07 (C-05 part).* If no position arrives within 10 seconds, manual entry is offered and
nothing else in the form changes.

**Why this priority**: Location must never block a report (PRD Section 12).

**Independent Test**: Allow location access with a simulated position that never arrives; after 10
seconds check that manual entry is offered and the other fields are unchanged.

**Acceptance Scenarios**:

1. **AC-07.2** — **Given** Location access is allowed, **When** No position is obtained within 10 seconds, **Then** Manual entry is offered; the rest of the form is unchanged

---

### Edge Cases

- Location access refused: manual entry is offered (FR-14; AC-07.1, owned by C-06).
- A position is obtained but judged wrong: the Resident enters the location manually (AC-07.3, owned by C-06).
- The address lookup returns no street or is unavailable: the Resident enters the street or area (FR-68, owned by C-13).
- Permission is asked the first time New Report needs a position, never at first launch (PRD Section 12).
- Coordinates never appear in City Reports (FR-67, NFR-V8).
- Real GPS is untested unless verified on a physical device (OQ-23).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.2 (owned by C-05).

- **FR-14**: When the Resident has allowed location access, the application obtains the device's current position, shows that a position was obtained, and attaches it to the report. If no position is obtained within 10 seconds, or access is refused, the application offers manual location entry.

**Referenced, owned by other features**: FR-15 (C-06), FR-17 (C-03), FR-68 (C-13), FR-21 (C-07, Should), FR-22 (C-12, Should), FR-76 (C-31, Should), FR-61 to FR-64 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-P4, NFR-S8, NFR-V8, NFR-V9, NFR-A5, NFR-A7, NFR-A8.

### Key Entities

- **Report**: coordinates when available and the location source (PRD Section 11.1); seen only by the owner and Operators.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Both owned acceptance criteria (AC-07.2, AC-07.5) pass.
- **SC-002**: When no position arrives within 10 seconds, manual entry is offered, in 100% of test runs (FR-14, AC-07.2). PRD v1.2 does not define when the 10 seconds start; tests start them when New Report requests the position.
- **SC-003**: 0% of City Reports data contains coordinates (FR-67, NFR-V8).

## Assumptions

- Tests use simulated positions on the emulator and simulator; physical-device checks depend on OQ-23.
- AC-07.5 depends on the address lookup (EXT-10), still open as OQ-04 (decision before stage I-3); until then it can be tested only with a simulated lookup.
- The address lookup that fills in the street or area is specified by C-13 (FR-68, EXT-10).
- The position is obtained only while New Report is open; background tracking is not part of PRD v1.2.
