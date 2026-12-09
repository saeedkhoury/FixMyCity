# C-09 Edit or withdraw — Feature PRD

| Item | Value |
|---|---|
| Feature | C-09 — Edit or withdraw a report while it is Submitted |
| Priority | Should (PRD v1.2 Section 7.3; only after the MVP works) |
| Owned requirements | FR-39, FR-40 |
| Owned acceptance criteria (D-137) | AC-20.1 to AC-20.4 (4) |
| Referenced, owned elsewhere | FR-17 required fields (C-03); FR-10 to FR-12 photos (C-04); FR-58 history (C-29); FR-49 final statuses (C-18); FR-67 withdrawn reports leave City Reports (C-13); FR-36 no marker for the owner's own Withdraw (C-10, D-142); FR-73 priority suggestion when the first photo is replaced (C-27) |
| Screens and wireframes | SCR-11 Report Detail — Edit and Withdraw while Submitted (WF-05); SCR-06 New Report reused for editing (WF-03) |
| Lead | Fdl Abo Shaheen (Resident side: report detail) — PRD Section 1 |
| Specification | [`specs/C-09-edit-withdraw/spec.md`](../../../../specs/C-09-edit-withdraw/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; technical plan pending |

## Problem

US-20 asks to "correct or withdraw my report before review starts, so that a mistake does not stay
on record". C-09 lets the owner edit or withdraw a report only while it is Submitted, records every
change in the history, and refuses the action if the status has changed meanwhile (FR-39, FR-40).

## Evidence

- Assumption — needs validation when the feature is scheduled. No interviews were held (OQ-20); the
  need comes from US-20 ("so that a mistake does not stay on record").

## Users

- **Resident** — edits or withdraws their own Submitted report from Report Detail.
- **Municipal Operator** — sees the edit history and a Withdrawn status; cannot edit (FR-51).
- **Not for:** Guests and other Residents.

## Hypothesis

We believe **edit and withdraw while a report is still Submitted** will **keep wrong reports off the
record** for **Residents who made a mistake or no longer need the report**.
We'll know we're right when **all four owned acceptance criteria pass and every edit or withdrawal
appears in the history with its date and time**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 4 of 4 | Acceptance tests | D-137 |
| Edits or withdrawals saved after review started | 0 | AC-20.3 plus direct requests | FR-39, FR-40 |
| Edits and withdrawals recorded in the history | 100% | Inspection of history entries | FR-58 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.4. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-39 | While a report's status is Submitted, its owner can edit its photos, category, location and description. Each edit adds a history entry with its date and time, the fields changed and, for category, location and description, the previous and new values. An edit attempted after the status has changed is refused with a message, and the current report is shown. | Resident |
| FR-40 | While a report's status is Submitted, its owner can withdraw it after confirming. The status becomes Withdrawn, with a history entry. A withdrawal attempted after the status has changed is refused with a message, and the current report is shown. | Resident |

**Referenced, owned elsewhere:** FR-17 (C-03) — an edit cannot clear a required field; FR-10 to FR-12
(C-04) — photo handling when editing; FR-58 (C-29) — the history entries; FR-49 (C-18) — Withdrawn
is final; FR-67 (C-13) — withdrawn reports are not listed in City Reports; FR-36 (C-10) — the
owner's own Withdraw adds no "Updated" marker (D-142); FR-73 (C-27) — replacing the first photo
affects a priority suggestion (AC-28.6, AC-28.7).

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.7.

**US-20 (Should) — Edit or withdraw before review starts** · FR-39, FR-40 · SCR-06, SCR-11
*As a Resident, I want to correct or withdraw my report before review starts, so that a mistake does
not stay on record.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-20.1 | H | A Resident's report is Submitted | They change the description and save | The report shows the new description; the history has an entry naming the description, with its previous and new values and the date and time | C-09 |
| AC-20.2 | H | A Resident's report is Submitted | They choose Withdraw and confirm | The status is Withdrawn; the report is read-only for its owner and for Operators | C-09 |
| AC-20.3 | X | An Operator moved the report to In Review while the Resident had the edit form open | The Resident saves or withdraws | The action is refused with a message and the current report is shown | C-09 |
| AC-20.4 | E | A Resident edits a Submitted report | They clear the location or the street or area and save | The edit is refused with a message next to the field; the report keeps its previous values (FR-17, FR-39) | C-09 |

**Criteria owned elsewhere that also verify C-09:** AC-19.2 (a Resident's status-change request other
than withdrawing their own Submitted report is refused, C-29); AC-28.6 and AC-28.7 (replacing the
first photo of a Submitted report and the priority suggestion, C-27).

## Screens

| Screen | C-09 content | Wireframe |
|---|---|---|
| SCR-11 Report Detail | Edit and Withdraw, shown only while the status is Submitted; a confirmation before withdrawing (DP-09); the message and current report when the action is refused | WF-05 |
| SCR-06 New Report (edit mode) | The same form, filled with the report, to change photos, category, location and description; required fields enforced (FR-17) | WF-03 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report:** photos, category, location, description (edit); status Withdrawn (withdraw).
- **Report History Entry:** one per edit (fields changed; previous and new values for category,
  location and description) and one for the withdrawal (FR-39, FR-40, FR-58).
- **Report Photo:** what is kept of a replaced photo is open (OQ-18).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Security | FR-39, FR-40 and FR-60 (edit and withdraw refused where the data is held unless by the owner and while Submitted, C-29); NFR-S1 through AC-19.2 (a Resident's status change other than withdrawing their own Submitted report is refused); NFR-S8 |
| Privacy | NFR-V1 (replacement photos without metadata), NFR-V8 |
| Reliability | NFR-R4 |
| Accessibility | NFR-A8, NFR-A10 (confirmation dialog) |

## Edge cases (from the acceptance criteria and the requirements above)

- An Operator moves the report to In Review while the owner has the form open: save or withdraw is
  refused, with a message and the current report (AC-20.3).
- Clearing the location or the street or area is refused, and the previous values stay (AC-20.4).
- Withdrawn is final (FR-49) and read-only for owner and Operators (AC-20.2); the report leaves City
  Reports (FR-67).
- The owner's own Withdraw adds no "Updated" marker (D-142).
- Replacing the first photo clears a pending priority suggestion for the old photo (AC-28.6, C-27).

## Scope

**In scope (Should):** editing (FR-39) and withdrawing (FR-40) a Submitted report by its owner, with
history entries.

**Out of scope**
- Editing after review starts, or reopening a withdrawn report — refused by FR-39, FR-40 and FR-49.
- Deleting a report — not offered to anyone (FR-51; account deletion is C-14).

## Dependencies

- **C-03**, **C-04** (form and photos); **C-29** (history, server-side checks); **C-18** (final
  statuses); **C-13** (City Reports); **C-10** (markers). Built only after the MVP works.

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Withdraw | The owner withdraws a Submitted report after confirming; history entry; refused after review starts | pending | — |
| 2 | Edit | The owner edits a Submitted report; each edit recorded with previous and new values | pending | — |

## Open questions

- [ ] OQ-18 — What is kept of a photo that a Resident replaces while editing? (Decided before C-09
  is planned.)

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| An edit and an Operator's status change happen at the same time | Medium | Medium | The edit is refused when the status has changed (FR-39, AC-20.3) |
| A replaced photo keeps personal data on record | Low | Medium | OQ-18 decided before C-09 is planned; NFR-V1 |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-39, FR-40 (owned); FR-10 to FR-12, FR-17, FR-36, FR-49, FR-58, FR-67, FR-73 (referenced) |
| Stories | US-20 |
| Acceptance criteria | AC-20.1 to AC-20.4 |
| Screens / wireframes | SCR-11 / WF-05; SCR-06 / WF-03 |
| Decisions | D-137, D-142 (no marker for the owner's Withdraw), DP-09 (confirmation before withdrawing) |
| Open questions | OQ-18 |

---
*Status: DRAFT — requirements only. Technical plan pending (`/speckit-plan` after stage 2).*
