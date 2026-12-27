# C-24 AI category suggestion — Feature PRD

| Item | Value |
|---|---|
| Feature | C-24 — AI category suggestion from the photo, confirmed by the Resident, with manual fallback |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-08, FR-23, FR-24, FR-25, FR-26, FR-27, FR-28, FR-29, FR-30, FR-31, FR-32 |
| Owned acceptance criteria (D-137) | AC-09.1 to AC-09.7, AC-10.1 to AC-10.7, AC-11.1 to AC-11.6, AC-12.1 to AC-12.5 (25) |
| Referenced, owned elsewhere | FR-13 the six categories, FR-17 category required (C-03); FR-10 the first photo (C-04); FR-44 "AI Suggested" shown to Operators (C-17); FR-53 Operator category correction (C-20, Should); FR-33 description suggestion (C-25, Should); FR-73 priority suggestion (C-27, Should); FR-57 AI duplicate detection (C-26, Could) |
| Screens and wireframes | SCR-06 New Report (WF-03, WF-04, WF-09), SCR-07 AI Explanation (WF-15), SCR-04 Settings — AI suggestions switch (WF-14) |
| Responsible student | **Fdl Abo Shaheen** — specification and development (Sprint 01, 2026-12-13). |
| Specification | [`specs/C-24-ai-category/spec.md`](../../../../specs/C-24-ai-category/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | Implemented with stated gaps in the Sprint 01 MVP — see [Implementation](#implementation-sprint-01) |

## Problem

PRD Section 2 describes a Resident who "confirms a category that the application suggests from
the photo", and Section 11.4 defines how the AI suggestion is used. C-24 sends only the report's first photo, without embedded
metadata, for analysis (FR-31); shows the result labelled "AI Suggestion" with no confidence value
(FR-25); and makes it the category only when the Resident accepts it (FR-26). US-09 asks that AI is
used "only with my agreement", and US-11 that "AI problems never stop my report", so C-24 also
requires consent before the first analysis, a Settings switch, a 10-second limit, a manual fallback
and a record of what was suggested and decided (FR-08, FR-23, FR-28, FR-29, FR-32).

## Evidence

- Assumption — needs validation via the AI evaluation of Section 11.5 (G-6: at least 80 correct
  suggestions on 100 photographs, *provisional*; nothing measured yet) and the usability session at
  stage I-10. No interviews were held (OQ-20).

## Users

- **Resident** — accepts or declines the AI explanation, receives a suggestion on New Report, accepts
  or changes it, and can switch AI suggestions off in Settings.
- **Municipal Operator** — sees whether a category came from an accepted suggestion (shown by C-17).
- **Not for:** Guests (no reports, no AI use).

## Hypothesis

We believe **a labelled AI category suggestion from the first photo, used only with consent and
always optional** will **make reporting quicker without taking the decision from the Resident** for
**Residents who allow AI analysis**.
We'll know we're right when **all 25 owned acceptance criteria pass, the evaluation set reaches at
least 80 correct suggestions out of 100 (G-6), and 100% of scripted submissions still succeed with
the AI service switched off (NFR-R5)**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 25 of 25 | Acceptance tests | D-137 |
| Correct suggestions on the evaluation set | At least 80 of the 100 photographs in the five named categories (*provisional*) | Section 11.5 method | G-6 |
| Analysis time | Ends within 10 seconds, with or without a result | Test with a delayed AI answer | NFR-P6 |
| Submissions with the AI service off | 100% succeed | Scripted runs | NFR-R5 |
| AI requests made while AI suggestions are off or the explanation is not accepted | 0 | Inspection of requests | NFR-V4 |
| AI answers outside the permitted values that are shown or stored | 0 | Test with invalid answers (AC-11.3) | NFR-S4 |

## Functional requirements (owned)

Quoted from PRD v1.2 Sections 8.1 and 8.3. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-08 | A Resident can switch AI suggestions off and on in Settings. While they are off, no photo is sent for AI analysis. | Resident |
| FR-23 | (1) Before a Resident's first AI analysis, and again each time they switch AI suggestions back on, the application explains that the first photo will be sent to an external AI service, for what purpose, and that the result is a suggestion and not a verified decision, and offers Accept and Decline.<br>(2) Once C-25 and C-27 are built, the explanation also states that the same photo is used, on request, to suggest a description (FR-33) and to suggest to Operators how urgent the issue looks (FR-73).<br>(3) The explanation has a version number; when its wording changes, it is shown again before the next analysis.<br>(4) Declining switches AI suggestions off (FR-08) and returns to the form with manual category selection. | Resident |
| FR-24 | When AI suggestions are on and the explanation has been accepted, adding the first photo to a report starts one AI analysis of that photo without further action. The second and third photos are never sent for analysis. | Resident |
| FR-25 | An AI analysis returns exactly one of the six categories or "No Suggestion". A returned category is shown with the label "AI Suggestion" and without any confidence value or percentage. | Resident |
| FR-26 | An AI suggestion becomes the report's category only when the Resident accepts it (DP-01). It never replaces a category the Resident has already selected; in that case it is shown separately as a suggestion. No AI result submits a report. | Resident |
| FR-27 | While an AI analysis is running, the form shows that analysis is in progress, and every field, including the category, stays usable. | Resident |
| FR-28 | A category analysis ends after at most 10 seconds. A report has at most two category analyses. The first starts automatically (FR-24). The second starts only when the Resident asks for it, and is offered only if the Resident has not selected a category and either the first analysis produced no category or the first photo has since been changed. | Resident |
| FR-29 | When an analysis produces no category (time limit reached, AI service unavailable, no connection, an answer that is not one of the seven permitted values, or "No Suggestion"), the application shows a message that no suggestion is available, leaves the form and photos unchanged, and lets the Resident select a category and submit. Nothing is displayed as an AI suggestion unless a permitted category was returned. | Resident |
| FR-30 | When the first photo is removed or replaced, the suggestion made for the earlier photo is cleared, a result that arrives later for the earlier photo is discarded, a category the Resident selected manually is kept (a category set by accepting the earlier suggestion: DP-02), and the limit of two analyses per report is not reset. | Resident |
| FR-31 | Only the first photo, with its embedded metadata removed, is sent for AI analysis. The Resident's name, email address, telephone number, account identifier, location and description are not sent to the AI service. | Resident |
| FR-32 | For each report the application records the AI-suggested category (if any) and when it was returned, whether the Resident accepted or changed it and when, and the category the Resident submitted and when. A later correction by an Operator (FR-53) never changes the recorded submitted category. | Resident |

**Referenced, owned elsewhere:** FR-13 and FR-17 (C-03) — the six categories and refusing a report
without a category; FR-10 (C-04) — adding the first photo; FR-44 (C-17) — Operators see "AI
Suggested"; FR-53 (C-20, Should) — an Operator correction never changes the recorded submitted
category; FR-33 (C-25, Should) and FR-73 (C-27, Should) — further AI tasks named in the explanation
once built; FR-57 (C-26, Could).

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.3.

**US-09 — Decide whether AI may analyse my photo** · FR-08, FR-23, FR-31 · SCR-07, SCR-04
*As a Resident, I want to be told what happens to my photo and to refuse if I prefer, so that AI is
used only with my agreement.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-09.1 | H | A Resident has never used AI analysis and AI suggestions are on | They add the first photo | AI Explanation (SCR-07) appears before any photo is sent, saying that the first photo goes to an external AI service, why, and that the result is only a suggestion, with Accept and Decline | C-24 |
| AC-09.2 | H | AI Explanation is shown | They accept | The analysis starts; the explanation does not appear for their next reports | C-24 |
| AC-09.3 | X | AI Explanation is shown | They decline | No photo is sent; AI suggestions are off in Settings; the form continues with manual category selection | C-24 |
| AC-09.4 | X | AI suggestions are off | They add a photo | No analysis starts and no explanation appears | C-24 |
| AC-09.5 | X | The Resident switches AI suggestions back on | They add the first photo of a report | AI Explanation appears again before any photo is sent | C-24 |
| AC-09.6 | H | An analysis is requested | The request is inspected in a test | It contains the first photo without embedded metadata and no name, email address, telephone number, account identifier, location or description | C-24 |
| AC-09.7 | E | The Resident presses Accept on AI Explanation, but the acceptance cannot be saved (no connection) | The analysis would start | No photo is sent; a message says AI suggestions need a connection; the form continues with manual selection, and the explanation is shown again before the next analysis | C-24 |

**US-10 — Get a category suggestion and stay in control** · FR-24 to FR-27, FR-32 · SCR-06
*As a Resident, I want a suggested category that I can accept or change, so that reporting is
quicker and the choice stays mine.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-10.1 | H | AI suggestions are on and the explanation was accepted | The Resident adds the first photo and "Road and potholes" is returned within 10 seconds | "Road and potholes" is shown with the label "AI Suggestion" and no percentage; pressing Accept sets it as the category | C-24 |
| AC-10.2 | H | A suggestion is shown | The Resident chooses another category | The chosen category is used, and the report records that the suggestion was changed | C-24 |
| AC-10.3 | X | An analysis is running and the Resident has already selected "Sidewalks" | The result "Road and potholes" arrives | The category stays "Sidewalks"; the result is shown separately as a suggestion | C-24 |
| AC-10.4 | X | A suggestion is shown but not accepted, and no category is selected | The Resident presses Submit | Nothing is submitted; a message says a category is required (FR-17) | C-24 |
| AC-10.5 | X | The first photo was analysed | The Resident adds a second and a third photo | No analysis is started for them | C-24 |
| AC-10.6 | H | An analysis is running | The Resident edits the description or the location | The fields respond normally and a progress indication is visible | C-24 |
| AC-10.7 | E | A suggestion is shown and the connection is then lost | The Resident accepts it | The category is set in the form; the suggestion, its outcome and their times are stored with the report when it is submitted (FR-32) | C-24 |

**US-11 — Continue when AI cannot help** · FR-28, FR-29 · SCR-06
*As a Resident, I want to continue manually when no suggestion arrives, so that AI problems never
stop my report.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-11.1 | E | An analysis is running | No result arrives within 10 seconds | The analysis ends; a message says no suggestion is available; photos and fields are unchanged; the Resident can select a category and submit | C-24 |
| AC-11.2 | E | An analysis returns "No Suggestion" | The result arrives | The same message is shown; Try again is offered if the Resident has not selected a category | C-24 |
| AC-11.3 | E | The AI service returns a value that is not one of the seven permitted values | The result arrives | It is treated as no suggestion; nothing is shown as an AI suggestion | C-24 |
| AC-11.4 | X | Two analyses were already made for this report | The first photo is changed, or the Resident looks for Try again | Try again is not offered and no third analysis starts | C-24 |
| AC-11.5 | E | The device has no connection | The Resident adds the first photo | The message that no suggestion is available is shown; manual selection and the rest of the form work | C-24 |
| AC-11.6 | H | The first analysis returned "No Suggestion" and no category is selected | The Resident presses Try again and a category is returned | It is shown as an AI Suggestion that can be accepted (FR-28) | C-24 |

**US-12 — Replace the first photo** · FR-28, FR-30 · SCR-06
*As a Resident, I want a suggestion to match the photo I actually submit, so that an old result
never ends up on my report.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-12.1 | X | A suggestion is shown for photo A and no category is selected | The Resident replaces photo A with photo B | The suggestion is cleared; Try again is offered if one analysis remains | C-24 |
| AC-12.2 | X | An analysis of photo A is running | The Resident replaces photo A, and the result for A arrives afterwards | The result is discarded and never shown | C-24 |
| AC-12.3 | X | The Resident selected a category manually | They replace the first photo | The selected category is kept and no analysis is offered | C-24 |
| AC-12.4 | H | A suggestion for photo A was accepted | The Resident replaces photo A with photo B and the second analysis returns a category | The earlier category is cleared (DP-02) and the new suggestion is shown for photo B | C-24 |
| AC-12.5 | E | Photo A was replaced and the second analysis reaches the time limit | The result is due | No suggestion is shown, the Resident selects a category, and no third analysis is offered | C-24 |

**Criteria owned elsewhere that also verify C-24:** AC-15.4 (Operators see "AI Suggested" and the
suggested category, C-17); AC-24.3 (AI results announced to assistive technology without moving
focus, X-01); AC-22.1 (an Operator correction keeps the submitted category recorded, C-20, Should);
AC-28.5 (no priority analysis when AI suggestions were off, C-27, Should).

## Screens

| Screen | C-24 content | Wireframe |
|---|---|---|
| SCR-07 AI Explanation | Before the first analysis and after AI suggestions are switched back on: what is sent (the first photo, without embedded metadata), what is not sent, why, and that the result is only a suggestion; Accept and Decline. Shown again when its version changes | WF-15 |
| SCR-06 New Report — category | Progress indication while an analysis runs, with every field usable; the suggestion labelled "AI Suggestion" with no percentage, with Accept and Choose another; a suggestion shown separately when a category is already selected; "no suggestion is available" with Try again within the two-analysis limit; manual selection of the six categories always available. In right-to-left layouts the form is mirrored (WF-09) | WF-03, WF-04, WF-09 |
| SCR-04 Settings — AI suggestions | The switch that turns AI suggestions off and on (switching on shows the explanation again before the next analysis) | WF-14 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **User Profile:** AI suggestions on or off, and which version of the AI explanation was accepted.
- **Report:** the AI-suggested category with the time it was returned and its outcome (accepted or
  changed, and when), the category as submitted and when (FR-32). An Operator correction (C-20)
  never changes the category as submitted.
- **Sent to the AI service (through the server-side AI relay, EXT-5):** the first photo only, with
  embedded metadata removed; no name, email address, telephone number, account identifier,
  location or description (FR-31, NFR-V2). Nothing else leaves for the AI service. The request from
  the application to the relay is made as the signed-in Resident, so that the relay can check consent
  and the limits (NFR-S6, NFR-S9); only the sanitised photo goes on to the AI service.

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | NFR-P6 (an analysis ends within 10 seconds) |
| Reliability and connection | NFR-R5 (submission works with the AI service off), NFR-C5 (no connection: treated as "no suggestion") |
| Security | NFR-S3 (no AI access key in the application or on the device), NFR-S4 (answers outside the permitted output discarded), NFR-S6 (the relay accepts category requests only from signed-in Residents and enforces two analyses per report), NFR-S9 (at most 20 analyses per account per day, *provisional*) |
| Privacy | NFR-V1 (no metadata in photos sent for analysis), NFR-V2 (nothing identifying in a request), NFR-V4 (no request without the switch on and the current explanation accepted), NFR-V5 (the service's terms must exclude training on submitted photos) |
| Accessibility | NFR-A6 (AI results announced without moving focus), NFR-A10 (focus inside AI Explanation), NFR-A7 |
| Languages | FR-61 to FR-64 (C-28): explanation and labels in three languages |

## Edge cases (from the acceptance criteria and the requirements above)

- Declining the explanation switches AI suggestions off and continues with manual selection
  (AC-09.3); acceptance that cannot be saved sends no photo (AC-09.7).
- A category already selected is never replaced; the result is shown separately (AC-10.3).
- Suggestion shown but not accepted and no category: Submit is refused (AC-10.4).
- Second and third photos are never analysed (AC-10.5).
- Timeout, "No Suggestion", invalid value or no connection: "no suggestion is available", form
  unchanged (AC-11.1, AC-11.2, AC-11.3, AC-11.5).
- Two analyses already made: no Try again and no third analysis (AC-11.4, AC-12.5).
- First photo replaced: the old suggestion is cleared, a late result is discarded, a manual category
  is kept, an accepted suggestion's category is cleared (AC-12.1 to AC-12.4, DP-02).
- The daily limit of 20 analyses is reached: treated as "no suggestion" (NFR-S9).
- The explanation's wording changes: shown again before the next analysis (FR-23 (3)).

## Scope

**In scope (Must):** the Settings switch (FR-08), the explanation and consent (FR-23), the automatic
first analysis (FR-24), the labelled suggestion without confidence (FR-25), Resident control
(FR-26), usable form during analysis (FR-27), the time limit and two analyses (FR-28), the fallback
(FR-29), photo replacement (FR-30), data minimisation (FR-31) and the record of suggestion and
decision (FR-32), including the server-side AI relay for the category task (EXT-5) and the
evaluation of Section 11.5.

**Out of scope**
- Description suggestion — C-25 (Should); priority suggestion — C-27 (Should); AI duplicate
  detection — C-26 (Could).
- Showing a confidence value or percentage — excluded by FR-25.
- Choosing the AI service and model — OQ-05 (technical decision, not a requirement).

## Dependencies

- **C-03** (the form and FR-17); **C-04** (first photo, metadata removal); **C-02** (Settings
  screen); **C-17** (Operators see "AI Suggested"); **C-29** (server-side checks); **C-28** (three
  languages); **EXT-5** AI relay and **EXT-6** AI service (provider not yet chosen, OQ-05).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Consent and control | The explanation with Accept and Decline and the Settings switch govern whether any photo is sent | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 2 | Suggestion on the form | The first photo produces a labelled suggestion the Resident accepts or changes, while the form stays usable | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 3 | Fallback and limits | Timeouts, invalid answers and no connection lead to manual selection; at most two analyses per report; photo replacement handled | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 4 | Record and evaluation | Suggestion and decision recorded per report; the evaluation set measured against G-6 | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |

## Implementation (Sprint 01)

Built in the FixMyCity Flutter app (`lib/`, pull request #38). The MVP uses synthetic data, a simulated sign-in, a simulated device position and a simulated AI; the resident app and the municipal CRM share data through a local demo server (`tool/demo.sh`), which accepts the account and role that the app sends without checking them (see C-29). **Done** = the requirement as written in PRD v1.2 is met, shown by the tests listed or by the Try-it step; **Partial** = works with the gap stated below. Demo accounts: Resident `dana@example.com` / `resident123`, Operator `operator@example.com` / `operator123`.

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-08 | Done | AI suggestions switch in Settings; while it is off no analysis starts | `lib/ui/screens/settings_screen.dart`, `lib/state/app_state.dart` | `test/new_report_controller_test.dart` (no analysis while AI is not allowed); Try-it step for the switch |
| FR-23 | Partial | The AI explanation appears before the first analysis; Accept starts it; Decline switches AI off and the form continues manually | `lib/ui/screens/new_report_parts.dart (AiExplanationScreen)`, `lib/state/app_state.dart` | `test/app_state_test.dart`, `test/widget_test.dart`, `test/new_report_controller_test.dart` |
| FR-24, FR-25, FR-27 | Done | Automatic analysis of the first photo; "AI Suggestion" label with no percentage; the form stays usable meanwhile | `lib/state/new_report_controller.dart`, `lib/ui/screens/new_report_parts.dart` | `test/new_report_controller_test.dart`, `test/widget_test.dart` |
| FR-26 | Done | Accept or choose another category; a category already chosen is never replaced: the suggestion is shown separately, with no Accept button, and Accept in the controller does nothing then | `lib/state/new_report_controller.dart (acceptSuggestion)`, `lib/ui/screens/new_report_parts.dart (_SuggestionCard)` | `test/new_report_controller_test.dart`, `test/ai_suggestion_accept_test.dart` |
| FR-28 | Partial | At most two analyses per report (Try again once); the simulated service stops an analysis after 10 seconds | `lib/state/new_report_controller.dart`, `lib/data/ai_service.dart (aiTimeLimit)` | `test/new_report_controller_test.dart` (two analyses at most) |
| FR-30 | Done | Replacing or removing the first photo clears the suggestion and ignores a late result | `lib/state/new_report_controller.dart` | `test/new_report_controller_test.dart` |
| FR-29 | Partial | When the simulated AI service is switched off, "No AI suggestion is available" is shown and the category is chosen manually | `lib/state/new_report_controller.dart`, `lib/data/ai_service.dart` | Try-it step |
| FR-31 | Partial | Only the first photo is used; the analysis is simulated on the device, so no photo is sent to an AI service | `lib/data/ai_service.dart` | — |
| FR-32 | Partial | The suggested category and its time, whether the submitted category is the accepted suggestion, and the submitted category are stored with the report; Operators see "AI Suggested" | `lib/domain/models.dart (AiRecord)`, `lib/data/report_repository.dart` | `test/report_repository_test.dart` (accepted flag and submitted category) |

**Try it:** Sign in as the Resident → New → add the pothole sample → accept the AI explanation → "AI Suggestion: Road and potholes" → Accept. Then go to Settings → Demo controls → switch "Simulated AI service is available" off, start a new report and add a sample photo: "No AI suggestion is available", and the category is chosen manually.

**Known gaps and deviations**

- The AI is simulated per sample photo: no AI provider is chosen yet (OQ-05), so there is no AI relay (EXT-5) and no daily limit (NFR-S9). The simulation answers after about 1.4 seconds, never returns an invalid value and does not react to a lost connection. Switching the simulated service off shows only the "service unavailable" fallback; no test or demo step exercises the 10-second limit of FR-28, and FR-29 (no connection) and AC-11.5 are not built.
- FR-23: the explanation has no version number, the acceptance is kept for the signed-in session only (it is asked again after the next sign-in), and AC-09.7 (acceptance that cannot be saved) does not arise because nothing is saved to a server.
- FR-32: the time of the Resident's decision is not stored, and "changed" is recorded only as "not the accepted suggestion".

**Changes after Sprint 01 (2026-12-27)**

- FR-28, FR-29, AC-11.5: an error, no connection or no answer within 10 seconds now always ends in "No AI suggestion is available", for any provider. Code: `lib/data/ai_service.dart (AiGuard)`; tests: `test/ai_guard_test.dart`.
- NFR-S4: only the exact name of one of the six categories is accepted as an answer.
- The AI is still simulated. How a provider is chosen: [ADR-0003](../../../architecture/adr/0003-ai-provider.md).

## Open questions

- [ ] OQ-05 — Which AI service and model, and do its published terms satisfy NFR-V5 for the tier
  used?
- [ ] OQ-06 — What budget, if any, is approved for the AI service, and what happens when it is used
  up?
- [ ] OQ-24 — How the AI relay enforces its limits, including whether 20 analyses per day (NFR-S9)
  suits the chosen service.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| The AI service suggests wrong categories too often | Medium | Medium | Suggestion only; Resident decides (FR-26); measured on the evaluation set before choosing a service (Section 11.5) |
| A photo shows faces or number plates | Medium | Medium | Only the first photo, without metadata, and only with consent (FR-23, FR-31); the service's terms checked (NFR-V5) |
| The AI service is slow or down during the demonstration | Medium | Low | 10-second limit and manual fallback (FR-28, FR-29); NFR-R5 tested |
| Cost or quota of the AI service is exceeded | Low | Medium | Two analyses per report and 20 per day (NFR-S6, NFR-S9); budget question OQ-06 |

## Traceability

| Item | Links |
|---|---|
| Goals | G-1, G-6, G-7, G-8 (PRD v1.2 Appendix A; G-7 and G-8 through the reporting flow) |
| Requirements | FR-08, FR-23 to FR-32 (owned); FR-10, FR-13, FR-17, FR-33, FR-44, FR-53, FR-57, FR-73 (referenced) |
| Stories | US-09, US-10, US-11, US-12 |
| Acceptance criteria | AC-09.1 to AC-09.7, AC-10.1 to AC-10.7, AC-11.1 to AC-11.6, AC-12.1 to AC-12.5 |
| Screens / wireframes | SCR-06 / WF-03, WF-04, WF-09; SCR-07 / WF-15; SCR-04 / WF-14 |
| Decisions | D-137 (criterion ownership), DP-01 (suggestion not pre-selected), DP-02 (accepted category cleared when the first photo is replaced) |
| Open questions | OQ-05, OQ-06, OQ-24 |

---
*Status: Implemented with stated gaps in the Sprint 01 MVP. The requirements are those of PRD v1.2; gaps are listed under Implementation.*
