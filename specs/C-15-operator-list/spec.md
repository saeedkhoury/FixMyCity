# Feature Specification: C-15 Operator report list

**Feature Branch**: `docs/feature-C-15-operator-list` (requirements); implemented on `feat/mvp-demo`, pull request #38 (Sprint 01)

**Created**: 2026-12-06

**Status**: Implemented with stated gaps in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Saeed Khoury

**Input**: User description: "C-15 Operator report list for FixMyCity. Source of truth: PRD v1.2 FR-43 and the owned acceptance criteria AC-15.1, AC-15.5 and AC-15.6 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-15-operator-list/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - See every submitted report (Priority: P1)

*PRD US-15 (C-15 part).* An Operator opens Operator Reports and sees the reports of all residents,
newest first, or an empty state, or a connection error with Retry.

**Why this priority**: The Operator's starting point for every action (G-3).

**Independent Test**: Seed reports from several Residents and open Operator Reports as an Operator;
repeat with no reports and with the connection off.

**Acceptance Scenarios**:

1. **AC-15.1** — **Given** Reports from several Residents exist, **When** An Operator opens Operator Reports, **Then** All of them are listed with category, status, submission date and location
2. **AC-15.5** — **Given** No reports exist, **When** The Operator opens Operator Reports, **Then** The screen says there are no reports
3. **AC-15.6** — **Given** The device has no connection, **When** The Operator opens or refreshes the list, **Then** A connection-error state with Retry is shown

---

### Edge Cases

- 500 reports: the first 20 appear within 3 seconds and the next 20 load at the end of the list (NFR-P8).
- Reports hidden from City Reports are still listed for Operators (FR-43, FR-70).
- A Resident or Guest requests the list by any means: refused where the data is held (FR-60, owned by C-29).
- An Operator's sign-in opens this screen (AC-02.2, owned by C-01).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.5 (owned by C-15).

- **FR-43**: Operator Reports lists the reports of all residents in one list, each with its category, current status, submission date and location, most recently submitted first (DP-03). When there are no reports, the screen says so.

**Referenced, owned by other features**: FR-44, FR-45 (C-17), FR-02 (C-01), FR-60 (C-29), FR-52 (C-16, Should), FR-54 (C-21, Should), FR-56 (C-23, Could), FR-61 to FR-64 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-P4, NFR-P8, NFR-R4, NFR-C1, NFR-S1, NFR-S2, NFR-V3, NFR-A1 to NFR-A13.

### Key Entities

- **Report** (read only): category, status, submission date and location of every report (PRD Section 11.1).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All three owned acceptance criteria pass.
- **SC-002**: The first 20 of 500 reports appear within 3 seconds of opening (NFR-P8).
- **SC-003**: 0 list requests from non-Operator accounts succeed in authorisation tests (FR-60; NFR-S1 through AC-19.1, since the list contains other residents' reports).

## Assumptions

- Order is fixed to newest first (DP-03); filters are C-16 (Should).
- NFR-P8 is provisional and confirmed by timed runs with seeded data.
