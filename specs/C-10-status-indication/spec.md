# Feature Specification: C-10 Status indication

**Feature Branch**: `docs/feature-C-10-status-indication` (requirements); implemented on `feat/mvp-demo`, pull request #38 (Sprint 01)

**Created**: 2026-12-06

**Status**: Implemented with stated gaps in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Fdl Abo Shaheen

**Input**: User description: "C-10 In-app indication of status changes for FixMyCity. Source of truth: PRD v1.2 FR-36 and the owned acceptance criterion AC-14.3 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-10-status-indication/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Notice which reports changed (Priority: P1)

*PRD US-14 (C-10 part).* Reports whose status changed since the Resident last opened them carry
"Updated", the My Reports navigation item shows how many, and opening a report clears its marker.

**Why this priority**: Without push notifications (C-11, Could) this is how a Resident notices that
an Operator acted (G-3).

**Independent Test**: As an Operator, change the status of two of a Resident's reports; as the
Resident, open My Reports, check both markers and the count of 2, open one report, and check the
count is 1.

**Acceptance Scenarios**:

1. **AC-14.3** — **Given** An Operator changed a report's status after the Resident last opened it, **When** The Resident opens My Reports, **Then** The report shows "Updated" and the My Reports item shows the count; opening the report removes the marker and lowers the count by one

---

### Edge Cases

- Several status changes before the report is opened: one marker, counted once (FR-36 counts reports).
- No connection: no marker or count is presented as current (NFR-C1).
- Notifications refused or not built: markers work unchanged (FR-41, owned by C-11, Could).
- After an Operator saves In Review, the owner sees an "Updated" marker (AC-16.1, owned by C-18).
- Changes other than a status change do not create a marker (FR-36 names status changes only).
- The Resident's own Withdraw (C-09, Should) creates no marker; only Operator status changes do (D-142).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.4 (owned by C-10).

- **FR-36**: A report whose status has changed since the Resident last opened it carries an "Updated" marker in My Reports, and the My Reports navigation item shows the number of such reports. Opening a report removes its marker.

**Referenced, owned by other features**: FR-34, FR-35, FR-37 (C-08), FR-46, FR-47, FR-49 to FR-51 (C-18), FR-48 (C-19), FR-58 (C-29), FR-41 (C-11, Could), FR-61 to FR-64 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-P5, NFR-C1, NFR-A5, NFR-A6, NFR-A7.

### Key Entities

- **Report**: when the owner last viewed it (PRD Section 11.1), compared with the time of the latest status change.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: AC-14.3 passes.
- **SC-002**: 100% of Operator status changes are marked for the owner until the owner opens the report.
- **SC-003**: The latest status is visible within 5 seconds of opening or refreshing My Reports after a change (NFR-P5); the marker and count, which derive from that status, are checked in the same timed runs.

## Assumptions

- The marker reflects status changes made by Operators only (AC-14.3). A Resident's own Withdraw (C-09, Should) creates no marker (team decision D-142, 2026-12-07).
- The last-viewed time is stored with the report, so the marker state is the same on every device (PRD Section 11.1).
