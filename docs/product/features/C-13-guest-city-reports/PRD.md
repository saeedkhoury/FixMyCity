# C-13 Guest access and City Reports — Feature PRD

| Item | Value |
|---|---|
| Feature | C-13 — Guest access and the public City Reports list (limited summary), with Operator hiding |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-65, FR-66, FR-67, FR-68, FR-69, FR-70 |
| Owned acceptance criteria (D-137) | AC-25.1 to AC-25.7, AC-26.1 to AC-26.7, AC-27.1 to AC-27.6 (20) |
| Referenced, owned elsewhere | FR-71 simulation notice and privacy contact (C-01); FR-01, FR-02 Create Account and Sign In (C-01); FR-07 language switch on Sign In and in Settings, not on Home (C-28, D-141); FR-17 submission refused without a street or area (C-03); FR-14 the position used for the address lookup (C-05); FR-15 typed location (C-06); FR-58 history entries and FR-60 server-side checks (C-29); FR-44 Operator report detail (C-17); FR-76 City Reports map (C-31, Should) |
| Screens and wireframes | SCR-17 Home (WF-10), SCR-18 City Reports (WF-11), SCR-06 New Report — street or area and public-fields notice (WF-03, WF-04), SCR-13 Operator Report Detail — Hide from City Reports (WF-07), SCR-05 My Reports and SCR-04 Settings for a Guest (WF-02, WF-14) |
| Responsible student | **Saeed Khoury** — specification and development (Sprint 01, 2026-12-13). FR-66, FR-68 and FR-69 were led by Fdl Abo Shaheen (D-143). |
| Specification | [`specs/C-13-guest-city-reports/spec.md`](../../../../specs/C-13-guest-city-reports/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | Implemented with stated gaps in the Sprint 01 MVP — see [Implementation](#implementation-sprint-01) |

## Problem

PRD Section 4 describes a Guest as "anyone who opens the application without signing in, for
example to see what has been reported before deciding to report". US-25 asks to explore before
creating an account, and US-26 to see what others reported "without seeing who they are". C-13 gives
Guest access to Home, City Reports and Settings, and a public City Reports list limited to category,
status, date, street or area and description (FR-67). Because the description and the street or
area are published as written (FR-69), they can still identify a person or an address; the form
asks Residents not to include such details, and Operators can hide a report (FR-70, US-27).

## Evidence

- Assumption — needs validation via the usability session at stage I-10 (G-7). No interviews were
  held (OQ-20); the need comes from the team's decisions D-130 to D-133 (guest access and public City
  Reports, decision register) and stories US-25 to US-27.

## Users

- **Guest** — opens Home, City Reports and Settings without signing in; is sent to Sign In when
  pressing New Report.
- **Resident** — reads City Reports; on New Report sees and corrects the public street or area and
  the notice of what will be public.
- **Municipal Operator** — reads City Reports; hides a report from it, or shows it again, with a
  reason.

## Hypothesis

We believe **guest access and a public, limited City Reports list with Operator hiding** will **let
people see what is already reported before they sign up, without showing any reporter's account
details, photos or exact location** for
**Guests, Residents and Operators**.
We'll know we're right when **all 20 owned acceptance criteria pass, 100% of City Reports data
contains only the FR-67 fields (NFR-V8, AC-19.8)**. C-13 also contributes to G-7 (new users
report without help), which is measured for the whole reporting flow in X-01 (NFR-U6).

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 20 of 20 | Acceptance tests | D-137 |
| City Reports data limited to the public fields | 100% | Inspection of returned data (AC-19.8) | NFR-V8 |
| City Reports first page | First 20 reports within 3 seconds, next 20 at the end of the list, for 500 reports | Timed runs with seeded data | NFR-P8 |
| Hide or show requests by Residents or Guests that succeed | 0 | Authorisation tests (AC-27.4) | NFR-S1 |
| New users who report without help (contribution; measured in X-01) | At least 4 of 5 | Usability session | G-7, NFR-U6 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.8. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-65 | Without signing in, a person (a Guest) can open the application and use Home, City Reports and Settings (the language, the privacy contact and Sign In). Home explains how reporting works and shows the six categories. My Reports tells a Guest that signing in is needed to see their own reports and offers Sign In and Create Account. | Guest |
| FR-66 | When a Guest presses New Report, Sign In opens and offers Create Account; no report form is shown before sign-in. After a Resident signs in or creates an account from there, New Report opens. An Operator who signs in goes to Operator Reports. | Guest |
| FR-67 | City Reports lists the reports of all Residents, most recently submitted first, showing for each only its category, current status, submission date, street or area (FR-68) and description. Photos, coordinates, the typed location, the reporter's display name and account details, Operator notes, rejection reasons, history, priority and AI data are never shown. Reports hidden by an Operator (FR-70) and withdrawn reports are not listed. When there are no reports, the screen says so. | All |
| FR-68 | Each report has a public street or area: the street name without a house number, or the neighbourhood when no street is identified. When a position was obtained, the application asks the address lookup (EXT-10) for the street name of that position and fills it in. When the lookup returns no street, is unavailable, or the location was only typed, the Resident enters it. The Resident can see and correct it before submitting, and the form asks for no house number. | Resident |
| FR-69 | Before submitting, New Report states which parts of the report will appear in City Reports (category, status, date, street or area, description) and that photos, the exact location and the Resident's display name will not. Because the description and the street or area are published as written, the form asks the Resident not to include names, contact details or a house number; an Operator can hide a report that does (FR-70). | Resident |
| FR-70 | An Operator can hide a report from City Reports, for example because its description is offensive or names a person, by giving a reason of 1 to 500 characters, and can show it again. Hiding changes nothing else about the report. Each change is recorded in the history, and the owner sees it with the reason. | Operator |

**Referenced, owned elsewhere:** FR-71 (C-01) — the simulation notice on Home and the privacy
contact in Settings; FR-01 and FR-02 (C-01) — Create Account and Sign In reached from FR-66; FR-07
(C-28) — the language switch on Sign In and in Settings, not on Home (D-141); FR-17 (C-03) — refusing submission while the
street or area is missing; FR-14 (C-05) and FR-15 (C-06) — the position or typed location that
FR-68 starts from; FR-58 and FR-60 (C-29) — history entries for hiding and showing, and server-side
enforcement of FR-67 and FR-70; FR-44 (C-17) — the Operator report detail that holds the hide
action; FR-76 (C-31, Should) — the map view of City Reports.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.9.

**US-25 — Look around before creating an account** · FR-65, FR-66, FR-71 · SCR-17, SCR-01, SCR-02, SCR-05
*As a Guest, I want to explore the application before creating an account, so that I can decide
whether to report.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-25.1 | H | No one is signed in | The application is opened | Home appears with how reporting works, the six categories, the simulation notice and access to City Reports; no sign-in is requested | C-13 |
| AC-25.2 | H | A Guest is on Home | They press New Report | Sign In opens and offers Create Account; no report form is shown | C-13 |
| AC-25.3 | H | A Guest pressed New Report and is on Create Account | They create a Resident account | New Report opens, empty | C-13 |
| AC-25.4 | X | A Guest pressed New Report | They sign in with an Operator account | Operator Reports opens; New Report is not offered | C-13 |
| AC-25.5 | X | A Guest | They open My Reports | The screen says that signing in is needed to see their reports and offers Sign In and Create Account | C-13 |
| AC-25.6 | X | A Guest | They open Settings | Only the language, the privacy contact and Sign In are offered (FR-71) | C-13 |
| AC-25.7 | E | A Guest's device has no connection | They open the application | Home, the categories and the simulation notice appear; City Reports shows a connection-error state with Retry | C-13 |

**US-26 — See what has been reported in the city** · FR-67, FR-68, FR-69 · SCR-18, SCR-06
*As a Guest or a Resident, I want to see what others have reported without seeing who they are, so
that I know which issues are already reported and how they are being handled.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-26.1 | H | Reports from several Residents exist | Anyone opens City Reports | Each report shows category, status, submission date, street or area and description, newest first; no photo, exact location or reporter name is shown, and each description appears as its Resident wrote it (FR-67, FR-69) | C-13 |
| AC-26.2 | X | An Operator hid a report | City Reports is opened | The report is not listed; its owner still sees it in My Reports | C-13 |
| AC-26.3 | H | A Resident on New Report has a detected position | They look at the location part of the form | The street or area that will be public is shown without a house number and can be corrected | C-13 |
| AC-26.4 | E | A Resident typed the location and left the street or area empty | They press Submit | Nothing is submitted; a message next to the street or area says it is required | C-13 |
| AC-26.5 | H | A Resident is on New Report | They reach Submit | The form states what will be public and what will not (FR-69) | C-13 |
| AC-26.6 | X | No reports exist | Anyone opens City Reports | The screen says that there are no reports yet | C-13 |
| AC-26.7 | E | The device has no connection | City Reports is opened or refreshed | A connection-error state with Retry is shown | C-13 |

**US-27 — Hide an unsuitable report from City Reports** · FR-70, FR-58 · SCR-13
*As a Municipal Operator, I want to hide a public report whose description is offensive or names a
person, so that City Reports does not harm anyone.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-27.1 | H | A report is listed in City Reports | The Operator chooses Hide from City Reports, gives a reason and saves | The report is no longer listed; its status is unchanged; the history has an entry with the reason, which the owner sees | C-13 |
| AC-27.2 | E | The Operator chose Hide from City Reports | The reason is empty or contains only spaces | The change is refused with a message next to the reason field | C-13 |
| AC-27.3 | H | A report is hidden | The Operator chooses Show in City Reports and saves | The report is listed again and the history records the change | C-13 |
| AC-27.4 | E | A Resident or a Guest | They request hiding or showing a report, by any means | The request is refused (FR-60) | C-13 |
| AC-27.5 | X | A report is already hidden | The Operator opens it | Only Show in City Reports is offered, and the hiding reason is visible in the history | C-13 |
| AC-27.6 | X | A Resident typed a telephone number into a public description, despite the request in FR-69 | Anyone opens City Reports, and then an Operator hides the report with a reason | Before hiding, the description is listed as written and no account detail of the Resident is shown; after hiding, the report is no longer listed and its owner sees the reason (FR-67, FR-69, FR-70) | C-13 |

**Criteria owned elsewhere that also verify C-13:** AC-19.8 (City Reports data contains only the
FR-67 fields, C-29); AC-07.5 (the street or area filled in from a detected position, C-05); AC-02.6
(session end returns to Sign In, C-01); AC-04.1 and AC-04.2 (first-launch language shown on Home,
C-28); AC-20.2 (a withdrawn report leaves City Reports, C-09, Should).

## Screens

| Screen | C-13 content | Wireframe |
|---|---|---|
| SCR-17 Home | The first screen for everyone not signed in as an Operator: how reporting works, the six categories, access to City Reports, New Report (sends a Guest to Sign In) and Sign In. Owned elsewhere: the simulation notice (C-01, FR-71). No language switch on Home (D-141): the language is chosen on Sign In or in Settings (C-28), and a first launch follows the device language | WF-10 |
| SCR-18 City Reports | All Residents' reports, newest first, each with category, status, submission date, street or area and description only; Refresh; empty, loading and connection-error states; the next 20 reports load at the end of the list (NFR-P8). A tab for Guests and Residents, reached with back from Operator Reports. The map switch is Should-have (C-31) | WF-11 |
| SCR-06 New Report — public parts | The public street or area (filled in from a position, or entered; no house number; correctable) and the notice of what will and will not be public, with the request not to include names, contact details or a house number | WF-03, WF-04 |
| SCR-13 Operator Report Detail — visibility | Whether the report is public; Hide from City Reports with a reason of 1 to 500 characters, or Show in City Reports when hidden | WF-07 |
| SCR-05 My Reports and SCR-04 Settings — Guest | My Reports: a message that signing in is needed, with Sign In and Create Account. Settings: only the language, the privacy contact and Sign In | WF-02, WF-14 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report:** public street or area; whether it is hidden from City Reports. City Reports reads
  only category, status, submission date, street or area and description, and never photos,
  coordinates, typed location, display name, notes, reasons, history, priority or AI data (FR-67).
- **Report History Entry:** an entry for each hide and show, with the Operator as actor and the
  reason (FR-58, FR-70); visible to the owner and Operators.
- **On the device (Guest):** only the selected language (NFR-V6).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | NFR-P4, NFR-P8 (City Reports first 20 within 3 seconds, paging for 500 reports) |
| Reliability and connection | NFR-R2 (a hide or show and its history entry saved together), NFR-R4, NFR-C1 (connection-error state with Retry) |
| Security | NFR-S1 (AC-27.4 refused where the data is held), NFR-S5 (photos never public), NFR-S8 (street or area not empty; reason of at most 500 characters) |
| Privacy | NFR-V3 (no account detail other than the display name to Operators), NFR-V8 (City Reports and any data without an account contain only the FR-67 fields), NFR-V9 |
| Accessibility | NFR-A1 to NFR-A13 on SCR-17 and SCR-18, in particular status by icon and label (NFR-A7) and reading order (NFR-A9) |
| Languages | FR-61 to FR-64 (C-28): descriptions and street names shown as written, never translated (FR-63, PRD Section 7.5) |

## Edge cases (from the acceptance criteria and the requirements above)

- No connection at launch: Home, categories and the notice still appear; City Reports shows an
  error with Retry (AC-25.7, AC-26.7).
- A Guest presses New Report and signs in as an Operator: Operator Reports opens; New Report is not
  offered (AC-25.4).
- A hidden report: not in City Reports, still in its owner's My Reports (AC-26.2); only Show is
  offered to Operators (AC-27.5).
- An empty or blank hiding reason is refused (AC-27.2); a reason over 500 characters is outside
  FR-70 and refused where the data is held (NFR-S8).
- A telephone number in a description is published as written until an Operator hides the report
  (AC-27.6); no account detail is ever shown.
- The address lookup returns no street or is unavailable, or the location was only typed: the
  Resident enters the street or area (FR-68); empty is refused (AC-26.4).
- Withdrawn reports are not listed (FR-67), once C-09 (Should) is built.
- No reports at all: "no reports yet" (AC-26.6).

## Scope

**In scope (Must):** Guest access to Home, City Reports and Settings (FR-65), the sign-in hand-over
from New Report (FR-66), the public City Reports list and its field limits (FR-67), the public
street or area (FR-68), the public-fields notice (FR-69) and Operator hiding and showing (FR-70).

**Out of scope**
- The simulation notice and privacy contact — C-01 (FR-71); the language switch — C-28.
- The City Reports map — C-31 (Should, FR-76).
- "Me too" votes and comments on reports — Won't (PRD Section 7.5).
- Automatic inspection or filtering of descriptions — not in PRD v1.2 (NFR-V3: text is shown as
  provided; Operators hide).

## Dependencies

- **C-01** (Sign In, Create Account, the notice); **C-03** (the report form and FR-17); **C-05**,
  **C-06** (position or typed location); **C-17** (Operator report detail); **C-29** (history and
  server-side checks, AC-19.8); **C-28** (three languages and right-to-left); **EXT-10** address
  lookup (provider not yet chosen).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Guest access | A Guest opens Home, City Reports and Settings without an account; New Report leads to Sign In and back to the form | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 2 | Public City Reports | Everyone sees the limited list, newest first, with empty, error and paging behaviour; returned data contains only the public fields | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 3 | Public parts of a report | New Report shows the public street or area and the notice of what will be public | complete (Sprint 01) | [Implementation](#implementation-sprint-01) |
| 4 | Operator hiding | An Operator hides or shows a report with a reason, recorded in the history and visible to the owner | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |

## Implementation (Sprint 01)

Built in the FixMyCity Flutter app (`lib/`, pull request #38). The MVP uses synthetic data, a simulated sign-in, a simulated device position and a simulated AI; the resident app and the municipal CRM share data through a local demo server (`tool/demo.sh`), which accepts the account and role that the app sends without checking them (see C-29). **Done** = the requirement as written in PRD v1.2 is met, shown by the tests listed or by the Try-it step; **Partial** = works with the gap stated below. Demo accounts: Resident `dana@example.com` / `resident123`, Operator `operator@example.com` / `operator123`.

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-65 | Partial | Guests open Home, City Reports and Settings; My Reports asks them to sign in; Settings offers the language, the privacy contact and Sign In | `lib/ui/screens/home_screen.dart`, `lib/ui/screens/my_reports_screen.dart`, `lib/ui/screens/settings_screen.dart` | `test/widget_test.dart` |
| FR-66 | Done | New Report as a Guest opens Sign In first | `lib/ui/screens/auth_screens.dart`, `lib/ui/screens/shell.dart` | `test/widget_test.dart` |
| FR-67 | Partial | City Reports shows only category, status, date, street or area and description, newest first | `lib/ui/screens/city_reports_screen.dart`, `lib/data/report_repository.dart (PublicReport has no private fields)` | `test/report_repository_test.dart` |
| FR-68 | Done | The street or area is filled in from the position and can be corrected; empty is refused | `lib/state/new_report_controller.dart`, `lib/domain/rules.dart` | `test/new_report_controller_test.dart` |
| FR-69 | Done | New Report says which fields will be public | `lib/ui/screens/new_report_screen.dart` | Try-it step |
| FR-70 | Partial | Operators hide a report from City Reports, or show it again, with a reason that is recorded in the history (app and CRM) | `lib/ui/screens/operator_screens.dart`, `lib/crm/crm_report_page.dart`, `lib/data/report_repository.dart` | `test/report_repository_test.dart` |

**Try it:** Open the app without signing in → City Reports (public fields only) → New (Sign In opens). As the Operator, hide a report with a reason: it leaves City Reports but stays in its owner's My Reports.

**Known gaps and deviations**

- FR-65 and AC-25.6: Settings also shows the presenter's "Demo controls" switch to Guests, and the privacy contact is a placeholder ("Contact: the team's project address"), not a real address (C-01).
- FR-67, AC-25.7 and AC-26.7: When the demo server cannot be reached, the app shows one app-wide banner ("Cannot reach the server. Reports are not synced yet; retrying…") and keeps the last data it received on screen; this screen has no connection-error state with Retry and no loading state of its own. NFR-P8: City Reports shows the whole list at once, not 20 at a time.
- FR-70 and AC-27.4: the app offers hiding only to Operators, but the demo server believes the role that the request names (see C-29), so a request that claims the Operator role is accepted.
- The street or area lookup is simulated for the demo area; the real service is still to be chosen (OQ-04).

## Open questions

- [ ] Which address lookup service (EXT-10) is used, and does its free tier cover the
  demonstration? (OQ-04; affects AC-26.3.)
- [ ] OQ-10 — Which city and neighbourhood does the demonstration use? (Affects street names in
  test data.)

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| A public description names a person or gives contact details | Medium | High | FR-69 request on the form; Operators hide with a reason (FR-70, AC-27.6); no account detail ever public |
| City Reports returns more fields than FR-67 allows | Low | High | Public fields enforced where the data is held (FR-60); AC-19.8 data inspection; NFR-V8 |
| A street name plus a description identifies a person or a household | Medium | Medium | The form asks for no house number and asks Residents not to include names or contact details (FR-68, FR-69); text is still published as written, so Operators hide such reports with a reason (FR-70, AC-27.6) |
| The address lookup is unavailable | Medium | Low | The Resident enters the street or area (FR-68) |

## Traceability

| Item | Links |
|---|---|
| Goals | G-3 (PRD v1.2 Appendix A) |
| Requirements | FR-65 to FR-70 (owned); FR-01, FR-02, FR-07, FR-14, FR-15, FR-17, FR-44, FR-58, FR-60, FR-71, FR-76 (referenced) |
| Stories | US-25, US-26, US-27 |
| Acceptance criteria | AC-25.1 to AC-25.7, AC-26.1 to AC-26.7, AC-27.1 to AC-27.6 |
| Screens / wireframes | SCR-17 / WF-10; SCR-18 / WF-11; SCR-06 / WF-03, WF-04; SCR-13 / WF-07; SCR-05 / WF-02; SCR-04 / WF-14 |
| Decisions | D-130 to D-133 (guest access, sign-in on New Report, public City Reports and its fields); D-137 (criterion ownership); D-141 (no language switch on Home); D-143 (leads) |
| Open questions | OQ-04, OQ-10 |

---
*Status: Implemented with stated gaps in the Sprint 01 MVP. The requirements are those of PRD v1.2; gaps are listed under Implementation.*
