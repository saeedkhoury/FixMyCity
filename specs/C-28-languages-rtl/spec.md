# Feature Specification: C-28 Languages and right-to-left

**Feature Branch**: `docs/feature-C-28-languages-rtl` (requirements); implemented on `feat/mvp-demo`, pull request #38 (Sprint 01)

**Created**: 2026-12-06

**Status**: Implemented with stated gaps in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Saeed Khoury

**Input**: User description: "C-28 English, Arabic and Hebrew with right-to-left support for FixMyCity. Source of truth: PRD v1.2 FR-07 (owned here, D-138; switch on Sign In and Settings only, D-141), FR-61 to FR-64 and the owned acceptance criteria AC-04.1 to AC-04.8 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-28-languages-rtl/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Use the application in my language (Priority: P1)

*PRD US-04.* Anyone chooses English, Arabic or Hebrew; Arabic and Hebrew are mirrored right-to-left;
user text, digits, dates, photos and the logo display correctly.

**Why this priority**: The audience reads three languages (PRD Section 4); G-4 requires 100% of
interface texts in all three.

**Independent Test**: First launch with the device in Arabic and in an unsupported language; switch
to Hebrew while signed in and while offline; view an Arabic description in an English interface;
check digits, photos and the logo in Arabic; trigger a connection error in Hebrew.

**Acceptance Scenarios**:

1. **AC-04.1** — **Given** The device language is Arabic and the application is opened for the first time, **When** Home appears, **Then** It is in Arabic and laid out right-to-left
2. **AC-04.2** — **Given** The device language is not English, Arabic or Hebrew, **When** The application is opened for the first time, **Then** Home appears in English
3. **AC-04.3** — **Given** A user is signed in with the interface in English, **When** They choose Hebrew in Settings, **Then** Every screen is in Hebrew and right-to-left immediately; the user stays signed in
4. **AC-04.4** — **Given** A report has a description written in Arabic, **When** It is viewed with the interface in English, **Then** The description is shown as written, right-to-left, and is not translated
5. **AC-04.5** — **Given** The interface is in Arabic, **When** A submission date and a character count are shown, **Then** They use the digits 0 to 9
6. **AC-04.6** — **Given** The interface is in Arabic or Hebrew, **When** A report photo and the logo are shown, **Then** Neither is mirrored
7. **AC-04.7** — **Given** The device has no connection, **When** The user changes the language in Settings, **Then** The change applies to every screen at once, because changing the language needs no connection
8. **AC-04.8** — **Given** The interface is in Hebrew, **When** A submission fails because the device has no connection, **Then** The error message and the Retry action are in Hebrew and laid out right-to-left (FR-61, FR-62)

---

### Edge Cases

- Home shows no language switch; Sign In and Settings both change the same app-wide setting (D-141).
- Mixed text (Hebrew with numbers or an English street name) keeps each part in its own reading direction (FR-63).
- Maps are not mirrored (FR-62), once a map is built (C-07, C-31, Should).
- Translated text must not clip essential text in any of the three languages, at 320 to 430 pixels wide or at 200% text size (NFR-U3, NFR-U5, NFR-A4).
- The selected language is kept on the device before sign-in (PRD Section 11.1, NFR-V6).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Sections 8.1 and 8.7 (owned by C-28; FR-07 by team decision D-138). FR-07 is
narrowed by team decision D-141: the switch is on Sign In and in Settings only, not on Home.

**Effective requirement for implementation (FR-07 as narrowed by D-141):** a user, including a Guest, can choose English, Arabic or Hebrew on Sign In and in Settings. The first launch uses the device language when it is one of the three, and English otherwise. A change applies to every screen immediately, without signing out.

- **FR-07**: A user, including a Guest, can choose English, Arabic or Hebrew on Home, on Sign In and in Settings. The first launch uses the device language when it is one of the three, and English otherwise. A change applies to every screen immediately, without signing out.
- **FR-61**: Every interface text (labels, messages, errors, category and status names, the AI explanation) is available in English, Arabic and Hebrew.
- **FR-62**: In Arabic and Hebrew the layout, alignment, navigation order, back indicators and the status history are mirrored right-to-left. Photos, maps and the application logo are not mirrored.
- **FR-63**: Text entered by users is displayed as entered, in its own reading direction, and is not translated. Mixed text, such as Arabic or Hebrew with numbers or an English street name, keeps each part in its correct reading direction.
- **FR-64**: Numbers use the digits 0 to 9 in all three languages. Dates and times follow the format of the selected language.

**Referenced, owned by other features**: FR-06 (C-02), FR-65 (C-13), FR-02 (C-01); every Must-have screen of the other features must satisfy FR-61 to FR-64.

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-L1, NFR-U2, NFR-U3, NFR-U5, NFR-A4, NFR-A9, NFR-Q2.

### Key Entities

- **Selected language** on the device (before sign-in) and **preferred language** in the User Profile (signed in; field held by C-02).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All eight owned acceptance criteria pass.
- **SC-002**: 100% of interface texts on Must-have screens exist in English, Arabic and Hebrew (G-4, NFR-L1).
- **SC-003**: 0 Must-have screens clip essential text in any of the three languages (NFR-U3).
- **SC-004**: Screen tests render every Must-have screen in three languages and both directions (NFR-Q2).

## Assumptions

- The language switch appears on Sign In and in Settings, not on Home, by team decision D-141 (2026-12-07), which narrows FR-07; PRD v1.2 is not edited. Both places change one app-wide setting.
