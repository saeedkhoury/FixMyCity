# Feature Specification: C-08 My Reports

**Feature Branch**: `docs/feature-C-08-my-reports` (requirements); implemented on `feat/mvp-demo`, pull request #38 (Sprint 01)

**Created**: 2026-12-06

**Status**: Implemented with stated gaps in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Fdl Abo Shaheen

**Input**: User description: "C-08 My Reports and Report Detail with timestamped history for FixMyCity. Source of truth: PRD v1.2 FR-34, FR-35, FR-37, FR-38 and the owned acceptance criteria AC-14.1, AC-14.2, AC-14.4, AC-14.5, AC-14.6 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-08-my-reports/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - See my own reports (Priority: P1)

*PRD US-14 (C-08 part).* A Resident opens My Reports and sees only their own reports, newest
first, or an empty state that offers New Report.

**Why this priority**: The entry point for following reports (G-3).

**Independent Test**: Seed reports for two Residents; sign in as one and open My Reports; sign in
as a Resident with no reports.

**Acceptance Scenarios**:

1. **AC-14.1** — **Given** A Resident has submitted reports, **When** They open My Reports, **Then** Only their own reports are listed, each with category, status and submission date, newest first
2. **AC-14.4** — **Given** A Resident has no reports, **When** They open My Reports, **Then** The screen says there are no reports yet and offers New Report

---

### User Story 2 - Read a report's full history (Priority: P1)

*PRD US-14 (C-08 part).* A Resident opens one report and sees the current status and every history
entry with date and time, notes and any rejection reason.

**Why this priority**: The history is what tells the Resident what happened without calling.

**Independent Test**: Make two Operator status changes on a report and open it as the owner; reject
another report with a reason and open it.

**Acceptance Scenarios**:

1. **AC-14.2** — **Given** A report has had two status changes, **When** The Resident opens it, **Then** Report Detail shows the current status and a history with three entries, each with date and time, and any note
2. **AC-14.6** — **Given** A report was rejected with a reason, **When** Its owner opens it, **Then** The status Rejected and the reason are shown in the history

---

### User Story 3 - Never show stale data as current (Priority: P2)

*PRD US-14 (C-08 part), FR-37, NFR-C1.* Without a connection the screen shows an error with Retry
instead of old data.

**Why this priority**: Showing an old status as current would mislead the Resident.

**Independent Test**: Turn the connection off and open or refresh My Reports.

**Acceptance Scenarios**:

1. **AC-14.5** — **Given** The device has no connection, **When** The Resident opens or refreshes My Reports, **Then** A connection-error state with Retry is shown; no stored data is presented as current

---

### Edge Cases

- An Operator changes the status while the screen is open: the stored status appears on the next opening or refresh (FR-37).
- A request for another resident's report, by any means, is refused where the data is held (FR-38; AC-19.1, owned by C-29).
- The "Updated" marker and count on the same list are specified by C-10 (AC-14.3).
- A note in another language is shown as written (FR-63, owned by C-28).
- Withdrawn and Duplicate appear only when C-09 and C-22 (Should) are built.
- A Guest opening My Reports sees a prompt to sign in or create an account (SCR-05, owned by C-13).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.4 (owned by C-08).

- **FR-34**: My Reports lists only the signed-in Resident's reports, each with its category, current status and submission date, most recently submitted first (DP-03). When there are no reports, the screen says so and offers New Report.
- **FR-35**: The Resident can open any of their reports and see its photos, category, location, description, current status and complete history, with the date and time of every entry and any Operator note or rejection reason.
- **FR-37**: Opening or refreshing My Reports or Report Detail shows the status currently stored for each report.
- **FR-38**: A Resident cannot view, change or receive any other resident's report through the application, except the public summary of FR-67 and the limited information in FR-22 and FR-55.

**Referenced, owned by other features**: FR-36 (C-10), FR-46, FR-47, FR-49 to FR-51 (C-18), FR-48 (C-19), FR-58 to FR-60 (C-29), FR-67 (C-13), FR-22 (C-12, Should), FR-39 and FR-40 (C-09, Should), FR-55 (C-22, Should), FR-61 to FR-64 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-P1, NFR-P4, NFR-P5, NFR-R4, NFR-C1, NFR-C3, NFR-S1, NFR-S5, NFR-V6, NFR-V7, NFR-A1 to NFR-A13.

### Key Entities

- **Report**: category, location, description, status, submission date, photos (PRD Section 11.1); the owner never sees the two priorities.
- **Report History Entry**: actor, action, previous and new values, note or reason, date and time (FR-58).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All five owned acceptance criteria pass.
- **SC-002**: 100% of Operator status changes appear in the owner's history with date and time (G-3).
- **SC-003**: My Reports shows an account's 20 reports within 3 seconds of signing in on the reference network (NFR-P1).
- **SC-004**: The latest status is visible within 5 seconds of opening or refreshing (NFR-P5).
- **SC-005**: 0 of the authorisation-test requests for another resident's report succeed (FR-38, NFR-S1).

## Assumptions

- In the Must scope, the Resident sees status changes on opening or refreshing; push notifications are C-11 (Could).
- The time targets NFR-P1 and NFR-P5 are provisional and confirmed by timed runs.
