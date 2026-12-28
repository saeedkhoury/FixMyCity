# C-03 Create a report — Feature PRD

| Item | Value |
|---|---|
| Feature | C-03 — Create a report: category, photo, location, optional description |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-09, FR-13, FR-16, FR-17, FR-18, FR-19, FR-20 |
| Owned acceptance criteria (D-137) | AC-05.1 to AC-05.4, AC-05.6, AC-06.1, AC-06.2, AC-06.4, AC-06.5, AC-13.1 to AC-13.7 (16) |
| Referenced, owned elsewhere | FR-10 to FR-12 photos (C-04); FR-14 automatic location (C-05); FR-15 manual location (C-06); FR-23 to FR-32 AI category suggestion (C-24); FR-68, FR-69 public street or area and the public-fields notice (C-13); FR-72 end of session (C-01); FR-58 history entry (C-29); FR-22 duplicate suggestions (C-12, Should); FR-33 suggested description (C-25, Should) |
| Screens and wireframes | SCR-06 New Report (WF-03, WF-04, WF-09), SCR-10 Report Submitted (WF-17) |
| Responsible student | **Fdl Abo Shaheen** — specification and development (Sprint 01, 2026-12-13). |
| Specification | [`specs/C-03-create-report/spec.md`](../../../../specs/C-03-create-report/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | Implemented with stated gaps in the Sprint 01 MVP — see [Implementation](#implementation-sprint-01) |

## Problem

PRD Section 3.1 describes residents who "must find the right channel for their local authority,
describe the place and the defect in words", and call-centre staff who "receive reports whose
location or nature is unclear". Section 3.3 states the need: a way to send a report "that is
complete the first time", and reports that "arrive with a photo, a location and a category". C-03 is
the one form in which a Resident creates such a report — one to three photos, exactly one of six
categories, one location and an optional description — and is told what is missing before anything
is sent (US-05, US-06). Because a connection can fail, C-03 also keeps the form and never creates a
second report on retry (US-13).

## Evidence

- Assumption — needs validation via the timed trials of G-1 and the usability session at stage
  I-10 (G-7, G-8). No interviews were held (OQ-20); the need comes from PRD Sections 3 and 4 and
  stories US-05, US-06 and US-13.

## Users

- **Resident** — creates and submits a report on New Report (SCR-06) and sees the confirmation on
  Report Submitted (SCR-10).
- **Not for:** Guests — pressing New Report opens Sign In instead of the form (AC-25.2, owned by
  C-13); Municipal Operators — New Report is not offered to them (AC-02.2, owned by C-01).

## Hypothesis

We believe **one short form that refuses incomplete reports and survives a bad connection** will
**deliver complete reports without call-backs** for **Residents and the Operators who handle their
reports**.
We'll know we're right when **100% of submitted reports contain at least one photo, a category and
a location (G-2), the median time from opening New Report to the confirmation is 90 seconds or less
(G-1), and a retried submission never creates a second report (NFR-R3)**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 16 of 16 | Acceptance tests | D-137 |
| Reports that arrive complete | 100% have at least one photo, a category and a location | Inspection of submitted reports | G-2 |
| Time to report | Median of 90 seconds or less over 10 timed trials | Timed trials from SCR-06 to SCR-10 | G-1, NFR-U1 |
| Submission time, one photo | Within 10 seconds from Submit to the confirmation (any AI wait excluded) | Timed runs | NFR-P2 |
| Submission time, three photos | Within 20 seconds; 40 seconds with three photos at the NFR-P7 maximum | Timed runs | NFR-P3 |
| Duplicate reports from retries | Zero | AC-13.2, AC-13.3 | NFR-R3 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.2. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-09 | A Resident can create a report consisting of one to three photos, exactly one category, one location and an optional description. | Resident |
| FR-13 | The category is exactly one of six values: Road and potholes; Streetlights; Sidewalks; Waste and illegal dumping; Damaged public property; Other. The Resident can select or change it at any time before submitting. | Resident |
| FR-16 | The description is optional and has at most 500 characters. The form shows the limit and the current count. Characters beyond 500 are not accepted, and text is never shortened without the Resident's action. | Resident |
| FR-17 | Submission is refused while a photo, the category, the location or the public street or area (FR-68) is missing. Each missing item is named next to its field, and everything already entered stays in the form. | Resident |
| FR-18 | On successful submission the report is stored with the status Submitted, its submission date and time, and a first history entry. The Resident sees a confirmation with a link to the new report. | Resident |
| FR-19 | One submission creates exactly one report and one first history entry, even when the Resident presses Submit more than once or retries after an error or a timeout. | Resident |
| FR-20 | If the application cannot confirm that the report was stored:<br>(1) It keeps the entered data and selected photos for as long as the application stays open, and offers Retry.<br>(2) It states that the report was not submitted only when nothing was sent (there was no connection when Submit was pressed) or the service answered that it refused the report.<br>(3) In every other case, including a connection lost after the report was sent and no response within the time limit (NFR-R4), it states that it could not confirm whether the report was submitted.<br>(4) Retry sends the same submission again, so a report already stored by an earlier attempt is confirmed and never created twice (FR-19).<br>A refusal because the sign-in session has ended is handled by FR-72 instead. | Resident |

**Referenced, owned elsewhere:** FR-10 to FR-12 (C-04) — adding, removing and replacing photos and
unreadable photos; FR-14 (C-05) and FR-15 (C-06) — obtaining or typing the location; FR-23 to
FR-32 (C-24) — the AI category suggestion on the same form; FR-68 and FR-69 (C-13) — the public
street or area that FR-17 requires and the notice of what becomes public; FR-72 (C-01) — a
submission refused because the session ended; FR-58 (C-29) — the content of history entries;
FR-22 (C-12, Should) and FR-33 (C-25, Should) — later additions to the same form.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.2 and
Section 9.4.

**US-05 — Report an issue with a photo, a category and a location** · FR-09, FR-10, FR-13, FR-14, FR-16, FR-18 · SCR-06, SCR-10
*As a Resident, I want to report an issue in one short form, so that the municipality receives a
complete report without calling me.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-05.1 | H | A signed-in Resident with a connection has allowed location access | They add one photo from the photo library, select "Streetlights", see that a position was obtained, and press Submit | One report is created with the status Submitted and its date and time; Report Submitted (SCR-10) shows a confirmation with a link; the report is first in My Reports | C-03 |
| AC-05.2 | H | The same Resident | They add three photos and a description of exactly 500 characters and submit | The report is accepted with all three photos and the full description | C-03 |
| AC-05.3 | X | Three photos are selected | The Resident looks for a way to add a fourth | Adding a photo is not offered, and the form states that three is the maximum | C-03 |
| AC-05.4 | X | The description has 500 characters | The Resident types another character | The character is not accepted; the count stays at 500 / 500; no text is removed | C-03 |
| AC-05.5 | — | Replacing a photo | — | (see C-04) | C-04 |
| AC-05.6 | E | A signed-in Resident submits a complete form | The service refuses one value (for example a photo above the NFR-P7 limit, NFR-S8) | Nothing is stored; a message names the problem; the form keeps its data (FR-20) | C-03 |

**US-06 — Be told exactly what is missing** · FR-17, FR-15 · SCR-06
*As a Resident, I want the form to tell me what is missing, so that I can fix it and submit.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-06.1 | E | The form has a category and a location but no photo | The Resident presses Submit | Nothing is submitted; a message next to Photos says at least one photo is required; the other fields keep their values | C-03 |
| AC-06.2 | E | The form has a photo and a location but no category | The Resident presses Submit | Nothing is submitted; a message next to Category says a category is required | C-03 |
| AC-06.3 | — | A location of only spaces | — | (see C-06) | C-06 |
| AC-06.4 | X | Photo, category and location are all missing | The Resident presses Submit | Each of the three is named next to its own field | C-03 |
| AC-06.5 | H | A submission was refused because the photo was missing | The Resident adds a photo and presses Submit again | The report is submitted and the earlier messages disappear | C-03 |

**US-13 — Not lose my report on a bad connection** · FR-19, FR-20, NFR-C1 to NFR-C4 · SCR-06
*As a Resident, I want a failed submission to keep my work and never create two reports, so that I
can simply try again.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-13.1 | E | A complete form, and the device has no connection | The Resident presses Submit | Nothing is sent; a message says the report was not submitted; all entered data and photos remain; Retry is offered | C-03 |
| AC-13.2 | X | A complete form | The Resident presses Submit twice in quick succession | Exactly one report and one first history entry exist | C-03 |
| AC-13.3 | X | The first attempt was stored but its confirmation never arrived | The Resident presses Retry | Exactly one report and one first history entry exist, and the confirmation is shown | C-03 |
| AC-13.4 | E | A request receives no response for 15 seconds (*provisional*) | The Resident is waiting | A message says the application could not confirm whether the report was submitted; the form is kept and Retry is offered; Retry never creates a second report (FR-19, FR-20) | C-03 |
| AC-13.5 | X | The form has content that was not submitted | The Resident leaves New Report | A warning says the content will be lost, and the Resident can stay (DP-06) | C-03 |
| AC-13.6 | H | A complete form on the reference network | The Resident presses Submit | The report is stored once and Report Submitted appears within the NFR-P2 time | C-03 |
| AC-13.7 | E | The report was sent and stored, and the connection is lost before the confirmation arrives | The application detects the lost connection | A message says it could not confirm whether the report was submitted, not that it failed; the form is kept; Retry, once connected, shows the confirmation and creates no second report (FR-19, FR-20) | C-03 |

**Criteria owned elsewhere that also verify C-03:** AC-02.6 (session ended while a form was open,
C-01); AC-07.1 and AC-07.5 (location on the form, C-05 and C-06); AC-08.2 (no photo source, C-04);
AC-10.4 (a suggestion not accepted and no category, C-24); AC-25.2 and AC-25.3 (a Guest pressing
New Report, C-13); AC-26.3 to AC-26.5 (public street or area and the public-fields notice, C-13);
AC-14.1 (the new report in My Reports, C-08).

## Screens

| Screen | C-03 content | Wireframe |
|---|---|---|
| SCR-06 New Report | One scrolling form: Photos (one to three; the photo controls are C-04), Category (six values, FR-13; the AI suggestion is C-24), Location (C-05, C-06) with the public street or area (C-13), Description with the count "N / 500", the public-fields notice (C-13) and Submit. Messages appear next to each missing field (FR-17); a submission message says "not submitted" or "could not confirm" and offers Retry (FR-20). Leaving with content asks for confirmation (DP-06) | WF-03, WF-04, WF-09 |
| SCR-10 Report Submitted | Confirmation that the report was stored, with View the report (SCR-11) and Done (SCR-05) | WF-17 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report:** category, the category as submitted, optional description (at most 500 characters),
  location text, coordinates when available, location source, public street or area, status
  (Submitted), submission date and time.
- **Report Photo:** one to three photos, without embedded metadata (NFR-V1), within the NFR-P7
  limits.
- **Report History Entry:** the first entry, created with the report in the same submission
  (FR-18, FR-19; content defined by FR-58, C-29).
- **On the device:** nothing is saved for later sending (NFR-V6); the form lives only while the
  application stays open (NFR-C4).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | NFR-P2, NFR-P3 (submission time), NFR-P4 (feedback within 300 ms), NFR-P7 (stored-photo limits) |
| Reliability | NFR-R3 (a retried submission creates one report), NFR-R4 (15-second limit; photo uploads 30 s without progress or 120 s in total), NFR-R5 (submission works with the AI service off) |
| Weak or no connection | NFR-C2 (failed submission keeps data and can be retried), NFR-C3 (slow connection), NFR-C4 (no offline reporting; warning before leaving, DP-06) |
| Security | NFR-S7 (protected in transit), NFR-S8 (every value checked where the data is held) |
| Privacy | NFR-V1 (no embedded metadata in stored photos), NFR-V6 (nothing kept on the device for later sending) |
| Accessibility | NFR-A1 to NFR-A13 on SCR-06 and SCR-10, in particular labelled fields (NFR-A5), messages that say how to correct (NFR-A8) and reading order in both directions (NFR-A9) |
| Usability and languages | NFR-U1, NFR-U2, NFR-U5; FR-61 to FR-64 (C-28) |

## Edge cases (from the acceptance criteria and the requirements above)

- A fourth photo is not offered and the form states the maximum of three (AC-05.3).
- A 501st description character is not accepted and nothing is removed (AC-05.4).
- Several fields missing at once: each is named next to its own field (AC-06.4); a missing public
  street or area is named too (FR-17, AC-26.4).
- Submit pressed twice, or Retry after a lost confirmation: one report and one first history
  entry (AC-13.2, AC-13.3, AC-13.7).
- No connection when Submit is pressed: "not submitted" (AC-13.1); no answer in 15 seconds, or the
  connection lost after sending: "could not confirm" (AC-13.4, AC-13.7). The two messages are never
  swapped (FR-20).
- The service refuses one value, such as a photo above NFR-P7: nothing stored, the problem named,
  the form kept (AC-05.6).
- The session ends while the form is open: handled by FR-72 (C-01), not by Retry.
- Leaving New Report with unsent content asks for confirmation (AC-13.5); closing the application
  loses the form (NFR-C4).
- The AI service is off or unavailable: the Resident chooses a category and submits (NFR-R5,
  C-24).

## Scope

**In scope (Must):** the report form's content rules (FR-09, FR-13, FR-16), refusal of incomplete
reports (FR-17), storing a submitted report with its first history entry and the confirmation
(FR-18), exactly-once submission (FR-19) and the behaviour when storage cannot be confirmed
(FR-20).

**Out of scope**
- Taking, choosing, removing or replacing photos — C-04 (FR-10 to FR-12).
- Obtaining or typing the location — C-05, C-06; a map pin — C-07 (Should).
- The AI category suggestion — C-24; a suggested description — C-25 (Should).
- The public street or area and the public-fields notice — C-13 (FR-68, FR-69); C-03 only refuses
  submission while the street or area is missing (FR-17).
- Possible-duplicate suggestions — C-12 (Should); editing or withdrawing a submitted report — C-09
  (Should).
- Offline drafts sent later — C-30 (Could); not in this version (NFR-C4).

## Dependencies

- **C-01** (a signed-in Resident; FR-72); **C-04** (photos); **C-05**, **C-06** (location);
  **C-13** (public street or area, FR-68); **C-24** (category suggestion on the same form);
  **C-29** (history entries and server-side checks, FR-58 to FR-60); **C-08** (the new report
  appears in My Reports); **C-28** (three languages and right-to-left on SCR-06 and SCR-10).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Complete report form | A Resident fills in photos, category, location and description; incomplete submissions are refused with messages next to the fields | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 2 | Submit and confirm | A complete report is stored as Submitted with its first history entry, and Report Submitted appears | complete (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 3 | Reliable submission | Lost connections and timeouts keep the form, show the right message and never create a second report | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |

## Implementation (Sprint 01)

Built in the FixMyCity Flutter app (`lib/`, pull request #38). The MVP uses synthetic data, a simulated sign-in, a simulated device position and a simulated AI; the resident app and the municipal CRM share data through a local demo server (`tool/demo.sh`), which accepts the account and role that the app sends without checking them (see C-29). **Done** = the requirement as written in PRD v1.2 is met, shown by the tests listed or by the Try-it step; **Partial** = works with the gap stated below. Demo accounts: Resident `dana@example.com` / `resident123`, Operator `operator@example.com` / `operator123`.

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-09 | Done | One to three photos; a fourth is not offered | `lib/domain/rules.dart (maxPhotos)`, `lib/ui/screens/new_report_screen.dart` | `test/new_report_controller_test.dart` |
| FR-13 | Done | Exactly one of the six categories, chosen from a list | `lib/domain/models.dart`, `lib/ui/screens/new_report_parts.dart` | Try-it step; `test/widget_test.dart` (a report submitted with a category) |
| FR-16 | Partial | Optional description; the field stops at 500 characters | `lib/domain/rules.dart (maxTextLength)`, `lib/ui/screens/new_report_screen.dart` | `test/rules_test.dart` (501 characters refused) |
| FR-17 | Done | Each missing field named next to its field; nothing sent | `lib/domain/rules.dart`, `lib/state/new_report_controller.dart` | `test/rules_test.dart`, `test/new_report_controller_test.dart`, `test/widget_test.dart` |
| FR-18 | Done | Stored with its first history entry; Report Submitted confirmation | `lib/data/report_repository.dart`, `lib/ui/screens/new_report_parts.dart` | `test/report_repository_test.dart` |
| FR-19 | Done | One report per submission identifier, also when Submit is pressed twice or pressed again after a failure | `lib/data/report_repository.dart`, `lib/state/new_report_controller.dart` | `test/report_repository_test.dart`, `test/demo_server_test.dart` |
| FR-20 | Partial | When the demo server does not answer, the entries stay in the form, a message says the submission could not be confirmed, and pressing Submit again sends the same submission | `lib/ui/screens/new_report_screen.dart`, `lib/data/report_gateway.dart` | `test/demo_server_test.dart` (same submission stored once) |

**Try it:** Sign in as the Resident → New → add a photo, choose a category, set the location → Submit with a field missing (it is named next to the field), then complete it and submit: "Your report was submitted".

**Known gaps and deviations**

- The device position (FR-14, C-05) is simulated: "Use current location" always gives the same demo position and street, and no location permission is requested.
- Deviation: reports whose detected position lies outside the demo service area (Tiberias) are refused. PRD v1.2 has no such rule; it keeps the demo inside the area of the simulated address lookup.
- FR-16: the description is trimmed of leading and trailing spaces when stored, and the length is counted in text units, so some emoji count as two characters.
- FR-20 and AC-13.1: every failure to reach the server shows the same "could not confirm" message; there is no separate "not submitted" message and no Retry button (Submit is pressed again). The wait is 10 seconds, not the 15 seconds of NFR-R4, and the upload limits of NFR-R4 (30 and 120 seconds) are not built. Without the demo server the in-memory store cannot fail, so this path is shown only with the server.
- AC-05.6: a refusal by the service shows the general message "You are not allowed to do this." instead of naming the problem.

**Changes after Sprint 01 (2026-12-27)**

- "Use current location" now asks the device for its real position (D-169, C-05). The first gap above is closed; the demo place is a switch in Settings.
- A report whose chosen duplicate has just ended is kept as a problem of its own (D-164).

## Open questions

- [ ] OQ-11 — Which photo formats are accepted, and are the NFR-P7 limits confirmed by tests with
  real photos? (Affects AC-05.6.)
- [ ] The 15-second limit of NFR-R4 and the time targets NFR-P2 and NFR-P3 are *provisional*;
  they are confirmed by timed runs before the MVP review.
- [ ] OQ-13 — Are the photo-upload limits of NFR-R4 (30 seconds without progress, 120 seconds in
  total) confirmed by tests with real photos and networks?
- [ ] OQ-24 — Technical design questions that affect exactly-once submission (FR-19), such as how a
  report is identified before it is submitted; to be answered in the technical plan (the Sprint 01
  MVP uses a submission identifier created on the device).

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| A retry after a lost confirmation creates a second report | Medium | High | FR-19 and FR-20 (4): the same submission is sent again and recognised; tested by AC-13.2, AC-13.3, AC-13.7 |
| The form says "not submitted" when the report was in fact stored | Medium | Medium | FR-20 (2) and (3) separate "not submitted" from "could not confirm"; AC-13.7 |
| Large photos make submission slow on mobile networks | Medium | Medium | Planned: photos reduced to NFR-P7 before sending; NFR-P3 timed runs; upload limits of NFR-R4. Sprint 01: size reduction requested from the picker only; no timed runs or upload limits yet |
| Residents lose a long form by leaving or closing the application | Medium | Low | Warning before leaving (DP-06, AC-13.5), built after the first Sprint 01 review: leaving New Report with entries asks first and the Resident can stay; no offline drafts in this version (NFR-C4) |

## Traceability

| Item | Links |
|---|---|
| Goals | G-1, G-2, G-7, G-8 (PRD v1.2 Appendix A; G-7 and G-8 through the reporting flow) |
| Requirements | FR-09, FR-13, FR-16 to FR-20 (owned); FR-10 to FR-12, FR-14, FR-15, FR-22 to FR-33, FR-58, FR-68, FR-69, FR-72 (referenced) |
| Stories | US-05 (shared with C-04), US-06 (shared with C-06), US-13 |
| Acceptance criteria | AC-05.1 to AC-05.4, AC-05.6, AC-06.1, AC-06.2, AC-06.4, AC-06.5, AC-13.1 to AC-13.7 |
| Screens / wireframes | SCR-06 / WF-03, WF-04, WF-09; SCR-10 / WF-17 |
| Decisions | D-137 (criterion ownership), DP-06 (warning before leaving) |
| Open questions | OQ-11, OQ-13, OQ-24; 1 open team question without a PRD number (listed under Open questions) |

---
*Status: Implemented with stated gaps in the Sprint 01 MVP. The requirements are those of PRD v1.2; gaps are listed under Implementation.*
