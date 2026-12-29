# Feature Specification: C-09 Edit or withdraw

**Feature Branch**: `docs/feature-C-09-edit-withdraw` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Implemented 2026-12-29 (see the feature PRD, section Implementation)

**Input**: User description: "C-09 Edit or withdraw a report while it is Submitted, for FixMyCity (Should). Source of truth: PRD v1.2 FR-39, FR-40 and the owned acceptance criteria AC-20.1 to AC-20.4 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-09-edit-withdraw/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Edit or withdraw before review starts (Priority: P1)

*PRD US-20.* The owner edits or withdraws a Submitted report; each action is recorded; actions after
review started, or that clear a required field, are refused.

**Why this priority**: It is the whole of C-09.

**Independent Test**: Edit the description of a Submitted report; withdraw another after confirming;
move a report to In Review while the edit form is open and then save; clear the location and save.

**Acceptance Scenarios**:

1. **AC-20.1** — **Given** A Resident's report is Submitted, **When** They change the description and save, **Then** The report shows the new description; the history has an entry naming the description, with its previous and new values and the date and time
2. **AC-20.2** — **Given** A Resident's report is Submitted, **When** They choose Withdraw and confirm, **Then** The status is Withdrawn; the report is read-only for its owner and for Operators
3. **AC-20.3** — **Given** An Operator moved the report to In Review while the Resident had the edit form open, **When** The Resident saves or withdraws, **Then** The action is refused with a message and the current report is shown
4. **AC-20.4** — **Given** A Resident edits a Submitted report, **When** They clear the location or the street or area and save, **Then** The edit is refused with a message next to the field; the report keeps its previous values (FR-17, FR-39)

---

### Edge Cases

- Withdrawn is final and the report leaves City Reports (FR-49, FR-67).
- The owner's own Withdraw adds no "Updated" marker (D-142, owned by C-10).
- Replacing the first photo of a Submitted report clears a pending priority suggestion for the old photo (AC-28.6, owned by C-27).
- A photo that the owner replaces or removes is deleted; the history only says that the photos changed (D-171, answers OQ-18 for C-09).
- When an edit turns a report into another problem, reports that were joined to it, or that it had joined, are separated from it (D-172).
- Editing starts no AI analysis and no duplicate question (D-172).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.4 (owned by C-09).

- **FR-39**: While a report's status is Submitted, its owner can edit its photos, category, location and description. Each edit adds a history entry with its date and time, the fields changed and, for category, location and description, the previous and new values. An edit attempted after the status has changed is refused with a message, and the current report is shown.
- **FR-40**: While a report's status is Submitted, its owner can withdraw it after confirming. The status becomes Withdrawn, with a history entry. A withdrawal attempted after the status has changed is refused with a message, and the current report is shown.

**Referenced, owned by other features**: FR-17 (C-03), FR-10 to FR-12 (C-04), FR-58 (C-29), FR-49 (C-18), FR-67 (C-13), FR-36 (C-10), FR-73 (C-27).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-S1, NFR-S8, NFR-V1, NFR-V8, NFR-R4, NFR-A8, NFR-A10.

### Key Entities

- **Report**: editable fields while Submitted; status Withdrawn.
- **Report History Entry**: one per edit and per withdrawal (FR-58).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All four owned acceptance criteria pass.
- **SC-002**: 0 edits or withdrawals are saved after the status has changed (FR-39, FR-40).
- **SC-003**: 100% of edits and withdrawals appear in the history with date and time (FR-58).

## Assumptions

- Withdraw requires a confirmation step (DP-09).
