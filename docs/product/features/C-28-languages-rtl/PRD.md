# C-28 Languages and right-to-left — Feature PRD

| Item | Value |
|---|---|
| Feature | C-28 — English, Arabic and Hebrew with right-to-left support |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-07, FR-61, FR-62, FR-63, FR-64 (FR-07 owned here by team decision D-138; switch placement narrowed by D-141) |
| Owned acceptance criteria (D-137) | AC-04.1 to AC-04.8 (8) |
| Referenced, owned elsewhere | FR-06 profile and the stored preferred language (C-02); FR-65 Home for Guests (C-13); FR-02 Sign In (C-01); every Must-have screen of the other features |
| Screens and wireframes | All Must-have screens; the language switch on SCR-01 Sign In (WF-01) and SCR-04 Settings (WF-14), not on SCR-17 Home (D-141); right-to-left example SCR-06 in Arabic (WF-09) |
| Responsible student | **Saeed Khoury** — specification and development (Sprint 01, 2026-12-13). |
| Specification | [`specs/C-28-languages-rtl/spec.md`](../../../../specs/C-28-languages-rtl/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | Implemented with stated gaps in the Sprint 01 MVP — see [Implementation](#implementation-sprint-01) |

## Problem

PRD Section 4 describes the Resident as someone who "reads Arabic, Hebrew or English", and
Section 3.2 records an audited city whose online complaint form "was available in Hebrew only, and
not in Arabic". US-04 asks for the application in one's language "so that I can use every screen
without guessing". C-28 makes every interface text available in the three languages, lets anyone
choose the language, mirrors the layout for Arabic and Hebrew, and shows user-entered text as written
(FR-07, FR-61 to FR-64).

## Evidence

- Assumption — needs validation via the screen reviews of NFR-L1 and NFR-U3 and the usability
  session at stage I-10. No interviews were held (OQ-20); the need comes from the target audience in
  PRD Section 4 and goal G-4.

## Users

- **Guest, Resident and Municipal Operator** — every user type chooses the language and uses every
  screen in it.

## Hypothesis

We believe **a full trilingual interface with correct right-to-left layout** will **let every
resident use the application without guessing** for **Arabic, Hebrew and English readers**.
We'll know we're right when **all eight owned acceptance criteria pass and 100% of interface texts on
Must-have screens exist in English, Arabic and Hebrew (G-4, NFR-L1)**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 8 of 8 | Acceptance tests | D-137 |
| Interface texts on Must-have screens in all three languages | 100% | Check of the translation files; screen review by both team members | G-4, NFR-L1 |
| Essential text clipped on a Must-have screen | 0, in each language | Screen review in each language | NFR-U3 |
| Must-have screens rendered in both directions in tests | 100% | Screen tests in three languages and both directions | NFR-Q2 |

## Functional requirements (owned)

Quoted from PRD v1.2 Sections 8.1 and 8.7. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-07 | A user, including a Guest, can choose English, Arabic or Hebrew on Home, on Sign In and in Settings. The first launch uses the device language when it is one of the three, and English otherwise. A change applies to every screen immediately, without signing out. | All |
| FR-61 | Every interface text (labels, messages, errors, category and status names, the AI explanation) is available in English, Arabic and Hebrew. | All |
| FR-62 | In Arabic and Hebrew the layout, alignment, navigation order, back indicators and the status history are mirrored right-to-left. Photos, maps and the application logo are not mirrored. | All |
| FR-63 | Text entered by users is displayed as entered, in its own reading direction, and is not translated. Mixed text, such as Arabic or Hebrew with numbers or an English street name, keeps each part in its correct reading direction. | All |
| FR-64 | Numbers use the digits 0 to 9 in all three languages. Dates and times follow the format of the selected language. | All |

**Referenced, owned elsewhere:** FR-06 (C-02) — the signed-in user's profile keeps the preferred
language (PRD Section 11.1, D-138); FR-02 (C-01) — Sign In, where the switch also appears; FR-65 (C-13) — Home, which has
no switch (D-141). Every other feature's screens must satisfy FR-61 to FR-64.

**Team decision D-141 (2026-12-07):** the language switch is offered on **Sign In and Settings
only**, not on Home. Both use one app-wide setting, so a change in either place applies to every
screen at once. This narrows FR-07 as quoted above ("on Home, on Sign In and in Settings"); PRD
v1.2 is not edited, and this document and the spec follow D-141. The first-launch default and the
immediate change without signing out are unchanged.

**Effective requirement for implementation (FR-07 as narrowed by D-141):** a user, including a
Guest, can choose English, Arabic or Hebrew on Sign In and in Settings. The first launch uses the
device language when it is one of the three, and English otherwise. A change applies to every screen
immediately, without signing out.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.1.

**US-04 — Use the application in my language** · FR-07, FR-61 to FR-64 · SCR-17, SCR-04, all screens
*As a user who reads Arabic, Hebrew or English, I want the application in my language, so that I can
use every screen without guessing.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-04.1 | H | The device language is Arabic and the application is opened for the first time | Home appears | It is in Arabic and laid out right-to-left | C-28 |
| AC-04.2 | X | The device language is not English, Arabic or Hebrew | The application is opened for the first time | Home appears in English | C-28 |
| AC-04.3 | H | A user is signed in with the interface in English | They choose Hebrew in Settings | Every screen is in Hebrew and right-to-left immediately; the user stays signed in | C-28 |
| AC-04.4 | X | A report has a description written in Arabic | It is viewed with the interface in English | The description is shown as written, right-to-left, and is not translated | C-28 |
| AC-04.5 | X | The interface is in Arabic | A submission date and a character count are shown | They use the digits 0 to 9 | C-28 |
| AC-04.6 | X | The interface is in Arabic or Hebrew | A report photo and the logo are shown | Neither is mirrored | C-28 |
| AC-04.7 | X | The device has no connection | The user changes the language in Settings | The change applies to every screen at once, because changing the language needs no connection | C-28 |
| AC-04.8 | E | The interface is in Hebrew | A submission fails because the device has no connection | The error message and the Retry action are in Hebrew and laid out right-to-left (FR-61, FR-62) | C-28 |

**Criteria owned elsewhere that also verify C-28:** AC-24.1 to AC-24.6 (accessibility in both
directions, X-01); AC-26.1 (descriptions in City Reports shown as written, C-13).

## Screens

| Screen | C-28 content | Wireframe |
|---|---|---|
| SCR-01 Sign In, SCR-04 Settings | The language switch (D-141): English, Arabic, Hebrew; one app-wide setting, so a change in either place applies to every screen immediately, without signing out, and needs no connection | WF-01, WF-14 |
| All Must-have screens | All labels, messages, errors, category and status names and the AI explanation in the selected language; in Arabic and Hebrew the layout, alignment, navigation order, back indicators and status history mirrored; photos, maps and the logo not mirrored; digits 0 to 9; dates and times in the selected language's format | WF-09 (SCR-06 in Arabic) |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **On the device:** the selected language, so that it is kept before sign-in (NFR-V6).
- **User Profile:** the preferred language of a signed-in user (field held by C-02).
- User-entered text (display names, descriptions, locations, notes, reasons) is stored and shown as
  entered; nothing is translated (FR-63, PRD Section 7.5).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Usability and languages | NFR-L1 (100% of texts in three languages), NFR-U2 (error messages in all three languages), NFR-U3 (no clipped text), NFR-U5 (320 to 430 pixels wide in each language) |
| Accessibility | NFR-A4 (200% text size), NFR-A9 (focus order in both layout directions) |
| Quality | NFR-Q2 (screen tests in three languages and both directions) |

## Edge cases (from the acceptance criteria and the requirements above)

- Device language Arabic at first launch: Arabic, right-to-left (AC-04.1); a device language other
  than the three: English (AC-04.2).
- Changing the language while signed in: applies at once, no sign-out (AC-04.3); with no
  connection: still applies at once (AC-04.7).
- Arabic text viewed in an English interface: shown as written, right-to-left, not translated
  (AC-04.4).
- Mixed text — Hebrew with numbers or an English street name — keeps each part in its own direction
  (FR-63).
- Arabic interface: digits 0 to 9 (AC-04.5); photos and the logo are not mirrored (AC-04.6).
- Error messages and Retry in Hebrew are right-to-left (AC-04.8).
- Translated text must not clip essential text in any of the three languages, at portrait widths of
  320 to 430 pixels and at 200% text size (NFR-U3, NFR-U5, NFR-A4). The design system plans for
  about 30 to 40% text expansion (DESIGN-SYSTEM.md Section 6; design guidance, not a requirement).

## Scope

**In scope (Must):** the language choice for everyone and its first-launch default (FR-07), complete
translations (FR-61), right-to-left mirroring (FR-62), user text shown as entered (FR-63) and
digits, dates and times (FR-64).

**Out of scope**
- Automatic translation of text written by users — Won't (PRD Section 7.5).
- Languages other than English, Arabic and Hebrew — not in PRD v1.2.
- Landscape and tablet layouts — outside this version (DP-11).

## Dependencies

- **All features with Must-have screens** (each provides its texts); **C-02** (preferred language in
  the profile); **C-01** (Sign In, where the switch appears); **C-13** (Home, without a switch).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Language choice | Anyone chooses the language on Sign In or in Settings (D-141); first launch follows the device language | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 2 | Complete translations | Every interface text on Must-have screens exists in the three languages (G-4) | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 3 | Right-to-left and user text | Arabic and Hebrew are mirrored correctly; user text, digits and dates display correctly | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |

## Implementation (Sprint 01)

Built in the FixMyCity Flutter app (`lib/`, pull request #38). The MVP uses synthetic data, a simulated sign-in, a simulated device position and a simulated AI; the resident app and the municipal CRM share data through a local demo server (`tool/demo.sh`), which accepts the account and role that the app sends without checking them (see C-29). **Done** = the requirement as written in PRD v1.2 is met, shown by the tests listed or by the Try-it step; **Partial** = works with the gap stated below. Demo accounts: Resident `dana@example.com` / `resident123`, Operator `operator@example.com` / `operator123`.

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-07 | Partial (D-141) | First launch follows the device language (English otherwise); the switch is on Sign In and in Settings, one app-wide setting, applied at once | `lib/state/app_state.dart`, `lib/ui/screens/auth_screens.dart`, `lib/ui/screens/settings_screen.dart` | `test/app_state_test.dart`, `test/duplicates_ui_test.dart` |
| FR-61 | Partial | Every interface text exists in English, Arabic and Hebrew | `lib/l10n/strings_en.dart`, `lib/l10n/strings_ar.dart`, `lib/l10n/strings_he.dart` | `test/app_state_test.dart` (same keys in all three) |
| FR-62 | Done | Right-to-left layout for Arabic and Hebrew | `lib/app.dart`, `lib/ui/widgets.dart` | `test/widget_test.dart` |
| FR-63 | Done | User text shown as written, in its own text direction | `lib/ui/widgets.dart (userText)` | Try-it step |
| FR-64 | Partial | Digits 0 to 9; month names in the chosen language | `lib/app.dart`, `lib/l10n/strings.dart` | `test/app_state_test.dart` |

**Try it:** Sign In → switch to العربية or עברית: the whole app turns right to left; Settings shows the same choice. A report description typed in English stays left to right inside the Arabic screen.

**Known gaps and deviations**

- FR-07: PRD v1.2 also lists Home; the language switch is on Sign In and in Settings only (team decision D-141). The chosen language is not stored: it is kept while the app runs and the next launch follows the device language again (NFR-V6). An error already shown on the CRM sign-in page stays in the language it was shown in after the language is switched.
- FR-61: one screen-reader label ("Report photo") is fixed in English.
- FR-64: all three languages use the same date layout (day, month name, year) and the 24-hour clock; only the month names change.
- AC-04.8: a failed submission or save shows a translated message but no Retry button (see C-03 and C-18).
- The Arabic and Hebrew texts are drafts that a native speaker should review.
- 200% text size and narrow widths (NFR-U3, NFR-U5, NFR-A4) are not measured yet.

## Open questions

- [x] **Where is the language switch?** Decided by the team on 2026-12-07 (D-141): on Sign In and
  in Settings, not on Home, with one app-wide setting.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Translations are inaccurate or inconsistent | Medium | Medium | Review by both team members (G-4, NFR-L1); consistent terms for categories and statuses |
| Mixed-direction text displays in the wrong order | Medium | Medium | FR-63 tests with street names and numbers inside Arabic and Hebrew |
| Translated text is clipped at narrow widths or 200% text size | Medium | Medium | NFR-U3, NFR-U5 and NFR-A4 screen reviews in each language |

## Traceability

| Item | Links |
|---|---|
| Goals | G-4 (PRD v1.2 Appendix A) |
| Requirements | FR-07, FR-61 to FR-64 (owned); FR-02, FR-06, FR-65 (referenced) |
| Stories | US-04 |
| Acceptance criteria | AC-04.1 to AC-04.8 |
| Screens / wireframes | All Must-have screens; WF-01, WF-09, WF-10, WF-14 |
| Decisions | D-137 (criterion ownership), D-138 (FR-07 owned by C-28), D-141 (switch on Sign In and Settings only), DP-11 (portrait phones only) |
| Open questions | — |

---
*Status: Implemented with stated gaps in the Sprint 01 MVP. The requirements are those of PRD v1.2; gaps are listed under Implementation.*
