# Feature Specification: C-12 Possible-duplicate suggestions

**Feature Branch**: `docs/feature-C-12-duplicate-suggestions` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Draft

**Input**: User description: "C-12 Possible-duplicate suggestions while creating a report, for FixMyCity (Should). Source of truth: PRD v1.2 FR-22 and the owned acceptance criteria AC-21.1 to AC-21.3 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-12-duplicate-suggestions/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - See whether my issue was already reported (Priority: P1)

*PRD US-21.* Before submitting a report with coordinates, the Resident sees up to three nearby open
reports of the same category, with four public fields only, and can still submit.

**Why this priority**: It is the whole of C-12.

**Independent Test**: Seed an open report of the same category within 100 metres; submit a report
with coordinates; submit one with a typed location only; make the check fail and exceed 5 seconds.

**Acceptance Scenarios**:

1. **AC-21.1** — **Given** A matching report exists nearby and the new report has coordinates, **When** The Resident presses Submit, **Then** Possible Duplicates (SCR-09) shows category, status, street or area and date only; the Resident can still submit
2. **AC-21.2** — **Given** The new report has only a typed location, **When** The Resident presses Submit, **Then** No duplicate suggestions are shown
3. **AC-21.3** — **Given** The duplicate check fails or does not answer within 5 seconds, **When** The Resident presses Submit, **Then** Submission continues without suggestions; the check never blocks a report (FR-22)

---

### Edge Cases

- More than three matches: at most three are shown (FR-22).
- The Resident can always submit a new report (FR-22).
- A report hidden from City Reports (FR-70) as a possible duplicate: [NEEDS CLARIFICATION: not stated in PRD v1.2]
- Linking duplicates is an Operator action (FR-55, owned by C-22).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.2 (owned by C-12).

- **FR-22**: Before submission, for a report that has coordinates, the application shows up to three possible duplicates: reports of the same category within 100 metres whose status is Submitted, In Review or In Progress (*values proposed*, OQ-17). For each it shows only category, status, street or area and submission date, a subset of the City Reports fields (FR-67) without the description. If the check fails or gives no answer within 5 seconds (*provisional*), the report is submitted without suggestions. The Resident can still submit a new report.

**Referenced, owned by other features**: FR-14 (C-05), FR-15 (C-06), FR-67 (C-13), FR-38 (C-08), FR-55 (C-22), FR-57 (C-26, Could).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-V3, NFR-V8, NFR-R4, NFR-S1, NFR-A6, NFR-A10.

### Key Entities

- **Report** (other residents', read only): category, status, street or area, submission date.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All three owned acceptance criteria pass.
- **SC-002**: 0 reports are blocked by the duplicate check (AC-21.3).
- **SC-003**: 0% of suggestion data contains fields beyond category, status, street or area and submission date (FR-22).

## Assumptions

- The values 100 metres, the three open statuses and three suggestions are proposed (OQ-17); 5 seconds is provisional.
- The MVP demonstration (branch `feat/mvp-demo`) implements a different duplicate flow (same street text, descriptions shown, Resident joins a report). That deviation is an open team decision; this spec follows FR-22 until a decision is recorded.
