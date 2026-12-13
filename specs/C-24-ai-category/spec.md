# Feature Specification: C-24 AI category suggestion

**Feature Branch**: `docs/feature-C-24-ai-category` (requirements); implemented on `feat/mvp-demo`, pull request #38 (Sprint 01)

**Created**: 2026-12-06

**Status**: Implemented with stated gaps in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Fdl Abo Shaheen

**Input**: User description: "C-24 AI category suggestion from the photo, confirmed by the Resident, with manual fallback, for FixMyCity. Source of truth: PRD v1.2 FR-08, FR-23 to FR-32 and the owned acceptance criteria AC-09.1 to AC-12.5 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-24-ai-category/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Decide whether AI may analyse my photo (Priority: P1)

*PRD US-09.* Before any photo is sent, the Resident is told what is sent, why, and that the result
is only a suggestion, and can accept or decline; AI suggestions can be switched off in Settings.

**Why this priority**: No photo may leave without consent (Constitution principle 3; NFR-V4).

**Independent Test**: As a new Resident with AI on, add a first photo; accept; start a second report;
decline on a fresh account; switch AI off and on; inspect an analysis request; accept with no
connection.

**Acceptance Scenarios**:

1. **AC-09.1** — **Given** A Resident has never used AI analysis and AI suggestions are on, **When** They add the first photo, **Then** AI Explanation (SCR-07) appears before any photo is sent, saying that the first photo goes to an external AI service, why, and that the result is only a suggestion, with Accept and Decline
2. **AC-09.2** — **Given** AI Explanation is shown, **When** They accept, **Then** The analysis starts; the explanation does not appear for their next reports
3. **AC-09.3** — **Given** AI Explanation is shown, **When** They decline, **Then** No photo is sent; AI suggestions are off in Settings; the form continues with manual category selection
4. **AC-09.4** — **Given** AI suggestions are off, **When** They add a photo, **Then** No analysis starts and no explanation appears
5. **AC-09.5** — **Given** The Resident switches AI suggestions back on, **When** They add the first photo of a report, **Then** AI Explanation appears again before any photo is sent
6. **AC-09.6** — **Given** An analysis is requested, **When** The request is inspected in a test, **Then** It contains the first photo without embedded metadata and no name, email address, telephone number, account identifier, location or description
7. **AC-09.7** — **Given** The Resident presses Accept on AI Explanation, but the acceptance cannot be saved (no connection), **When** The analysis would start, **Then** No photo is sent; a message says AI suggestions need a connection; the form continues with manual selection, and the explanation is shown again before the next analysis

---

### User Story 2 - Get a category suggestion and stay in control (Priority: P1)

*PRD US-10.* The first photo produces a labelled suggestion without a percentage; the Resident
accepts it or chooses another, and an already selected category is never replaced.

**Why this priority**: The core value of the AI feature (G-1, G-6) while the decision stays with the
Resident (FR-26).

**Independent Test**: With a stubbed AI answer, add a first photo and accept; repeat and choose
another; pre-select a category before the answer; submit without accepting; add second and third
photos; edit fields during analysis; accept after the connection is lost.

**Acceptance Scenarios**:

1. **AC-10.1** — **Given** AI suggestions are on and the explanation was accepted, **When** The Resident adds the first photo and "Road and potholes" is returned within 10 seconds, **Then** "Road and potholes" is shown with the label "AI Suggestion" and no percentage; pressing Accept sets it as the category
2. **AC-10.2** — **Given** A suggestion is shown, **When** The Resident chooses another category, **Then** The chosen category is used, and the report records that the suggestion was changed
3. **AC-10.3** — **Given** An analysis is running and the Resident has already selected "Sidewalks", **When** The result "Road and potholes" arrives, **Then** The category stays "Sidewalks"; the result is shown separately as a suggestion
4. **AC-10.4** — **Given** A suggestion is shown but not accepted, and no category is selected, **When** The Resident presses Submit, **Then** Nothing is submitted; a message says a category is required (FR-17)
5. **AC-10.5** — **Given** The first photo was analysed, **When** The Resident adds a second and a third photo, **Then** No analysis is started for them
6. **AC-10.6** — **Given** An analysis is running, **When** The Resident edits the description or the location, **Then** The fields respond normally and a progress indication is visible
7. **AC-10.7** — **Given** A suggestion is shown and the connection is then lost, **When** The Resident accepts it, **Then** The category is set in the form; the suggestion, its outcome and their times are stored with the report when it is submitted (FR-32)

---

### User Story 3 - Continue when AI cannot help (Priority: P1)

*PRD US-11.* Timeouts, "No Suggestion", invalid answers and no connection lead to a clear message
and manual selection; one more analysis may be requested within the limit of two.

**Why this priority**: AI problems must never stop a report (NFR-R5).

**Independent Test**: Stub a 10-second timeout, "No Suggestion", an invalid value and no
connection; use Try again; exhaust the two analyses.

**Acceptance Scenarios**:

1. **AC-11.1** — **Given** An analysis is running, **When** No result arrives within 10 seconds, **Then** The analysis ends; a message says no suggestion is available; photos and fields are unchanged; the Resident can select a category and submit
2. **AC-11.2** — **Given** An analysis returns "No Suggestion", **When** The result arrives, **Then** The same message is shown; Try again is offered if the Resident has not selected a category
3. **AC-11.3** — **Given** The AI service returns a value that is not one of the seven permitted values, **When** The result arrives, **Then** It is treated as no suggestion; nothing is shown as an AI suggestion
4. **AC-11.4** — **Given** Two analyses were already made for this report, **When** The first photo is changed, or the Resident looks for Try again, **Then** Try again is not offered and no third analysis starts
5. **AC-11.5** — **Given** The device has no connection, **When** The Resident adds the first photo, **Then** The message that no suggestion is available is shown; manual selection and the rest of the form work
6. **AC-11.6** — **Given** The first analysis returned "No Suggestion" and no category is selected, **When** The Resident presses Try again and a category is returned, **Then** It is shown as an AI Suggestion that can be accepted (FR-28)

---

### User Story 4 - Replace the first photo (Priority: P2)

*PRD US-12.* A suggestion always matches the photo actually submitted; late results for a replaced
photo are discarded.

**Why this priority**: Prevents a wrong category from an old photo, a less frequent path.

**Independent Test**: Replace the first photo with no category selected, during an analysis, after
a manual selection, after accepting a suggestion, and when the second analysis times out.

**Acceptance Scenarios**:

1. **AC-12.1** — **Given** A suggestion is shown for photo A and no category is selected, **When** The Resident replaces photo A with photo B, **Then** The suggestion is cleared; Try again is offered if one analysis remains
2. **AC-12.2** — **Given** An analysis of photo A is running, **When** The Resident replaces photo A, and the result for A arrives afterwards, **Then** The result is discarded and never shown
3. **AC-12.3** — **Given** The Resident selected a category manually, **When** They replace the first photo, **Then** The selected category is kept and no analysis is offered
4. **AC-12.4** — **Given** A suggestion for photo A was accepted, **When** The Resident replaces photo A with photo B and the second analysis returns a category, **Then** The earlier category is cleared (DP-02) and the new suggestion is shown for photo B
5. **AC-12.5** — **Given** Photo A was replaced and the second analysis reaches the time limit, **When** The result is due, **Then** No suggestion is shown, the Resident selects a category, and no third analysis is offered

---

### Edge Cases

- The explanation's wording changes: it is shown again before the next analysis (FR-23 (3)).
- The daily limit of 20 analyses per account is reached: treated as "no suggestion" (NFR-S9, *provisional*).
- An AI answer outside the seven permitted values is discarded before it is stored or shown (NFR-S4).
- A suggestion shown but not accepted does not count as the category; Submit requires a category (FR-17, owned by C-03).
- Operators see "AI Suggested" only when the category came from an accepted suggestion (AC-15.4, owned by C-17).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Sections 8.1 and 8.3 (owned by C-24).

- **FR-08**: A Resident can switch AI suggestions off and on in Settings. While they are off, no photo is sent for AI analysis.
- **FR-23**: (1) Before a Resident's first AI analysis, and again each time they switch AI suggestions back on, the application explains that the first photo will be sent to an external AI service, for what purpose, and that the result is a suggestion and not a verified decision, and offers Accept and Decline.<br>(2) Once C-25 and C-27 are built, the explanation also states that the same photo is used, on request, to suggest a description (FR-33) and to suggest to Operators how urgent the issue looks (FR-73).<br>(3) The explanation has a version number; when its wording changes, it is shown again before the next analysis.<br>(4) Declining switches AI suggestions off (FR-08) and returns to the form with manual category selection.
- **FR-24**: When AI suggestions are on and the explanation has been accepted, adding the first photo to a report starts one AI analysis of that photo without further action. The second and third photos are never sent for analysis.
- **FR-25**: An AI analysis returns exactly one of the six categories or "No Suggestion". A returned category is shown with the label "AI Suggestion" and without any confidence value or percentage.
- **FR-26**: An AI suggestion becomes the report's category only when the Resident accepts it (DP-01). It never replaces a category the Resident has already selected; in that case it is shown separately as a suggestion. No AI result submits a report.
- **FR-27**: While an AI analysis is running, the form shows that analysis is in progress, and every field, including the category, stays usable.
- **FR-28**: A category analysis ends after at most 10 seconds. A report has at most two category analyses. The first starts automatically (FR-24). The second starts only when the Resident asks for it, and is offered only if the Resident has not selected a category and either the first analysis produced no category or the first photo has since been changed.
- **FR-29**: When an analysis produces no category (time limit reached, AI service unavailable, no connection, an answer that is not one of the seven permitted values, or "No Suggestion"), the application shows a message that no suggestion is available, leaves the form and photos unchanged, and lets the Resident select a category and submit. Nothing is displayed as an AI suggestion unless a permitted category was returned.
- **FR-30**: When the first photo is removed or replaced, the suggestion made for the earlier photo is cleared, a result that arrives later for the earlier photo is discarded, a category the Resident selected manually is kept (a category set by accepting the earlier suggestion: DP-02), and the limit of two analyses per report is not reset.
- **FR-31**: Only the first photo, with its embedded metadata removed, is sent for AI analysis. The Resident's name, email address, telephone number, account identifier, location and description are not sent to the AI service.
- **FR-32**: For each report the application records the AI-suggested category (if any) and when it was returned, whether the Resident accepted or changed it and when, and the category the Resident submitted and when. A later correction by an Operator (FR-53) never changes the recorded submitted category.

**Referenced, owned by other features**: FR-13 and FR-17 (C-03), FR-10 (C-04), FR-44 (C-17), FR-53 (C-20, Should), FR-33 (C-25, Should), FR-73 (C-27, Should), FR-57 (C-26, Could), FR-61 to FR-64 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-P6, NFR-R5, NFR-C5, NFR-S3, NFR-S4, NFR-S6, NFR-S9, NFR-V1, NFR-V2, NFR-V4, NFR-V5, NFR-A6, NFR-A7, NFR-A10.

### Key Entities

- **User Profile**: AI suggestions on or off; accepted version of the AI explanation (PRD Section 11.1).
- **Report**: AI-suggested category with its time and outcome; category as submitted and its time (FR-32).
- **AI request**: the application sends the analysis request to the server-side relay (EXT-5) as a signed-in Resident, so that the relay can check who is asking, the consent and the limits (NFR-S6, NFR-S9). What the relay sends on to the external AI service is the first photo without metadata and nothing that identifies the Resident (FR-31, NFR-V2). How the caller is authenticated is decided in the technical plan.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All 25 owned acceptance criteria pass.
- **SC-002**: At least 80 of the 100 evaluation photographs in the five named categories receive the correct suggestion (G-6, *provisional*; Section 11.5 method).
- **SC-003**: Every analysis ends within 10 seconds, with or without a result (NFR-P6).
- **SC-004**: 100% of scripted submissions succeed with the AI service switched off (NFR-R5).
- **SC-005**: 0 AI requests are made while AI suggestions are off or the current explanation is not accepted (NFR-V4).
- **SC-006**: 0 answers outside the permitted values are shown or stored (NFR-S4).

## Assumptions

- The AI service and model are chosen after comparing candidates on the evaluation set (OQ-05); the requirements do not depend on the choice.
- The AI relay runs server-side and holds the service's access key (NFR-S3, EXT-5); limits are enforced there (NFR-S6, NFR-S9).
- The values 10 seconds, two analyses per report and 20 per day follow PRD v1.2; 20 per day is provisional (OQ-24).
