# Feature Specification: C-22 Link duplicate reports

**Feature Branch**: `docs/feature-C-22-link-duplicates` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Draft

**Input**: User description: "C-22 Link duplicate reports, for FixMyCity (Should). Source of truth: PRD v1.2 FR-55 and the owned acceptance criteria AC-30.1 to AC-30.3 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-22-link-duplicates/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Link a duplicate to the original (Priority: P1)

*PRD US-30.* An Operator moves an In Review report to Duplicate by selecting the original; both
reports keep their content and history; the duplicate's owner sees only the original's status and
category.

**Why this priority**: It is the whole of C-22.

**Independent Test**: Link an In Review report to an existing one and open it as its owner; try
without selecting a report; open Update Status on an In Progress report.

**Acceptance Scenarios**:

1. **AC-30.1** — **Given** A report is In Review, **When** The Operator chooses Duplicate and selects an existing report, **Then** The status is Duplicate; both reports keep their content and history; the owner sees the linked report's status and category only
2. **AC-30.2** — **Given** The Operator chose Duplicate, **When** No report is selected, **Then** The change is refused
3. **AC-30.3** — **Given** A report is In Progress, **When** The Operator opens Update Status, **Then** Duplicate is not offered, because it is reachable only from In Review (FR-55)

---

### Edge Cases

- Duplicate is final (FR-49, owned by C-18).
- Which reports may be selected, and whether chains are allowed, is open (OQ-17); it is decided before planning.
- Another resident's report is reachable only through the limited fields of FR-55 (AC-19.1, owned by C-29).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.5 (owned by C-22).

- **FR-55**: An Operator can move a report from In Review to Duplicate by selecting the existing report it duplicates; the change is refused if no report is selected. Both reports keep their owner, content and history. The owner of the duplicate sees the linked report's current status and category, and nothing about its owner. (Which reports may be selected: OQ-17.)

**Referenced, owned by other features**: FR-46, FR-49 (C-18), FR-58 (C-29), FR-38 (C-08), FR-22 (C-12), FR-57 (C-26, Could).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-V3, NFR-S1, NFR-R2, NFR-A10, NFR-A11.

### Key Entities

- **Report**: status Duplicate and the duplicate link; owner, content and history unchanged.
- **Report History Entry**: the link change (FR-58).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All three owned acceptance criteria pass.
- **SC-002**: 0 duplicate owners receive more than the original's status and category (FR-55).
- **SC-003**: 0 duplicates are saved without a selected original, including direct requests (FR-55).

## Assumptions

- The MVP demonstration (branch `feat/mvp-demo`) handles duplicates differently (Resident join, CRM link and unlink, reject as duplicate). That is an open team decision; this spec follows FR-55 until it is recorded.
