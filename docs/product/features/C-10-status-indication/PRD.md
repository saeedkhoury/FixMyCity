# C-10 Status indication — Feature PRD

| Item | Value |
|---|---|
| Feature | C-10 — In-app indication of status changes |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-36 |
| Owned acceptance criteria (D-137) | AC-14.3 (1) |
| Referenced, owned elsewhere | FR-34, FR-35, FR-37 My Reports and Report Detail (C-08); FR-46 to FR-51 status changes (C-18); FR-41 push notifications (C-11, Could) |
| Screens and wireframes | SCR-05 My Reports and the My Reports navigation item (WF-02); SCR-11 Report Detail (WF-05) |
| Lead | Fdl Abo Shaheen (Resident side: status tracking) — PRD Section 1 |
| Specification | [`specs/C-10-status-indication/spec.md`](../../../../specs/C-10-status-indication/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; technical plan pending |

## Problem

A Resident with several reports cannot tell which of them an Operator has acted on without opening
each one. Push notifications are only a Could-have (C-11) and need a permission many people refuse.
C-10 marks every report whose status changed since the Resident last opened it with "Updated", and
shows the number of such reports on the My Reports navigation item, so the Resident sees at a glance
that something happened (G-3). Opening a report removes its marker.

## Evidence

- Assumption — needs validation via the usability session at stage I-10. No interviews were held
  (OQ-20); the need comes from US-14 and goal G-3.

## Users

- **Resident** — sees "Updated" markers in My Reports and the count on the navigation item.
- **Not for:** Guests (no own reports) and Municipal Operators (their list is C-15).

## Hypothesis

We believe **an "Updated" marker and a count on the navigation item** will **make every status
change noticed without push notifications** for **Residents who follow their reports**.
We'll know we're right when **AC-14.3 passes and 100% of Operator status changes are marked for the
owner until they open the report**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 1 of 1 | Acceptance test | D-137 |
| Status changes marked for the owner | 100% until the owner opens the report | Test after Operator changes | G-3, FR-36 |
| Marker visible after opening or refreshing My Reports | Within 5 seconds | Timed runs after an Operator change | NFR-P5 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.4. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-36 | A report whose status has changed since the Resident last opened it carries an "Updated" marker in My Reports, and the My Reports navigation item shows the number of such reports. Opening a report removes its marker. | Resident |

**Referenced, owned elsewhere:** FR-34, FR-35 and FR-37 (C-08) — the list and detail on which the
marker appears and the stored status shown on opening or refreshing; FR-46 to FR-51 (C-18) — the
status changes that create markers; FR-41 (C-11, Could) — notifications, which do not replace the
markers.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.5.

**US-14 — Follow my reports** · FR-34 to FR-38 · SCR-05, SCR-11
*As a Resident, I want to see the status and history of my reports, so that I know what happened
without calling.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-14.1, AC-14.2, AC-14.4 to AC-14.6 | — | My Reports and Report Detail | — | (see C-08) | C-08 |
| AC-14.3 | H | An Operator changed a report's status after the Resident last opened it | The Resident opens My Reports | The report shows "Updated" and the My Reports item shows the count; opening the report removes the marker and lowers the count by one | C-10 |

**Criteria owned elsewhere that also verify C-10:** AC-16.1 (after an Operator saves In Review, the
owner sees In Review with an "Updated" marker, C-18); AC-24.3 (status changes announced to assistive
technology, X-01).

## Screens

| Screen | C-10 content | Wireframe |
|---|---|---|
| SCR-05 My Reports | An "Updated" marker on each report whose status changed since the Resident last opened it — a text label with an icon, never colour alone (NFR-A7) | WF-02 |
| Bottom navigation — My Reports item | The number of reports that carry the marker; no number when there are none | WF-02 |
| SCR-11 Report Detail | Opening the report removes its marker and lowers the count by one | WF-05 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report:** when the owner last viewed it — compared with the time of the latest status change to
  decide whether the marker is shown; updated when the owner opens Report Detail.
- **Report History Entry (read):** the date and time of the latest status change.

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | NFR-P5 (latest status, and so the marker, within 5 seconds of opening or refreshing) |
| Connection | NFR-C1 (no connection: error state with Retry; markers are not shown from stale data) |
| Accessibility | NFR-A5 (the count has an accessible label, e.g. "2 updated reports"), NFR-A6 (status changes announced without moving focus), NFR-A7 (not by colour alone) |
| Languages | FR-61 to FR-64 (C-28): "Updated" and the count label in three languages; numerals correct in right-to-left layouts |

## Edge cases (from the acceptance criteria and the requirements above)

- Opening the report removes its marker and lowers the count by one (AC-14.3).
- Two status changes before the Resident opens the report: one marker, counted once (FR-36 counts
  reports, not changes).
- The Resident opens the report on one device: the marker is gone on the next opening or refresh
  on any device, because the last-viewed time is stored with the report (PRD Section 11.1).
- No connection: no marker or count is presented as current (NFR-C1).
- With notifications refused or not built, the markers work unchanged (FR-41, C-11).
- The Resident withdraws their own report (C-09, Should): no marker, because only Operator status
  changes create one (D-142).

## Scope

**In scope (Must):** the "Updated" marker per report, the count on the My Reports navigation item,
and removing the marker when the report is opened (FR-36).

**Out of scope**
- Push notifications — C-11 (Could, FR-41).
- Markers for changes other than status changes (for example a category correction, C-20, Should) —
  FR-36 names status changes only.
- Markers for Operators — not in PRD v1.2.

## Dependencies

- **C-08** (My Reports and Report Detail); **C-18** (status changes); **C-29** (history entries
  with date and time); **C-28** (labels in three languages).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Updated markers | Reports with a status change since the last opening carry "Updated", and the navigation item shows the count; opening a report clears its marker | pending | — |

## Open questions

- [x] **Does a status change made by the Resident themself create a marker?** No — decided by the
  team on 2026-12-07 (D-142): a Resident's own Withdraw (FR-40, C-09) does not create an "Updated"
  marker; the marker is reserved for status changes made by an Operator. The MVP demonstration
  (branch `feat/mvp-demo`) was updated to match.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Markers do not clear, and Residents stop trusting them | Low | Medium | Last-viewed time stored with the report; AC-14.3 test |
| The count is announced poorly by screen readers | Medium | Low | Accessible label for the count (NFR-A5); screen-reader walk-through (NFR-A9) |

## Traceability

| Item | Links |
|---|---|
| Goals | G-3 (follow-up is visible) |
| Requirements | FR-36 (owned); FR-34, FR-35, FR-37, FR-41, FR-46 to FR-51 (referenced) |
| Stories | US-14 (shared with C-08) |
| Acceptance criteria | AC-14.3 |
| Screens / wireframes | SCR-05 / WF-02; SCR-11 / WF-05 |
| Decisions | D-137 (criterion ownership: AC-14.3 assigned to C-10), D-142 (no marker for the Resident's own Withdraw) |
| Open questions | — |

---
*Status: DRAFT — requirements only. Technical plan pending (`/speckit-plan` after stage 2).*
