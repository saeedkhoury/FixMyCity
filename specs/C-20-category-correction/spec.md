# Feature Specification: C-20 Category correction

**Feature Branch**: `docs/feature-C-20-category-correction` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Draft

**Input**: User description: "C-20 Operator correction of the category, for FixMyCity (Should). Source of truth: PRD v1.2 FR-53 and the owned acceptance criteria AC-22.1, AC-22.3 and AC-22.5 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-20-category-correction/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Correct a report's category (Priority: P1)

*PRD US-22 (C-20 part).* An Operator corrects the category of an In Review or In Progress report;
the history shows previous and new category; the submitted category stays recorded.

**Why this priority**: It is the whole of C-20.

**Independent Test**: Correct the category of an In Review report and open it as the owner; look for
the action on a Submitted report and send the request directly; choose the current category.

**Acceptance Scenarios**:

1. **AC-22.1** — **Given** A report is In Review, **When** The Operator corrects its category, **Then** The history records the previous and new category; the owner sees the correction in the history; the category the Resident submitted stays recorded
2. **AC-22.3** — **Given** A report is Submitted, **When** The Operator looks for the correction and priority actions, **Then** They are not offered, and a request for them is refused
3. **AC-22.5** — **Given** An Operator corrects the category of a report In Review, **When** They choose the category the report already has, **Then** The change is refused with a message; no history entry is added

---

### Edge Cases

- Final statuses offer no correction (FR-53 allows In Review and In Progress only).
- The AI evaluation uses the submitted category, which a correction never changes (FR-32, owned by C-24).
- AC-22.3 also verifies that the priority action (C-21) is not offered on Submitted reports.

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.5 (owned by C-20).

- **FR-53**: An Operator can correct the category of a report that is In Review or In Progress to another of the six values. The history records the previous and the new category; the owner sees the correction in the history; the category the Resident submitted stays recorded.

**Referenced, owned by other features**: FR-13 (C-03), FR-32 (C-24), FR-58 (C-29), FR-35 (C-08), FR-52 (C-16), FR-54 (C-21), FR-60 (C-29).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-S8, NFR-A8, NFR-A10.

### Key Entities

- **Report**: category (corrected) and category as submitted (unchanged).
- **Report History Entry**: previous and new category (FR-58).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All three owned acceptance criteria pass.
- **SC-002**: 100% of corrected reports keep the submitted category recorded (FR-53, FR-32).
- **SC-003**: 0 corrections are saved on Submitted or final reports, including direct requests (FR-53, FR-60).

## Assumptions

- The change and its history entry are saved together (FR-58).
