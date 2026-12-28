# C-12 Possible-duplicate suggestions — Feature PRD

| Item | Value |
|---|---|
| Feature | C-12 — Possible-duplicate suggestions while creating a report |
| Priority | Should (PRD v1.2 Section 7.3) — see the open question on the MVP below |
| Owned requirements | FR-22 |
| Owned acceptance criteria (D-137) | AC-21.1, AC-21.2, AC-21.3 (3) |
| Referenced, owned elsewhere | FR-14 coordinates (C-05); FR-15 typed location (C-06); FR-67 City Reports fields (C-13); FR-38 privacy of other residents' reports (C-08); FR-55 Operator links duplicates (C-22); FR-57 AI duplicate detection (C-26, Could) |
| Screens and wireframes | SCR-09 Possible Duplicates *(Should; no wireframe in PRD v1.2)*, reached from SCR-06 New Report |
| Lead | Fdl Abo Shaheen (Resident side: creating a report) — PRD Section 1 |
| Specification | [`specs/C-12-duplicate-suggestions/spec.md`](../../../../specs/C-12-duplicate-suggestions/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; technical plan pending |

## Problem

US-21 asks to "see whether my issue was already reported before I submit, so that I can decide
whether a new report is needed". FR-22 shows up to three possible duplicates before submission,
through four public fields only, and never blocks a report.

## Evidence

- Assumption — needs validation when the feature is scheduled. No interviews were held (OQ-20); the
  need comes from US-21.

## Users

- **Resident** — sees up to three possible duplicates before submitting a report that has
  coordinates.
- **Not for:** Guests and Operators (Operators link duplicates through C-22).

## Hypothesis

We believe **showing nearby open reports of the same category before submission** will **reduce
repeated reports without blocking anyone** for **Residents**.
We'll know we're right when **all three owned acceptance criteria pass and no report is ever blocked
by the check (AC-21.3)** (*a target for fewer duplicate reports is TBD*).

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 3 of 3 | Acceptance tests | D-137 |
| Reports blocked by the duplicate check | 0 | AC-21.3 with a failing or slow check | FR-22 |
| Suggestion data beyond category, status, street or area and date | 0% | Inspection of returned data | FR-22, NFR-V8 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.2. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-22 | Before submission, for a report that has coordinates, the application shows up to three possible duplicates: reports of the same category within 100 metres whose status is Submitted, In Review or In Progress (*values proposed*, OQ-17). For each it shows only category, status, street or area and submission date, a subset of the City Reports fields (FR-67) without the description. If the check fails or gives no answer within 5 seconds (*provisional*), the report is submitted without suggestions. The Resident can still submit a new report. | Resident |

**Referenced, owned elsewhere:** FR-14 (C-05) — only reports with coordinates are checked; FR-15
(C-06) — a typed-only location gets no suggestions; FR-67 (C-13) and FR-38 (C-08) — only public
fields of other residents' reports; FR-55 (C-22) — an Operator, not the Resident, links duplicates;
FR-57 (C-26, Could) — AI-based duplicate detection for Operators.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.7.

**US-21 (Should) — See whether my issue was already reported** · FR-22 · SCR-06, SCR-09
*As a Resident, I want to see whether my issue was already reported before I submit, so that I can
decide whether a new report is needed.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-21.1 | H | A matching report exists nearby and the new report has coordinates | The Resident presses Submit | Possible Duplicates (SCR-09) shows category, status, street or area and date only; the Resident can still submit | C-12 |
| AC-21.2 | X | The new report has only a typed location | The Resident presses Submit | No duplicate suggestions are shown | C-12 |
| AC-21.3 | E | The duplicate check fails or does not answer within 5 seconds | The Resident presses Submit | Submission continues without suggestions; the check never blocks a report (FR-22) | C-12 |

**Criteria owned elsewhere that also verify C-12:** AC-19.1 (other residents' reports only through the
limited fields of FR-22, C-29).

## Screens

| Screen | C-12 content | Wireframe |
|---|---|---|
| SCR-09 Possible Duplicates | Up to three reports with category, status, street or area and submission date only; Submit anyway; go back | — (none in PRD v1.2) |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report (read, other residents):** category, status, street or area, submission date only;
  matched by same category, within 100 metres, status Submitted, In Review or In Progress (*values
  proposed*, OQ-17).
- Nothing is written by the check; the new report is created by C-03.

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Privacy | NFR-V8, NFR-V3; FR-38 |
| Reliability | 5-second limit of FR-22 (*provisional*); NFR-R4 |
| Security | NFR-S1 |
| Accessibility | NFR-A6, NFR-A10 |

## Edge cases (from the acceptance criteria and the requirements above)

- Typed-only location: no suggestions (AC-21.2).
- Check fails or exceeds 5 seconds: submitted without suggestions (AC-21.3).
- More than three matches: at most three shown (FR-22).
- The Resident always can submit a new report (FR-22).

## Scope

**In scope (Should):** the pre-submission duplicate check and SCR-09 (FR-22).

**Out of scope**
- Linking duplicates — C-22 (Operator); AI duplicate detection — C-26 (Could).
- Joining, voting or "me too" — Won't in PRD v1.2 (Section 7.5); see the open question below.

## Dependencies

- **C-03** (submission), **C-05** (coordinates), **C-13** (public fields), **C-29** (server-side
  checks). OQ-17 values.

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Duplicate suggestions | Before submitting a report with coordinates, up to three nearby open reports of the same category are shown; the Resident can still submit | pending | — |

## Open questions

- [ ] May a report hidden from City Reports (FR-70) appear as a possible duplicate? (Not stated in
  PRD v1.2.)
- [ ] OQ-17 — Distance, statuses considered and number shown (values proposed: 100 m; Submitted, In
  Review, In Progress; three).
- [ ] **The MVP demonstration deviates from FR-22 — team decision needed.** In the MVP
  (merged with pull request #38), duplicates were moved into the MVP and work differently: matching
  by the same category on the same street text instead of 100 metres from coordinates; other
  residents' descriptions shown (FR-22 excludes the description); and the Resident can add their
  report to the existing one (PRD Section 7.5 excludes "me too", and FR-55 makes linking an Operator
  action). This is open item 0 in `HANDOFF.md`. Until the team records a decision,
  this PRD and the spec follow FR-22 as written.

- Fixed on 2026-12-27: withdrawing an original, joining a finished problem and matching street names
  (D-162 to D-166). The question above stays open.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Suggestions reveal more about other residents than intended | Medium | High | Only four public fields, no description (FR-22) — the MVP deviation above must be resolved |
| A slow check delays reporting | Low | Medium | 5-second limit; never blocks (FR-22, AC-21.3) |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-22 (owned); FR-14, FR-15, FR-38, FR-55, FR-57, FR-67 (referenced) |
| Stories | US-21 |
| Acceptance criteria | AC-21.1, AC-21.2, AC-21.3 |
| Screens / wireframes | SCR-09 / — |
| Decisions | D-137; MVP deviation pending a team decision |
| Open questions | OQ-17; 2 open team questions without a PRD number (listed under Open questions) |

---
*Status: DRAFT — requirements only. Technical plan pending (`/speckit-plan` after stage 2).*
