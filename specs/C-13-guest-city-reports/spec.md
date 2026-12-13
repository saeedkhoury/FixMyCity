# Feature Specification: C-13 Guest access and City Reports

**Feature Branch**: `docs/feature-C-13-guest-city-reports` (requirements); implemented on `feat/mvp-demo`, pull request #38 (Sprint 01)

**Created**: 2026-12-06

**Status**: Implemented with stated gaps in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Saeed Khoury

**Input**: User description: "C-13 Guest access and the public City Reports list (limited summary), with Operator hiding, for FixMyCity. Source of truth: PRD v1.2 FR-65 to FR-70 and the owned acceptance criteria AC-25.1 to AC-27.6 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-13-guest-city-reports/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Look around before creating an account (Priority: P1)

*PRD US-25.* A Guest opens the application without signing in, uses Home, City Reports and
Settings, and is sent to Sign In only when pressing New Report.

**Why this priority**: The application opens without an account (D-130); every Guest and Resident
journey starts here.

**Independent Test**: Launch without an account; open Home, City Reports, My Reports and Settings;
press New Report, then create a Resident account; repeat and sign in as an Operator; repeat with the
connection off.

**Acceptance Scenarios**:

1. **AC-25.1** — **Given** No one is signed in, **When** The application is opened, **Then** Home appears with how reporting works, the six categories, the simulation notice and access to City Reports; no sign-in is requested
2. **AC-25.2** — **Given** A Guest is on Home, **When** They press New Report, **Then** Sign In opens and offers Create Account; no report form is shown
3. **AC-25.3** — **Given** A Guest pressed New Report and is on Create Account, **When** They create a Resident account, **Then** New Report opens, empty
4. **AC-25.4** — **Given** A Guest pressed New Report, **When** They sign in with an Operator account, **Then** Operator Reports opens; New Report is not offered
5. **AC-25.5** — **Given** A Guest, **When** They open My Reports, **Then** The screen says that signing in is needed to see their reports and offers Sign In and Create Account
6. **AC-25.6** — **Given** A Guest, **When** They open Settings, **Then** Only the language, the privacy contact and Sign In are offered (FR-71)
7. **AC-25.7** — **Given** A Guest's device has no connection, **When** They open the application, **Then** Home, the categories and the simulation notice appear; City Reports shows a connection-error state with Retry

---

### User Story 2 - See what has been reported in the city (Priority: P1)

*PRD US-26.* Anyone sees a public list of reports with only category, status, date, street or area
and description; a Resident sees, before submitting, what will be public.

**Why this priority**: The public list is a Must feature (D-134). It never returns the reporter's
account details, photos, exact location or other non-public fields (FR-67, D-133); text a Resident
types into the public description or street or area can still identify a person and stays published
as written until an Operator hides the report (FR-69, FR-70, AC-27.6).

**Independent Test**: Seed reports from several Residents (one hidden) and open City Reports as a
Guest; inspect the returned data; open New Report with a detected position and with a typed
location; open City Reports with no reports and with the connection off.

**Acceptance Scenarios**:

1. **AC-26.1** — **Given** Reports from several Residents exist, **When** Anyone opens City Reports, **Then** Each report shows category, status, submission date, street or area and description, newest first; no photo, exact location or reporter name is shown, and each description appears as its Resident wrote it (FR-67, FR-69)
2. **AC-26.2** — **Given** An Operator hid a report, **When** City Reports is opened, **Then** The report is not listed; its owner still sees it in My Reports
3. **AC-26.3** — **Given** A Resident on New Report has a detected position, **When** They look at the location part of the form, **Then** The street or area that will be public is shown without a house number and can be corrected
4. **AC-26.4** — **Given** A Resident typed the location and left the street or area empty, **When** They press Submit, **Then** Nothing is submitted; a message next to the street or area says it is required
5. **AC-26.5** — **Given** A Resident is on New Report, **When** They reach Submit, **Then** The form states what will be public and what will not (FR-69)
6. **AC-26.6** — **Given** No reports exist, **When** Anyone opens City Reports, **Then** The screen says that there are no reports yet
7. **AC-26.7** — **Given** The device has no connection, **When** City Reports is opened or refreshed, **Then** A connection-error state with Retry is shown

---

### User Story 3 - Hide an unsuitable report from City Reports (Priority: P1)

*PRD US-27.* An Operator hides a public report, or shows it again, with a reason that is recorded in
the history and visible to the owner; nobody else can.

**Why this priority**: Public text is published as written; hiding is the only protection against a
harmful description (FR-69, FR-70).

**Independent Test**: As an Operator, hide a listed report with a reason, try an empty reason, show
it again; request hiding as a Resident and as a Guest directly; publish a description with a
telephone number and hide it.

**Acceptance Scenarios**:

1. **AC-27.1** — **Given** A report is listed in City Reports, **When** The Operator chooses Hide from City Reports, gives a reason and saves, **Then** The report is no longer listed; its status is unchanged; the history has an entry with the reason, which the owner sees
2. **AC-27.2** — **Given** The Operator chose Hide from City Reports, **When** The reason is empty or contains only spaces, **Then** The change is refused with a message next to the reason field
3. **AC-27.3** — **Given** A report is hidden, **When** The Operator chooses Show in City Reports and saves, **Then** The report is listed again and the history records the change
4. **AC-27.4** — **Given** A Resident or a Guest, **When** They request hiding or showing a report, by any means, **Then** The request is refused (FR-60)
5. **AC-27.5** — **Given** A report is already hidden, **When** The Operator opens it, **Then** Only Show in City Reports is offered, and the hiding reason is visible in the history
6. **AC-27.6** — **Given** A Resident typed a telephone number into a public description, despite the request in FR-69, **When** Anyone opens City Reports, and then an Operator hides the report with a reason, **Then** Before hiding, the description is listed as written and no account detail of the Resident is shown; after hiding, the report is no longer listed and its owner sees the reason (FR-67, FR-69, FR-70)

---

### Edge Cases

- A hiding reason over 500 characters is outside FR-70 and refused where the data is held (NFR-S8).
- The address lookup returns no street, is unavailable, or the location was only typed: the Resident enters the street or area (FR-68).
- Withdrawn reports are not listed (FR-67), once C-09 (Should) is built.
- City Reports with 500 reports shows the first 20 within 3 seconds and loads the next 20 at the end of the list (NFR-P8).
- The returned City Reports data contains only the FR-67 fields (AC-19.8, owned by C-29).
- Descriptions and street names are shown as written in every interface language (FR-63, owned by C-28).
- Home has no language switch; a Guest chooses the language on Sign In or in Settings (D-141, owned by C-28).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.8 (owned by C-13).

- **FR-65**: Without signing in, a person (a Guest) can open the application and use Home, City Reports and Settings (the language, the privacy contact and Sign In). Home explains how reporting works and shows the six categories. My Reports tells a Guest that signing in is needed to see their own reports and offers Sign In and Create Account.
- **FR-66**: When a Guest presses New Report, Sign In opens and offers Create Account; no report form is shown before sign-in. After a Resident signs in or creates an account from there, New Report opens. An Operator who signs in goes to Operator Reports.
- **FR-67**: City Reports lists the reports of all Residents, most recently submitted first, showing for each only its category, current status, submission date, street or area (FR-68) and description. Photos, coordinates, the typed location, the reporter's display name and account details, Operator notes, rejection reasons, history, priority and AI data are never shown. Reports hidden by an Operator (FR-70) and withdrawn reports are not listed. When there are no reports, the screen says so.
- **FR-68**: Each report has a public street or area: the street name without a house number, or the neighbourhood when no street is identified. When a position was obtained, the application asks the address lookup (EXT-10) for the street name of that position and fills it in. When the lookup returns no street, is unavailable, or the location was only typed, the Resident enters it. The Resident can see and correct it before submitting, and the form asks for no house number.
- **FR-69**: Before submitting, New Report states which parts of the report will appear in City Reports (category, status, date, street or area, description) and that photos, the exact location and the Resident's display name will not. Because the description and the street or area are published as written, the form asks the Resident not to include names, contact details or a house number; an Operator can hide a report that does (FR-70).
- **FR-70**: An Operator can hide a report from City Reports, for example because its description is offensive or names a person, by giving a reason of 1 to 500 characters, and can show it again. Hiding changes nothing else about the report. Each change is recorded in the history, and the owner sees it with the reason.

**Referenced, owned by other features**: FR-71, FR-01, FR-02 (C-01), FR-07 and FR-61 to FR-64 (C-28), FR-17 (C-03), FR-14 (C-05), FR-15 (C-06), FR-44 (C-17), FR-58 and FR-60 (C-29), FR-76 (C-31, Should).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-P4, NFR-P8, NFR-R2, NFR-R4, NFR-C1, NFR-S1, NFR-S5, NFR-S8, NFR-V3, NFR-V6, NFR-V8, NFR-V9, NFR-A1 to NFR-A13.

### Key Entities

- **Report**: public street or area and whether it is hidden from City Reports (PRD Section 11.1); City Reports reads only the FR-67 fields.
- **Report History Entry**: one entry per hide or show, with the Operator as actor and the reason (FR-58).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All 20 owned acceptance criteria pass.
- **SC-002**: 100% of data returned for City Reports, and to any request without an account, contains only the FR-67 fields (NFR-V8).
- **SC-003**: City Reports shows its first 20 of 500 reports within 3 seconds of opening (NFR-P8).
- **SC-004**: 0 hide or show requests from Residents or Guests succeed in authorisation tests (AC-27.4, NFR-S1).
- **SC-005**: C-13 contributes to G-7 (at least 4 of 5 test users submit a report without help); G-7 is measured for the whole reporting flow in X-01 (NFR-U6).

## Assumptions

- The address lookup provider (EXT-10) is not yet chosen; when it is unavailable the Resident enters the street or area (FR-68).
- The simulation notice and privacy contact on Home and Settings are specified by C-01 (FR-71).
- Public text is not inspected automatically in PRD v1.2; Operators hide reports when needed (NFR-V3, FR-70).
