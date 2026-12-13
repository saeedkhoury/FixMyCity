# Feature Specification: C-02 Profile

**Feature Branch**: `docs/feature-C-02-profile` (requirements); implemented on `feat/mvp-demo`, pull request #38 (Sprint 01)

**Created**: 2026-12-03

**Status**: Implemented with stated gaps in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Fdl Abo Shaheen

**Input**: User description: "C-02 Profile for FixMyCity — display name and language. Source of truth: PRD v1.2 FR-06 and the owned acceptance criteria AC-01.5 and AC-01.6 (D-137); FR-07 is owned by C-28 (D-138)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-02-profile/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Correct my display name (Priority: P1)

*PRD US-01 (C-02 part).* A signed-in user changes their display name in Settings; Operators then
see the new name on that user's reports.

**Why this priority**: The display name is the only account detail Operators see (NFR-V3); it must
be correctable for the reporting flow to stay accurate.

**Independent Test**: Sign in, open Settings, change the display name to a valid value and save;
open one of the user's reports as an Operator; then try an invalid value.

**Acceptance Scenarios**:

1. **AC-01.5** — **Given** A signed-in user is in Settings, **When** They change the display name to another name of 2 to 40 characters and save, **Then** The new name is stored; Operators see it on that user's reports
2. **AC-01.6** — **Given** A signed-in user is in Settings, **When** They enter a display name of one character, or only spaces, **Then** The change is refused with a message next to the field; the previous name stays

---

### User Story 2 - Keep my preferred language with my profile (Priority: P2)

*PRD Section 11.1 (User Profile: preferred language); behaviour owned by C-28 (FR-07, D-138).*
The signed-in user's language choice is part of their profile.

**Why this priority**: Supports C-28; the language behaviour itself is tested there.

**Independent Test**: Covered by AC-04.3 (owned by C-28): a signed-in user chooses Hebrew in
Settings and every screen changes immediately without signing out.

**Acceptance Scenarios** (owned by C-28, referenced here):

1. **AC-04.3** — choosing Hebrew in Settings while signed in applies to every screen at once and the user stays signed in.

---

### Edge Cases

- One character or only spaces: refused, previous name kept (AC-01.6).
- More than 40 characters: outside FR-06, refused where the data is held (NFR-S8).
- A save with no response for 15 seconds ends with an error and Retry (NFR-R4).
- Saving with no connection at all: [NEEDS CLARIFICATION: not stated for SCR-04 in PRD v1.2; NFR-R4 covers only a request without a response for 15 seconds]
- A name typed in Arabic or Hebrew is shown as typed in every interface language (FR-63).
- An Operator changes their own display name: allowed by FR-06 ("Both") and the permission matrix (D-140).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8 (owned by C-02).

- **FR-06**: A user can change their display name (2 to 40 characters, *provisional*).

**Referenced, owned by other features**: FR-07 (C-28, D-138), FR-08 (C-24), FR-03 and FR-71 (C-01), FR-60 (C-29), FR-63 (C-28), FR-75 (C-14, Should).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-P4, NFR-R4, NFR-S8, NFR-V3, NFR-A1 to NFR-A13; languages FR-61 to FR-64 (C-28).

### Key Entities

- **User Profile**: display name (2 to 40 characters, *provisional*) and preferred language (PRD Section 11.1). The display name is the only account detail shown to Operators (NFR-V3).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Both owned acceptance criteria (AC-01.5, AC-01.6) pass.
- **SC-002**: After a valid change, 100% of the user's reports opened by an Operator show the new display name (AC-01.5).
- **SC-003**: Every press of Save shows visible feedback within 300 milliseconds (NFR-P4).

## Assumptions

- FR-06 applies to Residents and Operators ("Both"), as does the permission matrix of PRD Section 4. The "(Resident only)" note in the SCR-04 screen list of PRD v1.2 does not restrict FR-06 (team decision D-140, 2026-12-03).
- The display-name length (2 to 40) is provisional until OQ-12 is answered; tests use these values.
- Changing the email address or password inside Settings is not part of PRD v1.2.
