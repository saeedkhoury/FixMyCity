# Feature Specification: C-29 History and authorisation

**Feature Branch**: `docs/feature-C-29-history-authorisation` (requirements); implemented on `feat/mvp-demo`, pull request #38 (Sprint 01)

**Created**: 2026-12-06

**Status**: Implemented with stated gaps in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Saeed Khoury

**Input**: User description: "C-29 History of status changes and Operator actions, with authorisation where the data is held, for FixMyCity. Source of truth: PRD v1.2 FR-58 to FR-60 and the owned acceptance criteria AC-16.5 and AC-19.1 to AC-19.9 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-29-history-authorisation/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Keep every account within its permissions (Priority: P1)

*PRD US-19.* Every read or change is checked where the data is held, whatever screen or tool sends
it; a Resident's own report returns all its details.

**Why this priority**: Privacy of reports and correct roles are preconditions for the whole product
(Constitution principle 4; NFR-S1).

**Independent Test**: Send each forbidden request directly to the data service as a Resident, an
Operator and without an account; inspect City Reports data; open an own report as a Resident.

**Acceptance Scenarios**:

1. **AC-19.1** — **Given** A signed-in Resident, **When** Their account requests another Resident's report beyond the public fields of FR-67 and the limited fields of FR-22 and FR-55 (photos, exact location, history, notes or name), by any means, **Then** The request is refused and none of those data is returned
2. **AC-19.2** — **Given** A signed-in Resident, **When** Their account requests a status change on any report, other than withdrawing their own Submitted report (FR-40, Should), by any means, **Then** The request is refused; status and history are unchanged
3. **AC-19.3** — **Given** Any signed-in user, **When** Their account requests a change of its own role, **Then** The request is refused
4. **AC-19.4** — **Given** A signed-in Operator, **When** Their account requests deletion of a report or a history entry, or a change to a photo or description, **Then** The request is refused
5. **AC-19.5** — **Given** No user is signed in, **When** A report photo is requested, **Then** The request is refused
6. **AC-19.6** — **Given** No user is signed in, **When** A report's photos, exact location, history, Operator notes or reporter's name is requested, by any means, **Then** The request is refused and no data is returned
7. **AC-19.7** — **Given** No user is signed in, **When** A report is created or a status is changed, by any means, **Then** The request is refused and nothing is stored
8. **AC-19.8** — **Given** Any user, signed in or not, **When** The data returned for City Reports is inspected in a test, **Then** It contains only the fields listed in FR-67
9. **AC-19.9** — **Given** A signed-in Resident, **When** They open one of their own reports, **Then** Its photos, location, description, status and complete history are returned (FR-35)

---

### User Story 2 - Never save a change without its history (Priority: P1)

*PRD US-16 (C-29 part).* A status change and its history entry are saved together or not at all.

**Why this priority**: A history that can disagree with the status breaks follow-up (G-3, NFR-R2).

**Independent Test**: Force a failure between saving the status and saving the history entry.

**Acceptance Scenarios**:

1. **AC-16.5** — **Given** The save fails part-way, **When** The Operator saves a status change, **Then** Neither the status nor the history changes; an error with Retry is shown

---

### Edge Cases

- History entries cannot be edited or deleted by any user, including Operators (FR-59; deletion covered by AC-19.4).
- Hiding and showing a report create history entries (FR-58, FR-70; AC-27.1, AC-27.3, owned by C-13).
- Changes under FR-39, FR-40, FR-53 and FR-55 create entries once those Should-have features are built.
- History entries of a deleted account keep their action, values and time, with the actor shown as "Resident (deleted account)", until the report's retention ends (FR-74 (2), DP-14).
- Hiding a control in the interface is never the only protection (PRD Section 10.1).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.6 (owned by C-29).

- **FR-58**: Every status change, and every change made under FR-39, FR-40, FR-53, FR-55 and FR-70, adds a history entry holding who made it (Resident or Operator), what changed, the previous and new values, any note or reason, and the date and time. A change and its history entry are saved together or not at all.
- **FR-59**: History entries cannot be edited or deleted by any user.
- **FR-60**: Every request to read or change data is checked at the place where the data is held: against the signed-in account's role and ownership, or, for a request without an account, against what FR-65 and FR-67 allow. A request the account is not permitted to make is refused, whichever screen or tool it comes from. A user cannot change their own role.

**Referenced, owned by other features**: FR-46, FR-47, FR-49 to FR-51 (C-18) and FR-48 (C-19), FR-70 and FR-67 (C-13), FR-38 (C-08), FR-05 (C-01), FR-39 and FR-40 (C-09, Should), FR-53 (C-20, Should), FR-55 (C-22, Should).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-R2, NFR-S1, NFR-S2, NFR-S5, NFR-S7, NFR-S8, NFR-V3, NFR-V7, NFR-V8, NFR-Q2.

### Key Entities

- **Report History Entry**: actor, action, previous and new values, note or reason, date and time; immutable (FR-58, FR-59).
- **User Profile**: role, checked on every request and never changed by its own user (FR-60).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All ten owned acceptance criteria pass.
- **SC-002**: 100% of the forbidden requests in AC-19.1 to AC-19.7, AC-27.4 and AC-28.4 are refused where the data is held (NFR-S1).
- **SC-003**: 0 status changes are saved without their history entry, or the reverse, under forced failure (NFR-R2).
- **SC-004**: 100% of data returned for City Reports contains only the FR-67 fields (AC-19.8, NFR-V8).

## Assumptions

- The backend decision (D-135, ADR-0001) is applied in the technical plan; these requirements stay technology-neutral.
- Operator accounts are provided by the team (NFR-S2).
