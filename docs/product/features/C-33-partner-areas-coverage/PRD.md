# C-33 Served areas and coverage check — Feature PRD

| Item | Value |
|---|---|
| Feature | C-33 — The app accepts a report only for a place that FixMyCity serves, and tells the Resident at once when it does not |
| Priority | Should, after the Must features (D-160). New scope beyond PRD v1.2 |
| Owned requirements | C33-R1 to C33-R10 |
| Owned acceptance criteria | C33-AC1 to C33-AC19 (19) |
| Referenced, owned elsewhere | FR-14 (C-05), FR-15 (C-06), FR-16 to FR-20 (C-03), FR-21 (C-07, Should), FR-23 to FR-29 (C-24), FR-33 (C-25, Should), FR-66 to FR-68 (C-13), FR-61 to FR-64 (C-28); area of a stored report (C-34); managing areas (C-35) |
| Screens | SCR-06 New Report, SCR-08 Set Location |
| Lead | Fdl Abo Shaheen (documents); implementation lead not assigned yet |
| Specification | [`specs/C-33-partner-areas-coverage/spec.md`](../../../../specs/C-33-partner-areas-coverage/spec.md) — governs implementation |
| Source of truth | [Decision register](../../DECISION-REGISTER.md) (D-144, D-146, D-149, D-150, D-152 to D-155, D-160, D-161), [ADR-0002](../../../architecture/adr/0002-admin-app-and-area-scoping.md) and [PRD v1.2](../../PRD.md) |
| Status | DRAFT — based on decisions that stay PROPOSED until both team members agree; technical plan pending |

PRD v1.2 has no requirement for this feature, so its requirements and criteria have their own numbers (C33-R, C33-AC). FR-, AC- and NFR- numbers always mean PRD v1.2.

## Problem

FixMyCity will serve several areas, each handled by its own Operators (D-148). A report from anywhere
else would reach nobody. The Resident must learn this when the location is set, not after filling in
the whole form.

A **served area** is a municipality whose reports FixMyCity accepts. The issues call it a "partner
area"; the interface does not use that word, because every municipality here is simulated (FR-71).
The first areas are Tiberias, Kefar Kanna, Nazareth and Haifa (D-153).

## Evidence

- Assumption, not validated with users. No interviews were held (OQ-20). The need comes from the team
  (issue #46).

## Users

- **Resident** — sets a location and learns at once whether a report can be sent.
- **Not for:** Guests, who cannot open New Report (FR-66), and Operators, who do not create reports.

## Hypothesis

We believe **checking the place as soon as the location is set** will **stop reports that nobody would
handle and save Residents wasted effort**. We'll know we're right when **no stored report lies outside
a served area and every owned criterion passes**.

## Success metrics

| Metric | Target | How measured |
|---|---|---|
| Owned acceptance criteria passing | 19 of 19 | Acceptance tests |
| Stored reports without a served area | 0 | Inspection of stored test data |
| Time from a position to the answer on screen | At most 1 second, with the area list loaded (provisional) | Timed runs on the test device |
| AI analyses started while the location is known to be outside | 0 | Request counting in tests |

## Requirements (owned)

| ID | Requirement | Users |
|---|---|---|
| C33-R1 | The application uses a list of served areas. Each has a name in English, Arabic and Hebrew, a border, and a state: open or closed. Only an open area accepts new reports. | Resident |
| C33-R2 | When a report has a position, detected (FR-14) or set on a map (FR-21), its area is the open area whose border contains that position. A position exactly on a border counts as inside. There is no margin outside a border. If typed text and a position both exist, the position decides. | Resident |
| C33-R3 | When a report has only a typed location (FR-15), the Resident must choose the municipality from the list of open areas. Nothing is chosen in advance, even when there is only one area. The last entry of the list is "My municipality is not listed". | Resident |
| C33-R4 | The check runs each time the location is set, changed or removed. Its result is shown next to the location: the area's name when the place is served, or a message when it is not. | Resident |
| C33-R5 | When the place is outside every open area, or the Resident chose "My municipality is not listed", the not-available message is shown with an action that lists the available places. The report cannot be submitted: pressing Submit sends nothing and names the location as the item to correct, as FR-17 does for a missing item. Everything already entered stays. | Resident |
| C33-R6 | While the location is known to be outside every open area, no AI analysis starts (category or description) and the position is not sent to the address lookup. If a photo was added meanwhile, its first analysis starts, under the rules of FR-23, FR-24 and FR-28, once the location is in an open area. An analysis that is already running ends normally. Before any location is set, AI analysis works as PRD v1.2 describes. | Resident |
| C33-R7 | When the list of areas cannot be loaded, the location is shown as "not checked" with Retry. The Resident can continue with the rest of the form, but the report cannot be submitted until the check succeeds. | Resident |
| C33-R8 | The check is repeated where the data is held when the report is submitted, and that answer is final. If the area is no longer open, nothing is stored, the not-available message is shown, and the entries stay. A retry of a report that was already stored is confirmed (FR-20), even if its area has closed since. | Resident |
| C33-R9 | A Resident can remove a detected position that is wrong, type the location and choose the municipality instead. | Resident |
| C33-R10 | Every message of this feature exists in English, Arabic and Hebrew, is announced by a screen reader without moving the focus, uses an icon and text and not colour alone, and has a text contrast of at least 4.5:1. The layout is mirrored in Arabic and Hebrew; the map and the borders are not. | Resident |

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case.

**Know at once whether my place is served**
*As a Resident, I want to know immediately whether FixMyCity works in this place, so that I do not fill in a report that cannot be sent.*

| AC | Type | Requirement | Given | When | Then |
|---|---|---|---|---|---|
| C33-AC1 | H | C33-R1, C33-R2, C33-R4 | Kefar Kanna is an open area | the Resident's position inside its border is detected | the form shows the area Kefar Kanna and the report can be submitted |
| C33-AC2 | E | C33-R4, C33-R5 | the Resident has added a photo and a description | a position outside every open area is set | the not-available message appears next to the location; pressing Submit sends nothing and names the location; the photo and description stay |
| C33-AC3 | H | C33-R5 | the not-available message is shown | the Resident opens the list of available places | the names of all open areas are shown in the interface language |
| C33-AC4 | X | C33-R2 | two areas have borders near each other | a position exactly on the border of one of them is set | that area is shown |
| C33-AC5 | X | C33-R2 | the Resident typed a location in Haifa | a detected position in Nazareth is also attached | the area is Nazareth |
| C33-AC6 | H | C33-R4 | a location outside every area is set | the Resident changes it to a place in an open area | the message disappears, the area's name is shown and the report can be submitted |
| C33-AC7 | X | C33-R1, C33-R8 | an area closed after the Resident set the location | the Resident submits | nothing is stored; the not-available message is shown; every entry stays |
| C33-AC8 | X | C33-R8 | a report was stored but the answer was lost, and its area has closed since | the Resident presses Retry | the stored report is confirmed and no second report is created |
| C33-AC9 | E | C33-R8 | a request with a position outside every open area is sent directly to the data service | the service receives it | it is refused and nothing is stored |

**Give the municipality when I type the location**
*As a Resident who does not share a position, I want to say which municipality the place is in, so that the right people receive my report.*

| AC | Type | Requirement | Given | When | Then |
|---|---|---|---|---|---|
| C33-AC10 | H | C33-R3 | only a typed location exists | the Resident chooses Nazareth and submits | the report is stored for Nazareth, marked as chosen by the Resident |
| C33-AC11 | E | C33-R3 | only a typed location exists and no municipality is chosen | the Resident presses Submit | nothing is sent and a message next to the field asks for the municipality |
| C33-AC12 | X | C33-R3, C33-R5 | only a typed location exists | the Resident chooses "My municipality is not listed" | the not-available message is shown and the report cannot be submitted |
| C33-AC13 | X | C33-R9 | a detected position is wrongly outside the border | the Resident removes it, types the location and chooses the municipality | the report can be submitted |

**Continue when the check cannot run**
*As a Resident with a weak connection, I want to keep my entries and try again, so that nothing I wrote is lost.*

| AC | Type | Requirement | Given | When | Then |
|---|---|---|---|---|---|
| C33-AC14 | E | C33-R7 | the list of areas cannot be loaded | the Resident sets a location | "not checked" is shown with Retry; the rest of the form works; pressing Submit sends nothing and names the location |
| C33-AC15 | H | C33-R7 | the location is "not checked" and the connection is back | the Resident presses Retry | the check runs and its result is shown; every entry is unchanged |

**Keep AI and accessibility rules**
*As a Resident, I want my photo analysed only when a report is possible, and messages I can perceive.*

| AC | Type | Requirement | Given | When | Then |
|---|---|---|---|---|---|
| C33-AC16 | X | C33-R6 | the location is outside every open area and AI suggestions are on and accepted | the Resident adds the first photo | no AI request and no address-lookup request is sent |
| C33-AC17 | H | C33-R6 | a photo was added while the location was outside | the location is changed to an open area | one category analysis starts, under the rules of FR-23, FR-24 and FR-28 |
| C33-AC18 | H | C33-R10 | a screen reader is on and the interface is in Arabic | the not-available message appears | it is announced in Arabic without moving the focus, and the layout is right-to-left |
| C33-AC19 | X | C33-R10 | text size is 200% and Reduce Transparency is on | the message is shown | the whole text is readable on an opaque surface with a contrast of at least 4.5:1 |

## Screens and texts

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

## Data touched

- **Served area** (read): name in three languages, border, open or closed. Not personal data; kept in memory only, so NFR-V6 is unchanged.
- **Report** (written at submission): its area, and whether the area came from the position or from the Resident's choice.
- The position is compared with the borders on the device. It is sent only with the submitted report, or to the address lookup (FR-68) once the place is known to be served.

## Non-functional requirements that apply

- NFR-C1, NFR-C2, NFR-R4 (connection and retry); NFR-S8 (values checked where the data is held).
- NFR-V6, NFR-V8, NFR-V9 (privacy). The area is not added to City Reports, which keeps the fields of FR-67.
- NFR-A1 to NFR-A13, in particular NFR-A5, NFR-A7 and NFR-A8; FR-61 to FR-64 (languages).

## Edge cases

- A position exactly on a border counts as inside. Borders may not overlap or touch (C-35), so at most one area matches.
- The Resident chooses the wrong municipality: the Operator rejects the report with a reason and the Resident sends a new one (D-156, C-34).
- No area is open: every location gets the not-available message.
- The form is open while an area closes: the check at submission decides.
- A Guest sees no coverage information before signing in; New Report asks for sign-in first (FR-66).
- Offline drafts (C-30, Could): a draft is checked when it is sent, not when it is saved.

## Scope

**In scope:** the coverage check at location entry and at submission, the municipality list for typed locations, the messages, and the list of available places.

**Out of scope**
- "Notify me when this area becomes available" (D-146).
- A margin around borders (D-155).
- Adding or changing areas — C-35. What Operators see — C-34.
- Showing the area in City Reports.

## Existing documents that must change

These are not changed yet. They are updated once the decisions are approved. PRD v1.2 is never edited.

| Document | Change |
|---|---|
| C-03 Create a report | A missing municipality and a location outside every area stop submission (with FR-17) |
| C-05 Automatic location | The position is checked before it is used |
| C-06 Manual location | The municipality list for a typed location |
| C-07 Map pin | The check runs when the pin is set |
| C-13 City Reports | The address lookup waits for the coverage check (FR-68) |
| C-24 AI category, C-25 AI description | No analysis while the location is outside |
| C-30 Offline drafts | The check runs when a draft is sent |

**Deviations from PRD v1.2:** FR-15 and FR-17 (a municipality is required for a typed location); FR-24 (the first analysis can wait for a served location). The issue asked for a disabled Submit button; Submit stays pressable and names the problem instead, as FR-17 does, because a disabled button does not explain itself.

## Dependencies

- C-05 and C-06 (location), C-03 (form), C-35 or a script (the list of areas with borders).

## Open questions

- None for the requirements. The one-second target is provisional and is confirmed by timed runs.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| A simplified border excludes a real street | Medium | Medium | Check each border on the map before opening the area (C-35); typed location as a way out |
| Residents think a real municipality takes part | Medium | High | No "partner" wording; the notice of FR-71 |
| A Resident chooses the wrong municipality | Medium | Low | Rejection with a reason (D-156) |

---
*Status: DRAFT — awaiting Saeed's review. Technical plan pending.*
