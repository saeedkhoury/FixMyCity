# Feature Specification: C-33 Served areas and coverage check

**Feature Branch**: `docs/feature-C-33-partner-areas-coverage` (requirements only; implementation branch created at build time)

**Created**: 2026-12-23

**Status**: Draft — based on decisions that stay PROPOSED until both team members agree

**Input**: Issue #46 and the team's answers of 2026-12-23 (D-144, D-146, D-149, D-150, D-152 to D-155, D-160, D-161).

**Sources**: [Decision register](../../docs/product/DECISION-REGISTER.md) · [ADR-0002](../../docs/architecture/adr/0002-admin-app-and-area-scoping.md) · [PRD v1.2](../../docs/product/PRD.md) · [Feature PRD](../../docs/product/features/C-33-partner-areas-coverage/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: PRD v1.2 has no requirement for this feature, so its requirements and criteria have their own numbers (C33-R, C33-AC). FR-, AC- and NFR- numbers always mean PRD v1.2.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Know at once whether my place is served (Priority: P1)

As a Resident, I want to know immediately whether FixMyCity works in this place, so that I do not fill in a report that cannot be sent.

**Why this priority**: It prevents reports that nobody would handle.

**Independent Test**: Set positions inside, outside and exactly on a border, and submit each report.

**Acceptance Scenarios**:

1. **C33-AC1** — **Given** Kefar Kanna is an open area, **When** the Resident's position inside its border is detected, **Then** the form shows the area Kefar Kanna and the report can be submitted
2. **C33-AC2** — **Given** the Resident has added a photo and a description, **When** a position outside every open area is set, **Then** the not-available message appears next to the location; pressing Submit sends nothing and names the location; the photo and description stay
3. **C33-AC3** — **Given** the not-available message is shown, **When** the Resident opens the list of available places, **Then** the names of all open areas are shown in the interface language
4. **C33-AC4** — **Given** two areas have borders near each other, **When** a position exactly on the border of one of them is set, **Then** that area is shown
5. **C33-AC5** — **Given** the Resident typed a location in Haifa, **When** a detected position in Nazareth is also attached, **Then** the area is Nazareth
6. **C33-AC6** — **Given** a location outside every area is set, **When** the Resident changes it to a place in an open area, **Then** the message disappears, the area's name is shown and the report can be submitted
7. **C33-AC7** — **Given** an area closed after the Resident set the location, **When** the Resident submits, **Then** nothing is stored; the not-available message is shown; every entry stays
8. **C33-AC8** — **Given** a report was stored but the answer was lost, and its area has closed since, **When** the Resident presses Retry, **Then** the stored report is confirmed and no second report is created
9. **C33-AC9** — **Given** a request with a position outside every open area is sent directly to the data service, **When** the service receives it, **Then** it is refused and nothing is stored

---

### User Story 2 - Give the municipality when I type the location (Priority: P2)

As a Resident who does not share a position, I want to say which municipality the place is in, so that the right people receive my report.

**Why this priority**: Typed text has no position to check (FR-15).

**Independent Test**: Refuse location access, type a location, and submit with a listed municipality, without one, and with "My municipality is not listed".

**Acceptance Scenarios**:

1. **C33-AC10** — **Given** only a typed location exists, **When** the Resident chooses Nazareth and submits, **Then** the report is stored for Nazareth, marked as chosen by the Resident
2. **C33-AC11** — **Given** only a typed location exists and no municipality is chosen, **When** the Resident presses Submit, **Then** nothing is sent and a message next to the field asks for the municipality
3. **C33-AC12** — **Given** only a typed location exists, **When** the Resident chooses "My municipality is not listed", **Then** the not-available message is shown and the report cannot be submitted
4. **C33-AC13** — **Given** a detected position is wrongly outside the border, **When** the Resident removes it, types the location and chooses the municipality, **Then** the report can be submitted

---

### User Story 3 - Continue when the check cannot run (Priority: P2)

As a Resident with a weak connection, I want to keep my entries and try again, so that nothing I wrote is lost.

**Why this priority**: A weak connection is common outdoors.

**Independent Test**: Turn the connection off before the area list is loaded, set a location, turn it on again and press Retry.

**Acceptance Scenarios**:

1. **C33-AC14** — **Given** the list of areas cannot be loaded, **When** the Resident sets a location, **Then** "not checked" is shown with Retry; the rest of the form works; pressing Submit sends nothing and names the location
2. **C33-AC15** — **Given** the location is "not checked" and the connection is back, **When** the Resident presses Retry, **Then** the check runs and its result is shown; every entry is unchanged

---

### User Story 4 - Keep AI and accessibility rules (Priority: P2)

As a Resident, I want my photo analysed only when a report is possible, and messages I can perceive.

**Why this priority**: Photos and positions are personal data (constitution, principle II).

**Independent Test**: Count AI and address-lookup requests while the location is outside; check every message with a screen reader in three languages.

**Acceptance Scenarios**:

1. **C33-AC16** — **Given** the location is outside every open area and AI suggestions are on and accepted, **When** the Resident adds the first photo, **Then** no AI request and no address-lookup request is sent
2. **C33-AC17** — **Given** a photo was added while the location was outside, **When** the location is changed to an open area, **Then** one category analysis starts, under the rules of FR-23, FR-24 and FR-28
3. **C33-AC18** — **Given** a screen reader is on and the interface is in Arabic, **When** the not-available message appears, **Then** it is announced in Arabic without moving the focus, and the layout is right-to-left
4. **C33-AC19** — **Given** text size is 200% and Reduce Transparency is on, **When** the message is shown, **Then** the whole text is readable on an opaque surface with a contrast of at least 4.5:1

---

### Edge Cases

- A position exactly on a border counts as inside. Borders may not overlap or touch (C-35), so at most one area matches.
- The Resident chooses the wrong municipality: the Operator rejects the report with a reason and the Resident sends a new one (D-156, C-34).
- No area is open: every location gets the not-available message.
- The form is open while an area closes: the check at submission decides.
- A Guest sees no coverage information before signing in; New Report asks for sign-in first (FR-66).
- Offline drafts (C-30, Could): a draft is checked when it is sent, not when it is saved.

## Requirements *(mandatory)*

### Functional Requirements

- **C33-R1** (Resident): The application uses a list of served areas. Each has a name in English, Arabic and Hebrew, a border, and a state: open or closed. Only an open area accepts new reports.
- **C33-R2** (Resident): When a report has a position, detected (FR-14) or set on a map (FR-21), its area is the open area whose border contains that position. A position exactly on a border counts as inside. There is no margin outside a border. If typed text and a position both exist, the position decides.
- **C33-R3** (Resident): When a report has only a typed location (FR-15), the Resident must choose the municipality from the list of open areas. Nothing is chosen in advance, even when there is only one area. The last entry of the list is "My municipality is not listed".
- **C33-R4** (Resident): The check runs each time the location is set, changed or removed. Its result is shown next to the location: the area's name when the place is served, or a message when it is not.
- **C33-R5** (Resident): When the place is outside every open area, or the Resident chose "My municipality is not listed", the not-available message is shown with an action that lists the available places. The report cannot be submitted: pressing Submit sends nothing and names the location as the item to correct, as FR-17 does for a missing item. Everything already entered stays.
- **C33-R6** (Resident): While the location is known to be outside every open area, no AI analysis starts (category or description) and the position is not sent to the address lookup. If a photo was added meanwhile, its first analysis starts, under the rules of FR-23, FR-24 and FR-28, once the location is in an open area. An analysis that is already running ends normally. Before any location is set, AI analysis works as PRD v1.2 describes.
- **C33-R7** (Resident): When the list of areas cannot be loaded, the location is shown as "not checked" with Retry. The Resident can continue with the rest of the form, but the report cannot be submitted until the check succeeds.
- **C33-R8** (Resident): The check is repeated where the data is held when the report is submitted, and that answer is final. If the area is no longer open, nothing is stored, the not-available message is shown, and the entries stay. A retry of a report that was already stored is confirmed (FR-20), even if its area has closed since.
- **C33-R9** (Resident): A Resident can remove a detected position that is wrong, type the location and choose the municipality instead.
- **C33-R10** (Resident): Every message of this feature exists in English, Arabic and Hebrew, is announced by a screen reader without moving the focus, uses an icon and text and not colour alone, and has a text contrast of at least 4.5:1. The layout is mirrored in Arabic and Hebrew; the map and the borders are not.

**Referenced, owned by other features**: FR-14 (C-05), FR-15 (C-06), FR-16 to FR-20 (C-03), FR-21 (C-07, Should), FR-23 to FR-29 (C-24), FR-33 (C-25, Should), FR-66 to FR-68 (C-13), FR-61 to FR-64 (C-28); area of a stored report (C-34); managing areas (C-35)

### Screens and texts

The check result appears on SCR-06, next to the location, and on SCR-08 before the Resident confirms.
The municipality list appears on SCR-08, only when no position is attached.

The Arabic and Hebrew texts are drafts; a native speaker must check them.

| Where | English | Arabic | Hebrew |
|---|---|---|---|
| Place served | Area: {name} | المنطقة: {name} | אזור: {name} |
| Not available | FixMyCity is not available in this place yet. Choose another location to send this report. | تطبيق FixMyCity غير متاح في هذا المكان بعد. اختر موقعًا آخر لإرسال هذا البلاغ. | FixMyCity עדיין לא זמינה במקום הזה. יש לבחור מיקום אחר כדי לשלוח את הדיווח. |
| Action | See available places | عرض الأماكن المتاحة | הצגת המקומות הזמינים |
| Municipality field | Municipality | البلدية | רשות מקומית |
| Last entry | My municipality is not listed | بلديتي غير موجودة في القائمة | הרשות שלי לא ברשימה |
| Municipality missing | Choose the municipality of this place. | اختر البلدية التي يقع فيها هذا المكان. | יש לבחור את הרשות המקומית של המקום. |
| Not checked | We could not check this location. Check your connection and try again. | تعذّر التحقق من هذا الموقع. تحقّق من الاتصال وحاول مرة أخرى. | לא הצלחנו לבדוק את המיקום. יש לבדוק את החיבור ולנסות שוב. |

| Element | Screen-reader label | Contrast and size |
|---|---|---|
| Place served | "Area: " and the name | Text 4.5:1 |
| Not available, Municipality missing, Not checked | "Error: " and the full message; announced when it appears | Text 4.5:1 on an opaque or measured background; icon 3:1 |
| See available places, Retry | The visible text, as a button | Text 4.5:1; at least 48 by 48 |
| Municipality field | "Municipality, required" and the chosen value | Text 4.5:1; at least 48 by 48 |

### Non-functional requirements that apply

- NFR-C1, NFR-C2, NFR-R4 (connection and retry); NFR-S8 (values checked where the data is held).
- NFR-V6, NFR-V8, NFR-V9 (privacy). The area is not added to City Reports, which keeps the fields of FR-67.
- NFR-A1 to NFR-A13, in particular NFR-A5, NFR-A7 and NFR-A8; FR-61 to FR-64 (languages).

### Key Entities

- **Served area** (read): name in three languages, border, open or closed. Not personal data; kept in memory only, so NFR-V6 is unchanged.
- **Report** (written at submission): its area, and whether the area came from the position or from the Resident's choice.
- The position is compared with the borders on the device. It is sent only with the submitted report, or to the address lookup (FR-68) once the place is known to be served.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All 19 owned acceptance criteria pass.
- **SC-002**: Stored reports without a served area: 0 (inspection of stored test data).
- **SC-003**: Time from a position to the answer on screen: At most 1 second, with the area list loaded (provisional) (timed runs on the test device).
- **SC-004**: AI analyses started while the location is known to be outside: 0 (request counting in tests).

## Assumptions

- Decisions D-144, D-146, D-149, D-150, D-152 to D-155, D-160, D-161 are approved as written. If one changes, this specification changes with it.
- The feature is built after the Must features of PRD v1.2 (D-160).
- Each border is a simplified outline that the team has checked on a map.
