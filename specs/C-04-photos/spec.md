# Feature Specification: C-04 Photos

**Feature Branch**: `docs/feature-C-04-photos` (requirements); implemented on `feat/mvp-demo`, pull request #38 (Sprint 01)

**Created**: 2026-12-06

**Status**: Implemented with stated gaps in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Fdl Abo Shaheen

**Input**: User description: "C-04 Photos for FixMyCity — take photos with the camera or choose them from the photo library. Source of truth: PRD v1.2 FR-10 to FR-12 and the owned acceptance criteria AC-05.5 and AC-08.1 to AC-08.5 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-04-photos/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Add, view, remove and replace photos (Priority: P1)

*PRD US-05 (C-04 part) and AC-08.4.* A Resident takes a photo with the camera or chooses one from
the photo library, sees it in the form, and can remove or replace it.

**Why this priority**: A report cannot be submitted without at least one photo (FR-17); this is the
only way to provide one.

**Independent Test**: With camera access allowed, take a photo; check it appears as photo 1; remove
it and choose another from the library.

**Acceptance Scenarios**:

1. **AC-08.4** — **Given** Camera access is allowed, **When** The Resident takes a photo, **Then** It appears in the form as photo 1 and can be removed or replaced
2. **AC-05.5** — **Given** A photo is selected, **When** The Resident removes it and chooses another, **Then** The form shows the new photo only

---

### User Story 2 - Still add a photo when access is refused or a photo cannot be used (Priority: P1)

*PRD US-08.* A Resident who refused a permission, or whose file cannot be used, is told why and
what to do, and never loses a photo silently.

**Why this priority**: Without these fallbacks a refused permission or a bad file would block the
report with no explanation (FR-11, FR-12).

**Independent Test**: Refuse camera access and add from the library; refuse both sources and try to
submit; select an unreadable file alone and among three photos.

**Acceptance Scenarios**:

1. **AC-08.1** — **Given** The Resident has refused camera access, **When** They add a photo, **Then** Choosing from the photo library is available
2. **AC-08.2** — **Given** Neither the camera nor the photo library is available, **When** They try to add a photo or to submit, **Then** The form says a photo is required and how to allow access in the device settings; nothing is submitted
3. **AC-08.3** — **Given** A chosen file cannot be read as a photo, **When** It is selected, **Then** A message says the photo cannot be used and asks for another; photos already selected stay
4. **AC-08.5** — **Given** Of three selected photos, one cannot be read, **When** The Resident confirms the selection, **Then** The two readable photos are added; a message names the photo that could not be used; nothing is removed without the Resident being told (FR-12)

---

### Edge Cases

- The photo library is refused but the camera is allowed: the camera stays available (PRD Section 12).
- A photo that cannot be reduced to the NFR-P7 limit: the Resident is asked to choose another (FR-12); one that reaches the service above the limit is refused there (AC-05.6, owned by C-03).
- Three photos selected: a fourth cannot be added (FR-10; AC-05.3, owned by C-03).
- A photo containing location metadata: the metadata is absent from the stored photo and from any photo sent for AI analysis (NFR-V1).
- Permission is asked the first time a source is chosen, never at first launch (PRD Section 12).
- Camera behaviour that needs real hardware is listed as untested unless verified on a device (OQ-23).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.2 (owned by C-04).

- **FR-10**: A Resident can add each photo either by taking it with the device camera or by choosing it from the device's photo library, and can view, remove or replace the selected photos before submitting. A fourth photo cannot be added.
- **FR-11**: If camera access is refused, choosing from the photo library stays available. If neither source is available, the form states that a photo is required and how to allow access in the device settings, and the report cannot be submitted.
- **FR-12**: If a selected photo cannot be read, or cannot be reduced to the stored-photo limit (NFR-P7, *provisional*), the application says so and asks the Resident to choose another photo. No photo is removed from a report without the Resident being told.

**Referenced, owned by other features**: FR-09 and FR-17 (C-03), FR-24 (C-24), FR-35 (C-08), FR-44 (C-17), FR-39 (C-09, Should), FR-30 (C-24), FR-73 (C-27, Should), FR-60 (C-29), FR-61 to FR-64 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-P3, NFR-P4, NFR-P7, NFR-R4, NFR-S5, NFR-S8, NFR-V1, NFR-V6, NFR-A3, NFR-A5, NFR-A8, NFR-A11.

### Key Entities

- **Report Photo**: one to three photos per report, without embedded metadata, at most 1,600 pixels on the longest side and 2 MB (NFR-P7); visible only to the owner and Operators (PRD Section 11.1, NFR-S5).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All six owned acceptance criteria (AC-05.5, AC-08.1 to AC-08.5) pass.
- **SC-002**: 100% of stored photos contain no embedded metadata, including location (NFR-V1).
- **SC-003**: 100% of stored photos are within 1,600 pixels on the longest side and 2 MB (NFR-P7).
- **SC-004**: In 100% of test runs where a photo cannot be used, the Resident sees a message naming it and no other selected photo is lost (FR-12).

## Assumptions

- The NFR-P7 limits and the accepted photo formats are provisional until OQ-11 is answered; tests use the PRD values.
- Physical-device camera tests depend on OQ-23; the emulator and simulator are the confirmed test environments (PRD Section 12).
- Whether faces, number plates or similar details must be hidden before storage or analysis is open (OQ-09) and is decided before implementation; this spec adds no such rule.
- The photo-upload limits of NFR-R4 are open (OQ-13).
- Removing or replacing the first photo also clears its AI suggestion (FR-30, owned by C-24).
- Editing photos (cropping, filters, annotations) and video are not part of PRD v1.2.
