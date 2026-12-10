# Feature Specification: C-16 Operator filtering

**Feature Branch**: `docs/feature-C-16-operator-filter` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Draft

**Input**: User description: "C-16 Operator filtering by status and category, for FixMyCity (Should). Source of truth: PRD v1.2 FR-52 and the owned acceptance criterion AC-22.4 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-16-operator-filter/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Filter the Operator list (Priority: P1)

*PRD US-22 (C-16 part).* An Operator filters Operator Reports by status and by category.

**Why this priority**: It is the whole of C-16.

**Independent Test**: Seed reports in several statuses and categories; filter by In Review, then by a
category.

**Acceptance Scenarios**:

1. **AC-22.4** — **Given** Reports exist in several statuses, **When** The Operator filters by In Review, **Then** Only In Review reports are listed

---

### Edge Cases

- Status and category filters together: [NEEDS CLARIFICATION: PRD v1.2 says "by status and by category" but not whether both apply at the same time]
- A filter that matches no report: [NEEDS CLARIFICATION: not stated in PRD v1.2; the empty state of FR-43 is the nearest existing behaviour]
- The filtered list keeps the newest-first order (FR-43, DP-03).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.5 (owned by C-16).

- **FR-52**: An Operator can filter the list by status and by category.

**Referenced, owned by other features**: FR-43 (C-15), FR-13 (C-03), FR-46 (C-18), FR-53 (C-20), FR-54 (C-21), FR-61 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-P8, NFR-A3, NFR-A5, NFR-A7.

### Key Entities

- **Report** (read only): status and category.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: AC-22.4 passes.
- **SC-002**: 0 reports outside the chosen filter appear in a filtered list (FR-52).

## Assumptions

- The filters apply to the Operator list of C-15 (SCR-12).
