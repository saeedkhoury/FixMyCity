# Feature Specification: C-23 Operator summary counts

**Feature Branch**: `docs/feature-C-23-summary-counts` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Draft — acceptance criteria pending (team); Could, not scheduled

**Input**: User description: "C-23 Operator summary counts, for FixMyCity (Could). Source of truth: PRD v1.2 FR-56. PRD v1.2 has no story or acceptance criteria for C-23."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-23-summary-counts/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - See the workload at a glance (Priority: P1)

*No PRD story yet.* An Operator views the number of reports by status and by category.

**Why this priority**: It is the whole of C-23.

**Independent Test**: [NEEDS CLARIFICATION: the team writes the story and Given/When/Then criteria for FR-56 when C-23 is scheduled, including which reports are counted (hidden, withdrawn, duplicate) and the empty state]

**Acceptance Scenarios**: none in PRD v1.2 — to be written and approved by the team.

---

### Edge Cases

- Only Operators can view the counts (FR-60, owned by C-29).
- No connection: connection-error state with Retry (NFR-C1).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.5 (owned by C-23).

- **FR-56**: An Operator can view the number of reports by status and by category.

**Referenced, owned by other features**: FR-43 (C-15), FR-13 (C-03), FR-46 (C-18), FR-60 (C-29), FR-61 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-C1, NFR-A5, NFR-A7.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All acceptance criteria the team approves for FR-56 pass.
- **SC-002**: In tests with seeded data, 100% of counts equal the reports they describe, once the team has defined which reports are counted (hidden, withdrawn, duplicate) and whether counts follow the Operator list's filters (C-16).

## Assumptions

- SCR-16 is reached from Operator Reports (PRD Section 10.1).
