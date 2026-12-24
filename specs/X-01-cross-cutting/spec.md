# Feature Specification: X-01 Cross-cutting requirements

**Feature Branch**: `docs/feature-X-01-cross-cutting` (requirements only; implementation branch created at build time)

**Created**: 2026-12-06

**Status**: Draft

**Input**: User description: "X-01 Cross-cutting requirements for FixMyCity: accessibility (US-24) and the 59 non-functional requirements of PRD v1.2 Section 13 (D-139). Owned acceptance criteria AC-24.1 to AC-24.6 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/X-01-cross-cutting/PRD.md) (readable companion, kept aligned with this spec; it quotes all 59 NFRs) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements, except X01-N1 (proposed), which is marked as an addition.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Use the application with assistive settings (Priority: P1)

*PRD US-24.* Every Must-have screen keeps working with 200% text, a screen reader, reduced motion,
reduced transparency, and without relying on colour.

**Why this priority**: Accessibility is a Must for every screen (G-5; Constitution principle 5).

**Independent Test**: On each Must-have screen, set 200% text, turn on the screen reader, enable
reduced motion and transparency, use a greyscale check; trigger an AI result, a status change and a
failed submission with the screen reader on.

**Acceptance Scenarios**:

1. **AC-24.1** — **Given** The device text size is set to 200%, **When** Each Must-have screen is opened, **Then** No essential content is clipped or overlapped, and every action can be reached
2. **AC-24.2** — **Given** A screen reader is on, **When** The user moves through a screen, **Then** Every control, meaningful icon, status and report photo has a spoken label, in the visual reading order
3. **AC-24.3** — **Given** A screen reader is on, **When** An AI result arrives or a status changes on screen, **Then** The change is announced without moving focus
4. **AC-24.4** — **Given** The device asks for reduced motion or reduced transparency, **When** Any screen is shown, **Then** Non-essential animation is removed, and translucent surfaces are replaced by solid ones
5. **AC-24.5** — **Given** Colours cannot be distinguished, **When** A status, warning or error is shown, **Then** It is identified by text or an icon with a label, not by colour alone
6. **AC-24.6** — **Given** A screen reader is on, **When** A submission fails, **Then** The error message is announced, says what happened and how to correct it, and Retry can be reached (NFR-A6, NFR-A8)

---

### User Story 2 - Meet the shared quality targets (Priority: P1)

*PRD Section 13.* Every feature meets the performance, reliability, connection, security, privacy,
usability, language and quality requirements that apply to it, measured under recorded conditions.

**Why this priority**: The MVP is complete only when all non-functional requirements are met, except
NFR-U4, NFR-U6 and NFR-U7 (PRD Section 7.2).

**Independent Test**: Run each requirement's own verification method from PRD Section 13 (for
example timed runs on the reference network, forced-failure tests, direct authorisation requests,
inspection of stored photos and network traffic, coverage report) and record the conditions.

**Acceptance Scenarios**: each non-functional requirement's "How it is verified" column in PRD
Section 13 (quoted in full in the feature PRD) is its acceptance test; criteria owned by other
features that verify an NFR are listed there.

---

### Edge Cases

- A connection slower than the reference network: NFR-P1 to NFR-P5 do not apply; NFR-P6, NFR-R4, NFR-C1 and NFR-C2 still hold (NFR-C3).
- A check that needs an unavailable physical device is listed as not verified (OQ-23, PRD Section 13.6).
- No uptime, recovery-time or backup target is set for the demonstration (PRD Section 13.2).
- Right-to-left layouts: focus order and announcements follow the mirrored reading order (NFR-A9).

## Requirements *(mandatory)*

### Functional Requirements

X-01 owns no functional requirement (D-139). It owns all 59 non-functional requirements of PRD v1.2
Section 13, quoted verbatim below:

- **Performance**: NFR-P1 to NFR-P8
- **Reliability**: NFR-R1 to NFR-R5
- **Weak or no connection**: NFR-C1 to NFR-C5
- **Information security**: NFR-S1 to NFR-S9
- **Privacy**: NFR-V1 to NFR-V9
- **Accessibility**: NFR-A1 to NFR-A13
- **Usability, languages and quality**: NFR-U1 to NFR-U7, NFR-L1, NFR-Q1, NFR-Q2 (NFR-U4 is Should, delivered with C-32)

### Non-functional requirements (owned, quoted from PRD v1.2 Section 13)

#### Performance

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

#### Reliability

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-R1 | No crash in five consecutive runs of the scripted end-to-end scenario on each platform | Scripted runs on the emulator and the simulator | Provisional |
| NFR-R2 | A status change and its history entry are saved together or not at all | Test with a forced failure between the two (AC-16.5) | Approved |
| NFR-R3 | A repeated or retried submission creates exactly one report | AC-13.2 and AC-13.3 | Approved |
| NFR-R4 | A request that receives no response for 15 seconds ends with an error and Retry. A photo upload is not stopped only because 15 seconds have passed: it ends with an error and Retry after 30 seconds without progress or 120 seconds in total (*provisional*, OQ-13) | Test with a blocked and a throttled connection | Provisional |
| NFR-R5 | With the AI service switched off in a test, 100% of scripted report submissions still succeed | Scripted runs | Approved |

#### Weak or no internet connection

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-C1 | Without a connection, every screen that needs stored data shows a connection-error state with Retry, and never presents data as current | AC-14.5, AC-15.6 with the connection off | Approved |
| NFR-C2 | A submission that fails keeps the entered data and photos while the application stays open, and can be retried without creating a second report; the only exception is an ended sign-in session (FR-72) | AC-13.1 to AC-13.4, AC-13.7, AC-02.6 | Approved |
| NFR-C3 | On a connection slower than the reference network the time targets NFR-P1 to NFR-P5 do not apply, but NFR-P6, NFR-R4, NFR-C1 and NFR-C2 still hold | One scripted run on a slowed connection; the settings used are recorded with the result | Approved (26 November 2026) |
| NFR-C4 | This version has no offline reporting: a report is sent only while connected, and a form that was not submitted is lost if the application is closed. The Resident is warned before leaving such a form (DP-06) | AC-13.5 | Approved; warning confirmed (DP-06) |
| NFR-C5 | Without a connection, AI analysis is treated as "no suggestion" and manual reporting continues | AC-11.5 | Approved |

#### Information security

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

#### Privacy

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

#### Accessibility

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

#### Usability, languages and quality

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

### Additions after PRD v1.2 (proposed)

This requirement comes from D-147 and D-148, not from PRD v1.2, so it has its own number. It applies
once C-34 is built and both team members have approved the decisions. It extends NFR-S1. NFR-S5 then
reads: a photo is served only to its owner, the Operators of its area and Platform Admins.

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| X01-N1 | Area isolation: 100% of requests by an Operator to read, count, link or change a report outside their areas, and of requests by a Platform Admin to change any report, are refused where the data is held. A refusal does not reveal that the report exists | Automated authorisation tests with two Operators of different areas and one Platform Admin, which send the requests directly (C-34) | Proposed |

### Key Entities

- None of its own; the privacy requirements govern the data of every feature (PRD Section 11.1).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All six owned acceptance criteria (AC-24.1 to AC-24.6) pass on every Must-have screen.
- **SC-002**: 100% of NFR-A1 to NFR-A13 that can be tested in the available environments pass on Must-have screens; the rest are listed (G-5).
- **SC-003**: Each of the 59 non-functional requirements has recorded evidence: passed, failed, or not verified with the reason.
- **SC-004**: Automated tests cover at least 80% of the testable business-logic code (NFR-Q1).

## Assumptions

- Nothing in PRD Section 13 has been measured yet; *Provisional* targets are confirmed by measurement before the MVP review.
- Test environments are the Android emulator and the iOS simulator; physical devices depend on OQ-23.
