# Feature Specification: C-14 Self-service account deletion

**Feature Branch**: `docs/feature-C-14-self-service-deletion` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Draft

**Input**: User description: "C-14 Self-service account deletion in Settings with the effects of FR-74, for FixMyCity (Should). Source of truth: PRD v1.2 FR-75 and the owned acceptance criteria AC-29.1 to AC-29.3 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-14-self-service-deletion/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Delete my account myself (Priority: P1)

*PRD US-29.* A signed-in Resident deletes their account in Settings after confirming and entering
the password; the effects are those of FR-74.

**Why this priority**: It is the whole of C-14.

**Independent Test**: Delete an account with the correct password; try a wrong password and Cancel;
delete an account that has a report In Progress and check the Operator view and City Reports.

**Acceptance Scenarios**:

1. **AC-29.1** — **Given** A signed-in Resident is in Settings, **When** They choose Delete account, confirm and enter their password, **Then** The account is deleted with the effects of FR-74, and Home opens as for a Guest
2. **AC-29.2** — **Given** A signed-in Resident chose Delete account, **When** They enter a wrong password, or cancel, **Then** Nothing is deleted; with a wrong password a message next to the field says so
3. **AC-29.3** — **Given** The Resident has a report In Progress, **When** They delete their account, **Then** The report stays with Operators as "Deleted account" with its history, and stays in City Reports (FR-74)

---

### Edge Cases

- The email address can later be used for a new account, which does not see the earlier reports (FR-74 (3), owned by C-01).
- History entries keep their action, values and time with the actor shown as "Resident (deleted account)" (FR-74 (2)).
- Deletion on request through the privacy contact remains available (FR-71, FR-74, owned by C-01).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.1 (owned by C-14).

- **FR-75**: A signed-in Resident can delete their own account in Settings, after confirming and entering their password. The effects are those of FR-74, and the application then returns to Home as a Guest.

**Referenced, owned by other features**: FR-74, FR-71, FR-03 (C-01), FR-65 (C-13), FR-60 (C-29).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-V7, NFR-V9, NFR-S7, NFR-A8, NFR-A10.

### Key Entities

- **Account credentials**: sign-in and email address deleted at once (FR-74 (1)).
- **User Profile**: display name deleted at once; the profile stays only as an anonymous marker with the time of deletion, so that reports and history keep a valid owner and actor (PRD Section 11.2).
- **Report, Report Photo, Report History Entry**: kept until their retention ends, shown as "Deleted account" (FR-74 (2), DP-14).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All three owned acceptance criteria pass.
- **SC-002**: 0 deletions succeed without the correct password (FR-75).
- **SC-003**: After deletion, 0 traces remain of the account's sign-in, email address or display name (FR-74 (1)).

## Assumptions

- How completion is confirmed to the Resident is open (OQ-15); after deletion, Home opens as for a Guest (FR-75).
- The effects of deletion are defined once, in FR-74 (C-01), and reused here.
