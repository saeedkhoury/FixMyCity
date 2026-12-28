# C-04 Photos — Feature PRD

| Item | Value |
|---|---|
| Feature | C-04 — Take photos with the camera or choose them from the photo library |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-10, FR-11, FR-12 |
| Owned acceptance criteria (D-137) | AC-05.5, AC-08.1 to AC-08.5 (6) |
| Referenced, owned elsewhere | FR-09 one to three photos and FR-17 photo required (C-03); FR-24 the first photo sent for AI analysis (C-24); FR-35 and FR-44 photos shown to the owner and to Operators (C-08, C-17); FR-39 replacing a photo of a Submitted report (C-09, Should); FR-30 replacing the first photo clears its AI suggestion (C-24); FR-73 replacing the first photo restarts the AI priority suggestion (C-27, Should) |
| Screens and wireframes | SCR-06 New Report, Photos section (WF-03, WF-04) |
| Responsible student | **Fdl Abo Shaheen** — specification and development (Sprint 01, 2026-12-13). |
| Specification | [`specs/C-04-photos/spec.md`](../../../../specs/C-04-photos/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | Implemented with stated gaps in the Sprint 01 MVP — see [Implementation](#implementation-sprint-01) |

## Problem

PRD Section 3.3 states that municipal staff "need reports that arrive with a photo, a location and
a category". A Resident adds each photo by taking it with the camera or choosing it from the photo
library (FR-10). When access is refused or a file cannot be used, the Resident needs to know why and
what to do, "so that I can still complete my report" (US-08).

## Evidence

- Assumption — needs validation via the usability session at stage I-10 (G-7). No interviews were
  held (OQ-20); the need comes from US-05, US-08 and the device-capability table of PRD Section 12.

## Users

- **Resident** — adds, views, removes and replaces up to three photos on New Report (SCR-06).
- **Not for:** Guests and Municipal Operators (they do not create reports). Operators see the
  submitted photos through C-17; photos are never public (NFR-S5).

## Hypothesis

We believe **two photo sources with clear fallbacks and honest messages** will **let every
Resident attach evidence to a report** for **Residents, including those who refuse one
permission**.
We'll know we're right when **all six owned acceptance criteria pass, a Resident who refused camera
access can still add a photo from the library (AC-08.1), and no photo is ever removed without a
message (AC-08.5)**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 6 of 6 | Acceptance tests | D-137 |
| Stored photos without embedded metadata | 100% | Test with sample photos that contain location metadata | NFR-V1 |
| Stored photos within the size limit | 100% at most 1,600 pixels on the longest side and 2 MB | Inspection of stored photos | NFR-P7 |
| Feedback after adding or removing a photo | Within 300 ms | Timed runs and screen recording | NFR-P4 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.2. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-10 | A Resident can add each photo either by taking it with the device camera or by choosing it from the device's photo library, and can view, remove or replace the selected photos before submitting. A fourth photo cannot be added. | Resident |
| FR-11 | If camera access is refused, choosing from the photo library stays available. If neither source is available, the form states that a photo is required and how to allow access in the device settings, and the report cannot be submitted. | Resident |
| FR-12 | If a selected photo cannot be read, or cannot be reduced to the stored-photo limit (NFR-P7, *provisional*), the application says so and asks the Resident to choose another photo. No photo is removed from a report without the Resident being told. | Resident |

**Referenced, owned elsewhere:** FR-09 and FR-17 (C-03) — one to three photos per report and
refusal of a report without a photo; FR-24 (C-24) — the first photo is the one analysed for a
category suggestion; FR-35 (C-08) and FR-44 (C-17) — viewing the photos after submission; FR-39
(C-09, Should) — changing photos of a Submitted report; FR-30 (C-24) — removing or replacing the
first photo clears the category suggestion made for it; FR-73 (C-27, Should) — the same for the AI
priority suggestion.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.2.

**US-05 — Report an issue with a photo, a category and a location** · FR-09, FR-10, FR-13, FR-14, FR-16, FR-18 · SCR-06, SCR-10
*As a Resident, I want to report an issue in one short form, so that the municipality receives a
complete report without calling me.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-05.1 to AC-05.4, AC-05.6 | — | Submitting a report | — | (see C-03) | C-03 |
| AC-05.5 | X | A photo is selected | The Resident removes it and chooses another | The form shows the new photo only | C-04 |

**US-08 — Add a photo when access is refused or the photo cannot be used** · FR-11, FR-12 · SCR-06
*As a Resident, I want to know why a photo cannot be added and what to do, so that I can still
complete my report.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-08.1 | E | The Resident has refused camera access | They add a photo | Choosing from the photo library is available | C-04 |
| AC-08.2 | E | Neither the camera nor the photo library is available | They try to add a photo or to submit | The form says a photo is required and how to allow access in the device settings; nothing is submitted | C-04 |
| AC-08.3 | E | A chosen file cannot be read as a photo | It is selected | A message says the photo cannot be used and asks for another; photos already selected stay | C-04 |
| AC-08.4 | H | Camera access is allowed | The Resident takes a photo | It appears in the form as photo 1 and can be removed or replaced | C-04 |
| AC-08.5 | X | Of three selected photos, one cannot be read | The Resident confirms the selection | The two readable photos are added; a message names the photo that could not be used; nothing is removed without the Resident being told (FR-12) | C-04 |

**Criteria owned elsewhere that also verify C-04:** AC-05.2 and AC-05.3 (three photos accepted, no
fourth, C-03); AC-05.6 (a photo above the NFR-P7 limit refused by the service, C-03); AC-06.1 and
AC-06.5 (a missing photo named and then added, C-03); AC-19.5 (a photo is served only to its owner
and Operators, C-29); AC-24.2 (photos have accessible descriptions, X-01); AC-09.6 (only the first
photo, without metadata, is sent for analysis, C-24); AC-12.1 to AC-12.5 (replacing the first photo
and the AI suggestion, C-24).

## Screens

| Screen | C-04 content | Wireframe |
|---|---|---|
| SCR-06 New Report — Photos | Up to three photo tiles numbered 1 to 3; Take photo and Choose from library; for each selected photo View, Remove and Replace; a note that three is the maximum once three are selected (AC-05.3); messages for a refused source, for no source at all (with how to allow access in the device settings) and for a photo that cannot be used. Permission is asked the first time a source is chosen, never at first launch (PRD Section 12) | WF-03, WF-04 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report Photo:** one to three photos per report, without embedded metadata (NFR-V1), reduced to
  at most 1,600 pixels on the longest side and 2 MB in one standard photo format (NFR-P7). Visible
  only to the owner and Operators; never public (NFR-S5, FR-67).
- **On the device:** selected photos are held only while the form is open; nothing is kept for
  later sending (NFR-V6, NFR-C4).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | NFR-P3 (three photos submit within 20 or 40 seconds), NFR-P4 (feedback within 300 ms), NFR-P7 (stored-photo limits) |
| Reliability | NFR-R4 (a photo upload ends with an error and Retry after 30 seconds without progress or 120 seconds in total) |
| Security | NFR-S5 (a photo has no public address), NFR-S8 (one to three photos within the NFR-P7 limits, checked where the data is held) |
| Privacy | NFR-V1 (no embedded metadata, including location, in stored photos or in photos sent for AI analysis), NFR-V6; permissions asked in context (PRD Section 12) |
| Accessibility | NFR-A3 (48 by 48 targets for photo controls), NFR-A5 (photos and photo controls labelled), NFR-A8 (messages say how to correct), NFR-A11 (no dragging gesture needed) |
| Languages | FR-61 to FR-64 (C-28): messages and the device-settings guidance in three languages |

## Edge cases (from the acceptance criteria and the requirements above)

- Camera refused: the photo library stays available (AC-08.1); library refused: the camera stays
  available (PRD Section 12).
- Both refused or unavailable: the form explains that a photo is required and how to allow access;
  the report cannot be submitted (AC-08.2).
- A file that is not a readable photo: a message asks for another; earlier photos stay (AC-08.3).
- Several photos chosen at once and one cannot be read: the readable ones are added and the bad one
  is named (AC-08.5).
- A photo that cannot be reduced to the NFR-P7 limit: the Resident is asked to choose another
  (FR-12); a photo that still reaches the service above the limit is refused there (AC-05.6, C-03).
- Three photos selected: no way to add a fourth (FR-10, AC-05.3).
- The first photo is removed or replaced: its AI suggestion is cleared and a late result is discarded
  (FR-30, AC-12.1 to AC-12.5, owned by C-24).
- Camera behaviour on real hardware is listed as untested unless verified on a device (OQ-23).

## Scope

**In scope (Must):** adding photos from the camera or the photo library, viewing, removing and
replacing them before submitting (FR-10), the fallbacks when access is refused (FR-11), and the
handling of photos that cannot be read or reduced (FR-12). Removing embedded metadata (NFR-V1) and
reducing photos to the NFR-P7 limits are non-functional requirements held in X-01 (D-139) that
apply to every stored photo; C-04 is where they take effect.

**Out of scope**
- The rule that a report needs one to three photos and refusing a report without one — C-03 (FR-09,
  FR-17).
- Sending the first photo for AI analysis — C-24.
- Changing photos after submission — C-09 (Should, FR-39).
- Editing photos (cropping, filters, annotations) and video — not in PRD v1.2.

## Dependencies

- **C-03** (the report form and submission); **C-24** (uses the first photo); **C-17**, **C-08**
  (show the stored photos); **C-29** (photos served only to the owner and Operators, FR-60);
  **C-28** (messages in three languages).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Two photo sources | A Resident takes or chooses up to three photos and can view, remove and replace them | complete (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 2 | Fallbacks and messages | Refused or missing sources and unusable photos are explained, and no photo disappears silently | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 3 | Photos ready to store | Stored photos have no embedded metadata and meet the NFR-P7 limits | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |

## Implementation (Sprint 01)

Built in the FixMyCity Flutter app (`lib/`, pull request #38). The MVP uses synthetic data, a simulated sign-in, a simulated device position and a simulated AI; the resident app and the municipal CRM share data through a local demo server (`tool/demo.sh`), which accepts the account and role that the app sends without checking them (see C-29). **Done** = the requirement as written in PRD v1.2 is met, shown by the tests listed or by the Try-it step; **Partial** = works with the gap stated below. Demo accounts: Resident `dana@example.com` / `resident123`, Operator `operator@example.com` / `operator123`.

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-10 | Done | Take a photo or choose one from the library (with the demo server), or use a sample photo; each photo shows as a thumbnail and can be replaced or removed; at most three | `lib/ui/screens/new_report_screen.dart (image_picker)` | `test/new_report_controller_test.dart` |
| FR-11 | Partial | If the device refuses camera or photo access, the message "Camera or photo access is turned off. To add a photo, allow access in your device settings and try again." is shown (in English, Arabic and Hebrew); any other failure shows "The photo could not be added". The Resident opens the photo choice again to use the other source | `lib/ui/screens/new_report_screen.dart (isPhotoPermissionDenied)` | `test/photo_permission_test.dart` (recognising a refused permission, message in three languages); Try-it step |
| FR-12 | Partial | The camera and library ask for a reduced photo; an unreadable photo is reported and earlier photos stay; the demo server removes embedded metadata from JPEG photos when they are stored | `lib/ui/screens/new_report_screen.dart`, `lib/server/demo_server.dart (stripJpegMetadata)` | `test/demo_server_test.dart` (JPEG metadata) |

**Try it:** With the demo server (`tool/demo.sh`): New report → Add photo → Take photo / Choose from library / sample photo; tap a thumbnail to replace or remove it; with three photos no fourth is offered.

**Known gaps and deviations**

- FR-11 and AC-08.2: the photo choice closes after a failure, so the Resident opens it again to use the other source. Without the demo server only the sample photos are offered. A refused camera or library permission now gets its own message (AC-08.1); recognising it is covered by unit tests, but it has not been tried on a real device (OQ-23).
- FR-12 and NFR-P7: the size limits are requested from the device picker only. The demo server accepts photos of up to 8 MB, does not check the 1,600-pixel limit, and stores PNG and WebP photos as received, so their metadata is kept and their readability is not checked (AC-05.6 for an oversized photo is not met).
- NFR-S5: a stored photo is fetched by its random address without checking who asks (see C-29).
- NFR-R4: a photo upload stops after 10 seconds; the 30-second and 120-second upload limits are not built.
- Photos are chosen one at a time, so AC-08.5 (several selected at once) does not arise. Real-device camera tests are pending (OQ-23).

**Changes after Sprint 01 (2026-12-27)**

- PNG and WebP photos lose their hidden data too, and one that cannot be read is refused (NFR-V1). JPEG photos keep only their rotation (D-168). Code: `lib/data/photo_metadata.dart`; tests: `test/photo_metadata_test.dart`, `test/demo_server_test.dart`.
- The type is read from the photo itself, so a PNG chosen on a phone is no longer refused.
- Still open: the server does not check the 1,600-pixel and 2 MB limits (NFR-P7).

## Open questions

- [ ] OQ-11 — Which photo formats are accepted, and are the NFR-P7 limits confirmed by tests with
  real photos?
- [ ] OQ-23 — Are physical Android and iOS devices available to test the camera?
- [ ] OQ-09 — Must faces, number plates or similar details be hidden before a photo is sent for
  analysis or stored? Removing embedded metadata (NFR-V1) does not answer this; PRD v1.2 asks for a
  decision before implementation; it is still open after Sprint 01, where nothing is hidden.
- [ ] OQ-13 — Are the photo-upload limits of NFR-R4 confirmed by tests with real photos and
  networks?

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Location metadata in a photo reveals more than the Resident intended | Medium | High | Metadata removed before storage and before AI analysis (NFR-V1). Sprint 01: done for JPEG photos on the demo server; PNG and WebP still keep it (see Known gaps) |
| Some phone photo formats cannot be read or reduced | Medium | Medium | FR-12 message and another choice; formats confirmed by OQ-11 |
| Camera untested without a physical device | Medium | Low | Library path to be tested on emulators; camera listed as untested unless verified (OQ-23). Sprint 01: neither is tested yet |

## Traceability

| Item | Links |
|---|---|
| Goals | G-1, G-2, G-7, G-8 (PRD v1.2 Appendix A; G-7 and G-8 through the reporting flow) |
| Requirements | FR-10, FR-11, FR-12 (owned); FR-09, FR-17, FR-24, FR-35, FR-39, FR-44 (referenced) |
| Stories | US-05 (shared with C-03), US-08 |
| Acceptance criteria | AC-05.5, AC-08.1 to AC-08.5 |
| Screens / wireframes | SCR-06 / WF-03, WF-04 |
| Decisions | D-137 (criterion ownership) |
| Open questions | OQ-09, OQ-11, OQ-13, OQ-23 |

---
*Status: Implemented with stated gaps in the Sprint 01 MVP. The requirements are those of PRD v1.2; gaps are listed under Implementation.*
