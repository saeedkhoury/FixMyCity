# Feature Specification: C-03 Create a report

**Feature Branch**: `docs/feature-C-03-create-report` (requirements); implemented on `feat/mvp-demo`, pull request #38 (Sprint 01)

**Created**: 2026-12-06

**Status**: Implemented with stated gaps in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Fdl Abo Shaheen

**Input**: User description: "C-03 Create a report for FixMyCity — category, photo, location, optional description. Source of truth: PRD v1.2 FR-09, FR-13, FR-16 to FR-20 and the owned acceptance criteria AC-05.1 to AC-05.4, AC-05.6, AC-06.1, AC-06.2, AC-06.4, AC-06.5, AC-13.1 to AC-13.7 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-03-create-report/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Submit a complete report (Priority: P1)

*PRD US-05 (C-03 part).* A signed-in Resident fills in one short form — one to three photos, one of
six categories, a location and an optional description — submits it, and sees a confirmation.

**Why this priority**: This is the core value of the product (G-1, G-2); nothing else works without
a stored report.

**Independent Test**: Sign in as a Resident with location allowed, add one photo, choose
"Streetlights", submit, and check Report Submitted and My Reports; repeat with three photos and a
500-character description.

**Acceptance Scenarios**:

1. **AC-05.1** — **Given** A signed-in Resident with a connection has allowed location access, **When** They add one photo from the photo library, select "Streetlights", see that a position was obtained, and press Submit, **Then** One report is created with the status Submitted and its date and time; Report Submitted (SCR-10) shows a confirmation with a link; the report is first in My Reports
2. **AC-05.2** — **Given** The same Resident, **When** They add three photos and a description of exactly 500 characters and submit, **Then** The report is accepted with all three photos and the full description
3. **AC-05.3** — **Given** Three photos are selected, **When** The Resident looks for a way to add a fourth, **Then** Adding a photo is not offered, and the form states that three is the maximum
4. **AC-05.4** — **Given** The description has 500 characters, **When** The Resident types another character, **Then** The character is not accepted; the count stays at 500 / 500; no text is removed
5. **AC-05.6** — **Given** A signed-in Resident submits a complete form, **When** The service refuses one value (for example a photo above the NFR-P7 limit, NFR-S8), **Then** Nothing is stored; a message names the problem; the form keeps its data (FR-20)

---

### User Story 2 - Be told exactly what is missing (Priority: P1)

*PRD US-06 (C-03 part).* An incomplete submission is refused, every missing item is named next to
its own field, and nothing already entered is lost.

**Why this priority**: Guarantees that 100% of reports arrive complete (G-2) without losing the
Resident's work.

**Independent Test**: Press Submit with the photo missing, then the category missing, then all
three missing; add the missing photo and submit again.

**Acceptance Scenarios**:

1. **AC-06.1** — **Given** The form has a category and a location but no photo, **When** The Resident presses Submit, **Then** Nothing is submitted; a message next to Photos says at least one photo is required; the other fields keep their values
2. **AC-06.2** — **Given** The form has a photo and a location but no category, **When** The Resident presses Submit, **Then** Nothing is submitted; a message next to Category says a category is required
3. **AC-06.4** — **Given** Photo, category and location are all missing, **When** The Resident presses Submit, **Then** Each of the three is named next to its own field
4. **AC-06.5** — **Given** A submission was refused because the photo was missing, **When** The Resident adds a photo and presses Submit again, **Then** The report is submitted and the earlier messages disappear

---

### User Story 3 - Not lose my report on a bad connection (Priority: P1)

*PRD US-13.* A failed or unconfirmed submission keeps the form, says honestly whether the report was
not submitted or could not be confirmed, and a retry never creates a second report.

**Why this priority**: US-13 asks that a failed submission keeps the Resident's work and never creates
two reports (FR-19, FR-20, NFR-R3, NFR-C2).

**Independent Test**: Submit with the connection off; press Submit twice quickly; force a stored
submission whose confirmation is lost, then Retry; delay the response beyond 15 seconds; leave the
form with content; time a submission on the reference network.

**Acceptance Scenarios**:

1. **AC-13.1** — **Given** A complete form, and the device has no connection, **When** The Resident presses Submit, **Then** Nothing is sent; a message says the report was not submitted; all entered data and photos remain; Retry is offered
2. **AC-13.2** — **Given** A complete form, **When** The Resident presses Submit twice in quick succession, **Then** Exactly one report and one first history entry exist
3. **AC-13.3** — **Given** The first attempt was stored but its confirmation never arrived, **When** The Resident presses Retry, **Then** Exactly one report and one first history entry exist, and the confirmation is shown
4. **AC-13.4** — **Given** A request receives no response for 15 seconds (*provisional*), **When** The Resident is waiting, **Then** A message says the application could not confirm whether the report was submitted; the form is kept and Retry is offered; Retry never creates a second report (FR-19, FR-20)
5. **AC-13.5** — **Given** The form has content that was not submitted, **When** The Resident leaves New Report, **Then** A warning says the content will be lost, and the Resident can stay (DP-06)
6. **AC-13.6** — **Given** A complete form on the reference network, **When** The Resident presses Submit, **Then** The report is stored once and Report Submitted appears within the NFR-P2 time
7. **AC-13.7** — **Given** The report was sent and stored, and the connection is lost before the confirmation arrives, **When** The application detects the lost connection, **Then** A message says it could not confirm whether the report was submitted, not that it failed; the form is kept; Retry, once connected, shows the confirmation and creates no second report (FR-19, FR-20)

---

### Edge Cases

- A missing public street or area also refuses submission and is named next to its field (FR-17; AC-26.4, owned by C-13).
- A location of only spaces is refused (AC-06.3, owned by C-06).
- Replacing a photo shows only the new one (AC-05.5, owned by C-04); no photo source available: the form says a photo is required (AC-08.2, owned by C-04).
- The sign-in session ends while the form is open: Sign In opens and the message says the form content was lost (FR-72, AC-02.6, owned by C-01); Retry does not apply.
- The AI service is off or gives no answer: the Resident selects a category and submits (NFR-R5; AC-10.4 and AC-11.1, owned by C-24).
- A photo upload is not stopped only because 15 seconds passed; it fails after 30 seconds without progress or 120 seconds in total (NFR-R4).
- The application is closed with an unsent form: the form is lost; nothing is kept on the device (NFR-C4, NFR-V6).
- A Guest presses New Report: Sign In opens and no form is shown (AC-25.2, owned by C-13).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.2 (owned by C-03).

- **FR-09**: A Resident can create a report consisting of one to three photos, exactly one category, one location and an optional description.
- **FR-13**: The category is exactly one of six values: Road and potholes; Streetlights; Sidewalks; Waste and illegal dumping; Damaged public property; Other. The Resident can select or change it at any time before submitting.
- **FR-16**: The description is optional and has at most 500 characters. The form shows the limit and the current count. Characters beyond 500 are not accepted, and text is never shortened without the Resident's action.
- **FR-17**: Submission is refused while a photo, the category, the location or the public street or area (FR-68) is missing. Each missing item is named next to its field, and everything already entered stays in the form.
- **FR-18**: On successful submission the report is stored with the status Submitted, its submission date and time, and a first history entry. The Resident sees a confirmation with a link to the new report.
- **FR-19**: One submission creates exactly one report and one first history entry, even when the Resident presses Submit more than once or retries after an error or a timeout.
- **FR-20**: If the application cannot confirm that the report was stored:<br>(1) It keeps the entered data and selected photos for as long as the application stays open, and offers Retry.<br>(2) It states that the report was not submitted only when nothing was sent (there was no connection when Submit was pressed) or the service answered that it refused the report.<br>(3) In every other case, including a connection lost after the report was sent and no response within the time limit (NFR-R4), it states that it could not confirm whether the report was submitted.<br>(4) Retry sends the same submission again, so a report already stored by an earlier attempt is confirmed and never created twice (FR-19).<br>A refusal because the sign-in session has ended is handled by FR-72 instead.

**Referenced, owned by other features**: FR-10 to FR-12 (C-04), FR-14 (C-05), FR-15 (C-06), FR-23 to FR-32 (C-24), FR-58 to FR-60 (C-29), FR-68 and FR-69 (C-13), FR-72 (C-01), FR-22 (C-12, Should), FR-33 (C-25, Should), FR-61 to FR-64 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-P2, NFR-P3, NFR-P4, NFR-P7, NFR-R3, NFR-R4, NFR-R5, NFR-C2, NFR-C3, NFR-C4, NFR-S7, NFR-S8, NFR-V1, NFR-V6, NFR-A1 to NFR-A13, NFR-U1, NFR-U2, NFR-U5.

### Key Entities

- **Report**: category, category as submitted, optional description (at most 500 characters), location text, coordinates when available, location source, public street or area, status, submission date and time (PRD Section 11.1).
- **Report Photo**: one to three photos per report, without embedded metadata, within the NFR-P7 limits.
- **Report History Entry**: the first entry, stored together with the report (FR-18, FR-19); its content is defined by FR-58 (C-29).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All 16 owned acceptance criteria pass.
- **SC-002**: 100% of submitted reports contain at least one photo, a category and a location (G-2).
- **SC-003**: Median time from opening New Report to the confirmation is 90 seconds or less over 10 timed trials (G-1, NFR-U1).
- **SC-004**: A report with one photo is confirmed within 10 seconds of pressing Submit, and one with three photos within 20 seconds (40 seconds at the NFR-P7 maximum), on the reference network (NFR-P2, NFR-P3).
- **SC-005**: Zero duplicate reports or duplicate first history entries across repeated presses, retries and lost confirmations (NFR-R3).
- **SC-006**: In 100% of scripted failure runs, the message matches the case — "not submitted" only when nothing was sent or the service refused, otherwise "could not confirm" — and the form keeps all data (FR-20). Runs where the sign-in session has ended are excluded: they follow FR-72 and AC-02.6 instead (Sign In opens and the message says the form content was lost).

## Assumptions

- The time values (15 seconds in NFR-R4, NFR-P2, NFR-P3) and the NFR-P7 photo limits are provisional; tests use the PRD values until OQ-11 and the timed runs confirm them.
- The public street or area and the public-fields notice are part of the same form but are specified by C-13 (FR-68, FR-69); C-03 only refuses submission while the street or area is missing.
- The first history entry's content follows FR-58 (C-29).
- No offline drafts in this version (NFR-C4); offline drafts are C-30 (Could).
- The photo-upload limits of NFR-R4 are open (OQ-13); how exactly-once submission is achieved technically is decided in the technical plan (OQ-24).
