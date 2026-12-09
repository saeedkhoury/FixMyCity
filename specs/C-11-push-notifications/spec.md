# Feature Specification: C-11 Push notifications

**Feature Branch**: `docs/feature-C-11-push-notifications` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Draft — acceptance criteria pending (team); Could, not scheduled

**Input**: User description: "C-11 Push notifications on status changes, for FixMyCity (Could). Source of truth: PRD v1.2 FR-41. PRD v1.2 has no story or acceptance criteria for C-11."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-11-push-notifications/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Be notified of a status change (Priority: P1)

*No PRD story yet.* A Resident who allowed notifications is told when a report's status changes;
without permission the in-app markers work unchanged.

**Why this priority**: It is the whole of C-11.

**Independent Test**: [NEEDS CLARIFICATION: the team writes the story and Given/When/Then criteria for FR-41 when C-11 is scheduled; they must cover a notification on a status change with permission, unchanged markers without it, and the permission asked in context]

**Acceptance Scenarios**: none in PRD v1.2 — to be written and approved by the team.

---

### Edge Cases

- Permission refused: only the in-app markers (FR-41, FR-36).
- The Resident's own Withdraw adds no marker (D-142); whether it notifies is decided by the team when scheduling.

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.4 (owned by C-11).

- **FR-41**: A Resident who has allowed notifications receives a notification when the status of one of their reports changes. Without that permission, the in-app markers of FR-36 work unchanged.

**Referenced, owned by other features**: FR-36 (C-10), FR-46, FR-47, FR-49 to FR-51 (C-18), FR-48 (C-19), FR-61 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-V9, NFR-S7, NFR-A6.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All acceptance criteria the team approves for FR-41 pass.
- **SC-002**: With notification permission refused, 100% of the FR-36 marker tests still pass.

## Assumptions

- The notification permission is asked only if FR-41 is built, never at first launch (PRD Section 12).
- The notification service (EXT-9) is chosen when the feature is scheduled.
