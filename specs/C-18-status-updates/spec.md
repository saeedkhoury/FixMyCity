# Feature Specification: C-18 Operator status updates

**Feature Branch**: `docs/feature-C-18-status-updates` (requirements); implemented on `feat/mvp-demo`, pull request #38 (Sprint 01)

**Created**: 2026-12-06

**Status**: Implemented with stated gaps in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Saeed Khoury

**Input**: User description: "C-18 Operator status updates with optional notes for FixMyCity. Source of truth: PRD v1.2 FR-46, FR-47, FR-49, FR-50, FR-51 and the owned acceptance criteria AC-16.1 to AC-16.4, AC-17.3, AC-18.1 to AC-18.4 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-18-status-updates/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Move a report through its statuses (Priority: P1)

*PRD US-16 (C-18 part).* An Operator chooses an allowed next status, optionally adds a note, and
saves; the owner sees the new status, the note and an "Updated" marker.

**Why this priority**: This is how follow-up becomes visible (G-3).

**Independent Test**: Move a Submitted report to In Review, then to In Progress with a note; try a
501st note character; try Submitted to Resolved directly.

**Acceptance Scenarios**:

1. **AC-16.1** — **Given** A report has the status Submitted, **When** The Operator chooses In Review and saves, **Then** The status is In Review; the history has a new entry with the Operator as actor, Submitted as previous and In Review as new status, and the date and time; the owner sees In Review with an "Updated" marker
2. **AC-16.2** — **Given** A report is In Review, **When** The Operator chooses In Progress, adds a note of up to 500 characters and saves, **Then** The owner sees the note in the history
3. **AC-16.3** — **Given** The Operator is writing a note, **When** They type a 501st character, **Then** The character is not accepted
4. **AC-16.4** — **Given** A report has the status Submitted, **When** The Operator opens Update Status, **Then** Only In Review is offered; a request to move it directly to Resolved is refused and nothing is saved

---

### User Story 2 - Final statuses stay final (Priority: P1)

*PRD US-17 (C-18 part), FR-49.* A report that is Resolved, Rejected, Duplicate or Withdrawn offers
no further status change.

**Why this priority**: The Resident must be able to trust a final decision.

**Independent Test**: Open a Rejected report as an Operator.

**Acceptance Scenarios**:

1. **AC-17.3** — **Given** A report is Rejected, **When** The Operator opens it, **Then** No status change is offered

---

### User Story 3 - Not overwrite another Operator's change (Priority: P1)

*PRD US-18.* When a report changed since the Operator opened it, their save is refused and the
current state is shown; changes on different reports never interfere.

**Why this priority**: Two people must never record conflicting steps (FR-50).

**Independent Test**: Open the same report in two Operator sessions and save in both; repeat with a
final status; open different reports in two sessions and save both.

**Acceptance Scenarios**:

1. **AC-18.1** — **Given** Two Operators have the same Submitted report open, and the first saves In Review, **When** The second saves a status change, **Then** The second change is refused; the Operator is told the report has changed and sees its current state
2. **AC-18.2** — **Given** A report was Resolved by one Operator while another had it open as In Progress, **When** The other tries to save Rejected, **Then** The change is refused and the status stays Resolved
3. **AC-18.3** — **Given** Two Operators have different reports open, **When** Each saves an allowed status change, **Then** Both changes are saved, each with its own history entry
4. **AC-18.4** — **Given** An Operator's change was refused because the report had changed, **When** They review the current state and save an allowed change, **Then** The new change is saved; the earlier change by the other Operator is unchanged

---

### Edge Cases

- A note without a status change cannot be saved (FR-47).
- The save fails part-way: neither status nor history changes (AC-16.5, owned by C-29).
- An Operator's request to delete a report or change its photos or description is refused (FR-51; AC-19.4, owned by C-29).
- A Resident's status-change request (other than Withdraw, Should) is refused (AC-19.2, owned by C-29).
- Rejected requires a reason (FR-48, owned by C-19).
- Duplicate and Withdrawn exist only when C-22 and C-09 (Should) are built.

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.5 (owned by C-18).

- **FR-46**: An Operator can change a report's status only along these transitions: Submitted to In Review; In Review to In Progress, Resolved or Rejected; In Progress to Resolved or Rejected. Any other change is refused. (In Review to Duplicate is added by FR-55.)
- **FR-47**: With a status change the Operator can add a note of at most 500 characters, which the report's owner sees in the history. A note cannot be added without a status change.
- **FR-49**: A report whose status is Resolved, Rejected, Duplicate or Withdrawn cannot be moved to any other status.
- **FR-50**: If a report has changed since the Operator opened it, the Operator's status change is refused; the Operator is told that the report has changed and is shown its current state before trying again. An earlier change is never overwritten.
- **FR-51**: An Operator cannot delete a report and cannot change a report's photos or description.

**Referenced, owned by other features**: FR-48 (C-19), FR-58 to FR-60 (C-29), FR-36 (C-10), FR-44 (C-17), FR-40 (C-09, Should), FR-55 (C-22, Should), FR-61 to FR-64 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-P4, NFR-P5, NFR-R2, NFR-R4, NFR-S1, NFR-S8, NFR-A6, NFR-A7, NFR-A8, NFR-A10.

### Key Entities

- **Report**: status (PRD Section 11.1; lifecycle DG-03).
- **Report History Entry**: actor, previous and new status, note, date and time, saved together with the status (FR-58).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All nine owned acceptance criteria pass.
- **SC-002**: 100% of Operator status changes appear in the history and to the owner with date and time (G-3).
- **SC-003**: 0 disallowed transitions are saved, including by direct requests (FR-46, FR-49, FR-60, NFR-S8).
- **SC-004**: 0 concurrent changes overwrite an earlier change (FR-50).

## Assumptions

- Atomic saving of status and history is specified by C-29 (FR-58, NFR-R2).
- Operator accounts are provided by the team; Operators are simulated (FR-71).
