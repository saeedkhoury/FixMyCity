# Feature Specification: C-30 Offline drafts

**Feature Branch**: `docs/feature-C-30-offline-drafts` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Draft — acceptance criteria pending (team); requires revising NFR-C4 and NFR-V6; Could, not scheduled

**Input**: User description: "C-30 Offline drafts, sent when a connection returns, for FixMyCity (Could). Source of truth: PRD v1.2 FR-42. PRD v1.2 has no story or acceptance criteria for C-30, and NFR-C4 and NFR-V6 exclude offline reporting in this version."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-30-offline-drafts/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Save a report now, send it later (Priority: P1)

*No PRD story yet.* A Resident saves an unfinished report on the device and submits it when a
connection is available.

**Why this priority**: It is the whole of C-30.

**Independent Test**: [NEEDS CLARIFICATION: NFR-C4 and NFR-V6 must first be revised for the version that includes C-30, and the team writes the story and Given/When/Then criteria for FR-42 (saving on the device; submitting later under FR-17 to FR-20)]

**Acceptance Scenarios**: none in PRD v1.2 — to be written and approved by the team.

---

### Edge Cases

- A draft is submitted under the same rules as any report, creating exactly one report (FR-19, NFR-R3, owned by C-03).
- The sign-in session ended before sending, or a photo can no longer be read: handled as FR-72 and FR-12 describe; details are set with the criteria.

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.4 (owned by C-30).

- **FR-42**: A Resident can save an unfinished report on the device and submit it when a connection is available.

**Referenced, owned by other features**: FR-17 to FR-20 (C-03), FR-10 to FR-12 (C-04), FR-72 (C-01).

**Non-functional requirements that must change before C-30** (owned by X-01, D-139): NFR-C4 (no offline reporting in this version) and NFR-V6 (no report saved on the device in this version). Also relevant: NFR-V1, NFR-R3.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All acceptance criteria the team approves for FR-42 pass.
- **SC-002**: Each saved draft, once submitted, creates exactly one report (FR-19, NFR-R3).

## Assumptions

- C-30 is not part of this version: NFR-C4 and NFR-V6 apply until the team revises them and records the decision.
