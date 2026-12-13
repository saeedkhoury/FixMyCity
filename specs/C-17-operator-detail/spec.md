# Feature Specification: C-17 Operator report detail

**Feature Branch**: `docs/feature-C-17-operator-detail` (requirements); implemented on `feat/mvp-demo`, pull request #38 (Sprint 01)

**Created**: 2026-12-06

**Status**: Implemented with stated gaps in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Saeed Khoury

**Input**: User description: "C-17 Operator report detail for FixMyCity. Source of truth: PRD v1.2 FR-44, FR-45 and the owned acceptance criteria AC-15.2, AC-15.3 and AC-15.4 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-17-operator-detail/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - See a report's full details without personal data (Priority: P1)

*PRD US-15 (C-17 part).* An Operator opens a report and sees its photos, category (with "AI
Suggested" when it came from an accepted suggestion), location, description, the reporter's display
name only, status and history.

**Why this priority**: The Operator needs the whole report to decide what to do (G-3), and must not
receive account details (NFR-V3).

**Independent Test**: Open, as an Operator, a report with a manually chosen category and one whose
category came from an accepted AI suggestion; inspect the screen and the returned data for any email
address.

**Acceptance Scenarios**:

1. **AC-15.2** — **Given** A report exists, **When** The Operator opens it, **Then** Photos, category, location, description, the reporter's display name, status and history are shown; the reporter's email address and other account details are not shown, and the description appears as the Resident wrote it (FR-44)
2. **AC-15.4** — **Given** A report's category came from an accepted AI suggestion, **When** The Operator opens it, **Then** "AI Suggested" and the suggested category are shown

---

### User Story 2 - Viewing changes nothing (Priority: P1)

*PRD US-15 (C-17 part), FR-45.* Opening and leaving a report leaves its status, history and the
owner's rights unchanged.

**Why this priority**: A read must never look like an action to the Resident or in the history.

**Independent Test**: Open a Submitted report as an Operator and go back without acting; check the
status and history.

**Acceptance Scenarios**:

1. **AC-15.3** — **Given** A report has the status Submitted, **When** The Operator opens it and goes back without acting, **Then** The status is still Submitted and the history has no new entry

---

### Edge Cases

- A typed-only location is shown as text without coordinates (AC-07.4, owned by C-06).
- A suggestion shown but not accepted: what the AI suggested is still visible (FR-44, FR-32).
- The owner deleted their account: the report shows "Deleted account" (DP-14, owned by C-01).
- No connection: connection-error state with Retry (NFR-C1).
- While the report is still Submitted, the owner can still edit or withdraw it after the Operator viewed it (FR-45; C-09, Should).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.5 (owned by C-17).

- **FR-44**: An Operator can open any report and see its photos, category, whether the category came from an accepted AI suggestion ("AI Suggested") and what the AI suggested, its location (the text, and coordinates when available), description, the reporter's display name, current status and complete history. The Resident's email address and other account details are never shown; the description and photos are shown as the Resident provided them (FR-69).
- **FR-45**: Opening or viewing a report changes neither its status nor what its owner may do with it.

**Referenced, owned by other features**: FR-43 (C-15), FR-46, FR-47, FR-49 to FR-51 (C-18), FR-48 (C-19), FR-70 (C-13), FR-26 and FR-32 (C-24), FR-58 and FR-60 (C-29), FR-53 (C-20, Should), FR-54 (C-21, Should), FR-55 (C-22, Should), FR-73 (C-27, Should), FR-61 to FR-64 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-P4, NFR-R4, NFR-C1, NFR-S1, NFR-S5, NFR-V3, NFR-A5, NFR-A7, NFR-A9.

### Key Entities

- **Report**, **Report Photo**, **Report History Entry** (read only) and the reporter's **display name** from the User Profile (PRD Section 11.1).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All three owned acceptance criteria pass.
- **SC-002**: 0% of screens and returned data for Operators contain a Resident's email address or other account detail beyond the display name (NFR-V3).
- **SC-003**: 0 status changes or history entries result from opening or viewing a report (FR-45).

## Assumptions

- The actions on SCR-13 (Update status, hide, Should-have actions) are specified by their own features.
- The AI suggestion and its outcome are recorded by C-24 (FR-32); C-17 only displays them.
