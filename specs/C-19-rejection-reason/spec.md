# Feature Specification: C-19 Rejection with a reason

**Feature Branch**: `docs/feature-C-19-rejection-reason` (requirements); implemented on `feat/mvp-demo`, pull request #38 (Sprint 01)

**Created**: 2026-12-06

**Status**: Implemented in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Saeed Khoury

**Input**: User description: "C-19 Rejection with a mandatory reason for FixMyCity. Source of truth: PRD v1.2 FR-48 and the owned acceptance criteria AC-17.1 and AC-17.2 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-19-rejection-reason/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Reject a report with a reason (Priority: P1)

*PRD US-17 (C-19 part).* An Operator who rejects a report must give a reason, and the owner reads it
in the history.

**Why this priority**: Rejected is final (FR-49); the reason is the Resident's only explanation.

**Independent Test**: Reject an In Review report with a reason and open it as the owner; try to
reject with an empty reason and with only spaces.

**Acceptance Scenarios**:

1. **AC-17.1** — **Given** A report is In Review, **When** The Operator chooses Rejected, enters a reason and saves, **Then** The status is Rejected; the owner sees the reason in the history
2. **AC-17.2** — **Given** The Operator chose Rejected, **When** The reason is empty or contains only spaces, **Then** The change is refused with a message next to the reason field

---

### Edge Cases

- A reason over 500 characters is outside FR-48 and refused where the data is held (NFR-S8).
- After Rejected, no further status change is offered (AC-17.3, owned by C-18).
- Rejection reasons are never shown in City Reports or returned without an account (FR-67; AC-19.6, AC-19.8, owned by C-29).
- A direct request to reject without a reason is refused where the data is held (NFR-S8).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.5 (owned by C-19).

- **FR-48**: Changing a status to Rejected requires a reason of 1 to 500 characters that does not consist only of spaces. The report's owner sees the reason in the history.

**Referenced, owned by other features**: FR-46, FR-49 (C-18), FR-58 (C-29), FR-35 (C-08), FR-67 (C-13), FR-55 (C-22, Should), FR-61 to FR-64 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-S8, NFR-V8, NFR-A5, NFR-A8.

### Key Entities

- **Report History Entry**: holds the reason with the Rejected status change (FR-58).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Both owned acceptance criteria pass.
- **SC-002**: 100% of rejected reports carry a reason visible to their owner.
- **SC-003**: 0 rejections without a valid reason are saved, including by direct requests (NFR-S8).

## Assumptions

- The reason is free text; predefined reason lists are not part of PRD v1.2.
