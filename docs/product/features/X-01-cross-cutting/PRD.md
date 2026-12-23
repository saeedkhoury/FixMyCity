# X-01 Cross-cutting requirements — Feature PRD

| Item | Value |
|---|---|
| Feature | X-01 — Cross-cutting: accessibility (US-24) and the non-functional requirements of PRD Section 13 |
| Priority | Must (applies to every feature; NFR-U4 is Should: owned by X-01 under D-139 and delivered by C-32) |
| Owned requirements | All 59 non-functional requirements of PRD Section 13 (NFR-P1 to NFR-P8, NFR-R1 to NFR-R5, NFR-C1 to NFR-C5, NFR-S1 to NFR-S9, NFR-V1 to NFR-V9, NFR-A1 to NFR-A13, NFR-U1 to NFR-U7, NFR-L1, NFR-Q1, NFR-Q2); no functional requirement (team decision D-139) |
| Owned acceptance criteria (D-137) | AC-24.1 to AC-24.6 (6) |
| Referenced, owned elsewhere | Every feature PRD lists the NFRs that apply to it and references this document |
| Screens and wireframes | All Must-have screens |
| Lead | Both team members (testing, translations and quality) — PRD Section 1 |
| Specification | [`specs/X-01-cross-cutting/spec.md`](../../../../specs/X-01-cross-cutting/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them and adds nothing new |
| Status | DRAFT — requirements only; technical plan pending |

## Problem

Some qualities apply to every feature: response times, behaviour on a weak connection, security,
privacy, accessibility, languages and testing. PRD Section 13 defines them as 59 non-functional
requirements, and US-24 covers accessibility. X-01 holds them in one place (D-139), so every
feature refers to the same targets.

## Evidence

- Assumption — **nothing in PRD Section 13 has been measured yet** (PRD Section 13). Targets marked
  *Provisional* are confirmed by measurement; *Approved* ones were approved by the team.
- Accessibility targets cite WCAG 2.2 [S15] and the Flutter accessibility guidance [S16] where a
  published criterion was checked (PRD Section 13.6).

## Users

- **Everyone** — Guests, Residents and Municipal Operators; US-24 focuses on Residents who use large
  text, a screen reader, reduced motion or reduced transparency.

## Hypothesis

We believe **one shared set of measurable quality targets** will **make every screen fast enough,
reliable, private, secure and accessible** for **all users**.
We'll know we're right when **all six owned acceptance criteria pass and every non-functional
requirement that can be tested in the available environments passes, with untestable ones listed as
not verified (G-5, OQ-23)**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 6 of 6 | Accessibility tests and walk-throughs | D-137 |
| Accessibility requirements passing on Must-have screens | 100% of NFR-A1 to NFR-A13 that can be tested; the rest listed | Tests and reviews per requirement | G-5 |
| Non-functional requirements with recorded evidence | 59 of 59, each passed, failed or listed as not verified | Test report | MVP definition, PRD Section 7.2 |
| Business-logic test coverage | At least 80% | Coverage report | NFR-Q1 |

## Measurement conditions

From PRD Section 13 (quoted): "Time targets are measured on a documented **reference network of at
least 10 Mbps download and 2 Mbps upload**, with photos of about 1 MB each as stored (NFR-P7) unless a
requirement says otherwise. For each measurement the device or emulator, operating system,
application build, network conditions, amount of data and photo sizes are recorded; measurements are
repeated, and successful responses are reported separately from timeouts and failures."

The MVP is complete only with all non-functional requirements met, except NFR-U4 (Should-have) and
NFR-U6 and NFR-U7, which are measured with test users at stage I-10; a check that needs a physical
device that is not available is listed as not verified (PRD Section 7.2, G-5, OQ-23).

## Non-functional requirements (owned)

Quoted from PRD v1.2 Section 13. The wording of the PRD is authoritative.

### Performance (PRD 13.1)

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-P1 | Within 3 seconds of signing in, My Reports shows the account's reports and any of them can be opened, for an account with 20 reports | Timed runs on the reference network | Provisional |
| NFR-P2 | Submitting a report with one photo completes within 10 seconds, from pressing Submit to the confirmation (any AI wait excluded) | Timed runs | Provisional |
| NFR-P3 | Submitting a report with three photos completes within 20 seconds; with three photos at the maximum size of NFR-P7 (2 MB each), within 40 seconds | Timed runs | Provisional |
| NFR-P4 | Every press shows visible feedback within 300 milliseconds | Timed runs and screen recording | Provisional |
| NFR-P5 | The latest status is visible within 5 seconds of opening or refreshing My Reports | Timed runs after an Operator change | Provisional |
| NFR-P6 | An AI analysis ends within 10 seconds, with or without a result | Test with a delayed AI answer | Approved |
| NFR-P7 | A stored photo is at most 1,600 pixels on its longest side and at most 2 MB, in one standard photo format | Inspection of stored photos; the values are confirmed with representative photos first (OQ-11) | Provisional |
| NFR-P8 | City Reports and Operator Reports show their first 20 reports within 3 seconds of opening, and load the next 20 when the end of the list is reached, for a list of 500 reports | Timed runs with seeded data | Provisional |

*Mainly applies to:* C-03, C-04 (submission), C-08, C-10 (My Reports), C-13, C-15 (lists), C-24 (AI
analysis); NFR-P4 to every screen.

### Reliability (PRD 13.2)

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-R1 | No crash in five consecutive runs of the scripted end-to-end scenario on each platform | Scripted runs on the emulator and the simulator | Provisional |
| NFR-R2 | A status change and its history entry are saved together or not at all | Test with a forced failure between the two (AC-16.5) | Approved |
| NFR-R3 | A repeated or retried submission creates exactly one report | AC-13.2 and AC-13.3 | Approved |
| NFR-R4 | A request that receives no response for 15 seconds ends with an error and Retry. A photo upload is not stopped only because 15 seconds have passed: it ends with an error and Retry after 30 seconds without progress or 120 seconds in total (*provisional*, OQ-13) | Test with a blocked and a throttled connection | Provisional |
| NFR-R5 | With the AI service switched off in a test, 100% of scripted report submissions still succeed | Scripted runs | Approved |

*Availability and backup* (PRD 13.2, quoted): "No uptime, recovery-time or backup target is set. The
demonstration runs on free-tier or local services with sample data, and nobody depends on it; a real
deployment would need such targets and would define them with the municipality."

*Mainly applies to:* C-03 (NFR-R3, NFR-R4), C-18 and C-29 (NFR-R2), C-24 (NFR-R5); NFR-R1 to the whole
application.

### Weak or no internet connection (PRD 13.3)

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-C1 | Without a connection, every screen that needs stored data shows a connection-error state with Retry, and never presents data as current | AC-14.5, AC-15.6 with the connection off | Approved |
| NFR-C2 | A submission that fails keeps the entered data and photos while the application stays open, and can be retried without creating a second report; the only exception is an ended sign-in session (FR-72) | AC-13.1 to AC-13.4, AC-13.7, AC-02.6 | Approved |
| NFR-C3 | On a connection slower than the reference network the time targets NFR-P1 to NFR-P5 do not apply, but NFR-P6, NFR-R4, NFR-C1 and NFR-C2 still hold | One scripted run on a slowed connection; the settings used are recorded with the result | Approved (26 November 2026) |
| NFR-C4 | This version has no offline reporting: a report is sent only while connected, and a form that was not submitted is lost if the application is closed. The Resident is warned before leaving such a form (DP-06) | AC-13.5 | Approved; warning confirmed (DP-06) |
| NFR-C5 | Without a connection, AI analysis is treated as "no suggestion" and manual reporting continues | AC-11.5 | Approved |

*Mainly applies to:* C-03 (NFR-C2, NFR-C4), C-24 (NFR-C5); NFR-C1 to every screen that needs stored
data.

### Information security (PRD 13.4)

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-S1 | 100% of the forbidden requests in AC-19.1 to AC-19.7, AC-27.4 and AC-28.4 are refused where the data is held, not only hidden in the interface | Automated authorisation tests that send the requests directly | Approved |
| NFR-S2 | No user can change their own role; Operator accounts exist only when the team provides them | AC-19.3; review of the registration flow | Approved |
| NFR-S3 | The access key of the AI service is not present in the application package or in any data sent to the device | Inspection of the built package and of network traffic | Approved |
| NFR-S4 | 100% of AI answers outside the permitted output of their task (EXT-5) are discarded before they are stored or shown | Test with invalid answers for each task (AC-11.3, AC-23.2, AC-28.3) | Approved |
| NFR-S5 | A report photo is served only to its owner and to Operators; it has no public address | AC-19.5 | Approved |
| NFR-S6 | The AI relay accepts category and description requests only from signed-in Residents, and priority requests only from the data service, and enforces the per-report limits of EXT-5 itself: two category analyses and two description requests for each report being created (identified before it is submitted), and one priority analysis per first photo. A request beyond a limit is refused even if the application asks | Direct requests to the relay | Approved; mechanism TBD (OQ-24) |
| NFR-S7 | All data exchanged between the application and its services is protected in transit | Inspection of network traffic | Approved (DP-08) |
| NFR-S8 | Every value received is checked where the data is held, not only in the application: one to three photos within the NFR-P7 limits, a category from the six, a location and a street or area that are not empty, a description and notes of at most 500 characters, a rejection or hiding reason, and only the allowed status changes | Automated tests that send invalid values directly | Approved |
| NFR-S9 | The AI relay accepts at most 20 analyses per account per day, across all tasks, counting a priority analysis against the report's owner (*provisional*; confirmed against the chosen service's limits, OQ-24); requests beyond the limit are treated as "no suggestion" | Direct requests beyond the limit are refused | Provisional |

*Mainly applies to:* C-29 (NFR-S1, NFR-S2), C-04 and C-17 (NFR-S5), C-24 and C-27 (NFR-S3, NFR-S4,
NFR-S6, NFR-S9), C-03 and every form (NFR-S8); NFR-S7 to all data exchange.

### Privacy (PRD 13.5)

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-V1 | Embedded metadata, including location data, is absent from 100% of stored photos and of photos sent for AI analysis | Test with sample photos that contain location metadata | Approved |
| NFR-V2 | An AI request contains the first photo and nothing that identifies the Resident | AC-09.6 | Approved |
| NFR-V3 | No screen and no data returned to an Operator account contains a Resident's email address or any other account detail except the display name. Text and photos that a Resident adds to a report are shown as provided; the application does not inspect them (FR-69, RISK-11) | AC-15.2; inspection of returned data | Approved |
| NFR-V4 | No photo is sent for any AI task unless its owner has AI suggestions on and has accepted the current AI explanation; with AI suggestions off, zero AI requests are made for that Resident's reports, including after submission (FR-73) | AC-09.3, AC-09.4, AC-28.5 and AC-28.8 with request counting | Approved |
| NFR-V5 | The AI service is used only on terms under which submitted photos are not used to train models; this is checked against the service's published terms for the tier actually used | Written check of the terms before the service is chosen (OQ-05) | Approved |
| NFR-V6 | The device keeps only the sign-in session and the selected language; no report is saved on the device for later sending in this version | Inspection of device storage after use | Approved |
| NFR-V7 | Reports, photos and history are deleted or made anonymous 12 months after a final status; an account after 24 months without sign-in or when its owner asks, with the effects of FR-74; all demonstration data at the end of the course (DP-12, Section 11.1) | A test with shortened periods that checks what is deleted and what is kept (AC-01.7, AC-01.8) | Approved (DP-12) |
| NFR-V8 | 100% of the data returned for City Reports, and of any data returned to a request without an account, contains only the public fields of FR-67 | AC-19.8; inspection of returned data | Approved |
| NFR-V9 | The handling of personal data (email address, display name, photos, positions, reports) is designed to follow Israel's Protection of Privacy Law, 5741-1981, as amended by Amendment No. 13 (in force since 14 August 2025) [S25]: only the data needed for reporting is collected, users are told what is collected and why, and a privacy review is done before any real deployment. This is a design goal and not legal advice; a real deployment's legal duties belong to its operator and are outside this course project | Written check of NFR-V1 to NFR-V8 and of the Create Account and AI explanation texts before the final demonstration | Approved |

*Mainly applies to:* C-04 (NFR-V1), C-24 and C-27 (NFR-V2, NFR-V4, NFR-V5), C-17 (NFR-V3), C-01 and
C-14 (NFR-V7), C-13 (NFR-V8); NFR-V6 and NFR-V9 to the whole application.

### Accessibility (PRD 13.6)

From PRD 13.6 (quoted): "The requirements follow the team's approved list. Where a published
criterion was checked, it is cited: WCAG 2.2 [S15] and the Flutter accessibility guidance [S16]."

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-A1 | Normal text has a contrast ratio of at least 4.5:1 against its background [S15, 1.4.3] | Contrast measurement of every text style | Approved |
| NFR-A2 | Large text, and the parts of controls needed to identify them, have a contrast ratio of at least 3:1 [S15, 1.4.3 and 1.4.11] | Contrast measurement | Approved |
| NFR-A3 | Every touch target is at least 48 by 48 logical pixels [S16] | Automated size check on each Must-have screen | Approved |
| NFR-A4 | At 200% text size no essential content is clipped or overlapped and every action is reachable [S15, 1.4.4] | AC-24.1 on each Must-have screen | Approved |
| NFR-A5 | Every control, meaningful icon and report photo has an accessible label or description [S15, 4.1.2] | AC-24.2 | Approved |
| NFR-A6 | Status changes and AI results are announced to assistive technology without moving focus [S15, 4.1.3] | AC-24.3 | Approved |
| NFR-A7 | Status, warnings and errors are never conveyed by colour alone [S15, 1.4.1] | AC-24.5 | Approved |
| NFR-A8 | Every error message identifies the problem and says how to correct it [S15, 3.3.1 and 3.3.3] | Review of all error messages | Approved |
| NFR-A9 | Focus moves in the visual and logical reading order, in both layout directions | Screen-reader walk-through in English and Arabic | Approved |
| NFR-A10 | A dialog keeps focus inside it while open and returns focus to where it was when closed | Screen-reader walk-through | Approved |
| NFR-A11 | No action requires a dragging gesture [S15, 2.5.7] | Review of every gesture; FR-21 | Approved |
| NFR-A12 | When the device asks for reduced motion, non-essential animation is removed or replaced | AC-24.4 | Approved |
| NFR-A13 | When the device asks for reduced transparency, translucent surfaces are replaced by solid ones | AC-24.4 | Approved |

From PRD 13.6 (quoted): "Checks that need a physical device, such as a full screen-reader session,
are reported as not verified unless they were actually carried out (OQ-23)."

*Applies to:* every Must-have screen; verified by US-24 below.

### Usability, languages and quality (PRD 13.7)

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-U1 | A report can be completed in a median of 90 seconds or less (G-1) | Ten timed trials under the G-1 conditions | Provisional |
| NFR-U2 | Every error message says what happened and what the user can do next, in all three languages | Review of the message list | Approved |
| NFR-U3 | No essential text is clipped on a Must-have screen in any of the three languages | Screen review in each language | Approved |
| NFR-U4 | *(Should)* Translucent visual effects are used only on navigation bars, sheets and the New Report action, never behind body text or form fields, and never where they break NFR-A1 to NFR-A13 or NFR-P4 | Design review | Approved |
| NFR-U5 | Every Must-have screen is usable in portrait at widths from 320 to 430 logical pixels, without horizontal scrolling, in each of the three languages; the application does not rotate (DP-11) | Screen review at 320 and 430 pixels width on the emulator and the simulator | Approved (DP-11) |
| NFR-U6 | At least 4 of 5 test users submit a report without help (G-7) | The usability session of Section 6 | Provisional |
| NFR-U7 | The mean SUS score of the same five test users is at least 68 (G-8) | The usability session of Section 6 | Provisional |
| NFR-L1 | 100% of interface texts on Must-have screens exist in English, Arabic and Hebrew (G-4) | Check of the translation files; screen review by both team members | Approved |
| NFR-Q1 | Automated tests cover at least 80% of the testable business-logic code; the tool and the calculation are fixed at implementation planning | Coverage report | Provisional |
| NFR-Q2 | Tests exist at five levels: logic, screens (three languages, both directions, 200% text), end-to-end on both platforms, authorisation, and privacy | Test report | Approved |

*Mainly applies to:* C-03 and the reporting flow (NFR-U1, NFR-U6, NFR-U7), C-28 (NFR-L1, NFR-U3),
C-32 (NFR-U4, Should); NFR-U2, NFR-U5, NFR-Q1 and NFR-Q2 to the whole application.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.8.

**US-24 — Use the application with assistive settings** · NFR-A1 to NFR-A13 (accessibility is specified only as non-functional requirements; no FR) · all Must-have screens
*As a Resident who uses large text, a screen reader or reduced motion, I want every screen to keep
working, so that I can report like anyone else.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-24.1 | H | The device text size is set to 200% | Each Must-have screen is opened | No essential content is clipped or overlapped, and every action can be reached | X-01 |
| AC-24.2 | H | A screen reader is on | The user moves through a screen | Every control, meaningful icon, status and report photo has a spoken label, in the visual reading order | X-01 |
| AC-24.3 | H | A screen reader is on | An AI result arrives or a status changes on screen | The change is announced without moving focus | X-01 |
| AC-24.4 | X | The device asks for reduced motion or reduced transparency | Any screen is shown | Non-essential animation is removed, and translucent surfaces are replaced by solid ones | X-01 |
| AC-24.5 | X | Colours cannot be distinguished | A status, warning or error is shown | It is identified by text or an icon with a label, not by colour alone | X-01 |
| AC-24.6 | E | A screen reader is on | A submission fails | The error message is announced, says what happened and how to correct it, and Retry can be reached (NFR-A6, NFR-A8) | X-01 |

**Criteria owned elsewhere that also verify X-01** (taken from the "How it is verified" column of
PRD Section 13): NFR-R2: AC-16.5 (C-29); NFR-R3: AC-13.2, AC-13.3 (C-03); NFR-C1: AC-14.5, AC-15.6 (C-08, C-15); NFR-C2: AC-13.1, AC-13.2, AC-13.3, AC-13.4, AC-13.7, AC-02.6 (C-01, C-03); NFR-C4: AC-13.5 (C-03); NFR-C5: AC-11.5 (C-24); NFR-S1 (criteria named in its requirement text): AC-19.1 to AC-19.7 (C-29), AC-27.4 (C-13), AC-28.4 (C-27); NFR-S2: AC-19.3 (C-29); NFR-S4: AC-11.3, AC-23.2, AC-28.3 (C-24, C-25, C-27); NFR-S5: AC-19.5 (C-29); NFR-V2: AC-09.6 (C-24); NFR-V3: AC-15.2 (C-17); NFR-V4: AC-09.3, AC-09.4, AC-28.5, AC-28.8 (C-24, C-27); NFR-V7: AC-01.7, AC-01.8 (C-01); NFR-V8: AC-19.8 (C-29).

## Screens

| Screen | X-01 content | Wireframe |
|---|---|---|
| All Must-have screens | 48 by 48 targets, contrast, 200% text, labels, announcements, reading order in both directions, reduced motion and transparency, portrait widths 320 to 430 in three languages, loading, empty and connection-error states | All |

## Data touched

- No data of its own. Privacy and retention rules (NFR-V1 to NFR-V9) govern the data of every
  feature; retention follows DP-12 (PRD Section 11.1).

## Edge cases (from the acceptance criteria and the requirements above)

- 200% text size on every Must-have screen: nothing essential clipped, every action reachable
  (AC-24.1).
- Screen reader: every control, icon, status and photo labelled in reading order (AC-24.2); AI results
  and status changes announced without moving focus (AC-24.3); errors announced with how to correct
  and Retry reachable (AC-24.6).
- Reduced motion or transparency: animation removed and solid surfaces (AC-24.4).
- Colour cannot be distinguished: status, warnings and errors identified by text or labelled icons
  (AC-24.5).
- A connection slower than the reference network: NFR-P1 to NFR-P5 do not apply, but NFR-P6, NFR-R4,
  NFR-C1 and NFR-C2 still hold (NFR-C3).
- A check that needs a physical device that is not available is listed as not verified (OQ-23).

## Additions after PRD v1.2 (proposed)

This requirement comes from D-147 and D-148, not from PRD v1.2, so it has its own number. It applies
once C-34 is built and both team members have approved the decisions. It extends NFR-S1. NFR-S5 then
reads: a photo is served only to its owner, the Operators of its area and Platform Admins.

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| X01-N1 | Area isolation: 100% of requests by an Operator to read, count, link or change a report outside their areas, and of requests by a Platform Admin to change any report, are refused where the data is held. A refusal does not reveal that the report exists | Automated authorisation tests with two Operators of different areas and one Platform Admin, which send the requests directly (C-34) | Proposed |

## Scope

**In scope:** all 59 non-functional requirements of PRD Section 13 and US-24.

**Out of scope**
- Uptime, recovery-time and backup targets — not set for the demonstration (PRD 13.2).
- Tablet and landscape layouts — outside this version (DP-11).
- Legal compliance opinions — NFR-V9 designs to follow the Privacy Protection Law but is not a legal
  opinion (PRD Section 11.1).

## Dependencies

- **Every feature** (each must meet the NFRs listed in its PRD); the chosen services for NFR-S3,
  NFR-V5 and NFR-S9 (OQ-05, OQ-24); physical devices for some checks (OQ-23).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Test levels in place | Logic, screen (three languages, both directions, 200% text), end-to-end, authorisation and privacy tests exist (NFR-Q2) | pending | — |
| 2 | Accessibility verified | US-24 and NFR-A1 to NFR-A13 checked on every Must-have screen; untestable checks listed | pending | — |
| 3 | Measured targets | Every provisional time and size target measured under the recorded conditions | pending | — |

## Open questions

- [ ] OQ-23 — Are physical Android and iOS devices available for testing?
- [ ] OQ-11 — Photo formats and confirmation of the NFR-P7 limits.
- [ ] OQ-13 — Are the photo-upload limits of NFR-R4 (30 seconds without progress, 120 seconds in
  total) confirmed by tests with real photos and networks?
- [ ] OQ-09 — Must faces, number plates or similar details be hidden before a photo is sent for
  analysis or stored? (Relates to the privacy scope of NFR-V1 and NFR-V2.)
- [ ] OQ-24 — Whether 20 analyses per day (NFR-S9) suits the chosen AI service.
- [ ] OQ-05 — Whether the AI service's terms satisfy NFR-V5.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Accessibility is checked too late | Medium | High | Screen tests at 200% text and in both directions from the first screen (NFR-Q2); per-screen review checklist (DESIGN-SYSTEM.md) |
| Provisional time targets are not met on real networks | Medium | Medium | Measure early under the recorded conditions; NFR-C3 for slower connections |
| Screen-reader checks cannot be done without physical devices | Medium | Medium | Emulator checks; list untested items (OQ-23) |
| Glass effects reduce contrast | Medium | Medium | NFR-U4 limits them; NFR-A1, NFR-A2, NFR-A13 measured over real backgrounds |

## Traceability

| Item | Links |
|---|---|
| Goals | G-1 (NFR-U1), G-4 (NFR-L1), G-5 (NFR-A1 to NFR-A13), G-7 (NFR-U6), G-8 (NFR-U7) |
| Requirements | NFR-P1 to NFR-Q2 (owned, 59) |
| Stories | US-24 |
| Acceptance criteria | AC-24.1 to AC-24.6 |
| Screens / wireframes | All Must-have screens |
| Decisions | D-137 (criterion ownership), D-139 (X-01 owns US-24 and the NFRs), DP-08 (protected in transit), DP-11 (portrait phones), DP-12 (retention) |
| Open questions | OQ-05, OQ-09, OQ-11, OQ-13, OQ-23, OQ-24 |

---
*Status: DRAFT — requirements only. Technical plan pending (`/speckit-plan` after stage 2).*
