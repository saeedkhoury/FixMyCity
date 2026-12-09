# Feature Specification: C-21 Operator priority

**Feature Branch**: `docs/feature-C-21-operator-priority` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Draft

**Input**: User description: "C-21 Operator priority, for FixMyCity (Should). Source of truth: PRD v1.2 FR-54 and the owned acceptance criterion AC-22.2 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-21-operator-priority/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Set a report's priority (Priority: P1)

*PRD US-22 (C-21 part).* An Operator sets Low, Medium or High on an In Review or In Progress report;
Residents never see it.

**Why this priority**: It is the whole of C-21.

**Independent Test**: Set High on an In Progress report; view it as an Operator and as its owner;
inspect the owner's and City Reports data.

**Acceptance Scenarios**:

1. **AC-22.2** — **Given** A report is In Progress, **When** The Operator sets the priority to High, **Then** Operators see High; the owner sees no priority

---

### Edge Cases

- Unset by default (FR-54).
- History entry for a priority change: [NEEDS CLARIFICATION: FR-58 does not list FR-54, so PRD v1.2 does not say whether setting or changing a priority adds a history entry]
- Changing or clearing a priority once set: [NEEDS CLARIFICATION: FR-54 says only that the priority is unset by default]
- Not offered on a Submitted report; a request is refused (AC-22.3, owned by C-20).
- An AI-suggested priority is shown separately and the report's own priority stays unset until an Operator sets it (AC-28.1, owned by C-27).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.5 (owned by C-21).

- **FR-54**: An Operator can set a priority of Low, Medium or High on a report that is In Review or In Progress. The priority is unset by default and is never shown to Residents.

**Referenced, owned by other features**: FR-73 (C-27), FR-52 (C-16), FR-53 (C-20), FR-58 and FR-60 (C-29), FR-67 (C-13).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-V3, NFR-V8, NFR-A5, NFR-A7.

### Key Entities

- **Report**: the Operator's priority (Low, Medium, High or unset), seen only by Operators.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: AC-22.2 passes.
- **SC-002**: 0% of Resident, Guest or City Reports data contains the priority (FR-54, FR-67).

## Assumptions

- The MVP demonstration ranks problems by an automatic priority from duplicate counts; that differs from FR-54 and is an open team decision. This spec follows FR-54.
