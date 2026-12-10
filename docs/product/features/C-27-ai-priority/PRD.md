# C-27 AI-suggested priority — Feature PRD

| Item | Value |
|---|---|
| Feature | C-27 — AI-suggested priority for Operators; the Operator decides |
| Priority | Should (PRD v1.2 Section 7.3, DP-13) |
| Owned requirements | FR-73 |
| Owned acceptance criteria (D-137) | AC-28.1 to AC-28.8 (8) |
| Referenced, owned elsewhere | FR-54 the Operator's own priority (C-21); FR-23, FR-08, FR-31 consent, switch and data rules (C-24); FR-39 photo replacement while Submitted (C-09); FR-60 and FR-67 never shown to Residents or Guests (C-29, C-13) |
| Screens and wireframes | SCR-13 Operator Report Detail — "AI Suggested priority" *(Should, dashed in WF-07)* |
| Lead | Fdl Abo Shaheen (the AI relay, EXT-5, and the AI evaluation; proposed) with Saeed Khoury (Operator side) — PRD Section 1 |
| Specification | [`specs/C-27-ai-priority/spec.md`](../../../../specs/C-27-ai-priority/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; technical plan pending |

## Problem

US-28 asks the application to suggest how urgent a report is "so that I notice the most urgent
reports first, while I still decide the priority". FR-73 uses the report's first photo for this
second purpose only with the Resident's consent, checked at submission and again just before the
photo is sent (DP-15), and shows the suggestion only to Operators, apart from the priority they set
(C-21).

## Evidence

- Assumption — needs validation when the feature is scheduled. No interviews were held (OQ-20). No
  accuracy target is set in this version; how it would be evaluated is open (OQ-26, Section 11.4).

## Users

- **Municipal Operator** — sees "AI Suggested priority" on a report and decides the priority.
- **Resident** — consents through the AI explanation and switch (C-24); never sees the suggestion.
- **Not for:** Guests.

## Hypothesis

We believe **an AI-suggested priority shown only to Operators, with double consent** will **help
Operators notice urgent reports first while they still decide** for **Municipal Operators**.
We'll know we're right when **all eight owned acceptance criteria pass** (*a usefulness measure is TBD,
OQ-26*).

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 8 of 8 | Acceptance tests | D-137 |
| Photos sent without both consent checks | 0 | Inspection of relay requests | DP-15, NFR-V4 |
| Resident or Guest data containing the AI-suggested priority | 0% | AC-28.4 | FR-73, NFR-S1 |
| Priority analyses per first photo | At most one | Relay limit | EXT-5 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.5. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-73 | An Operator sees, on a report, a priority of Low, Medium or High suggested by AI from the report's first photo, labelled "AI Suggested priority".<br>(1) *When it runs.* Once, automatically, after the report is stored, and only if, at submission, its owner had AI suggestions on and had accepted the current AI explanation (FR-23); this is recorded with the report.<br>(2) *Consent checked again.* Immediately before the photo is sent, AI suggestions must still be on and the AI explanation in force must have been accepted; otherwise the photo is not sent, no suggestion is shown, and no analysis of that photo starts later.<br>(3) *Photo replaced.* If the first photo is replaced or removed while the report is Submitted (FR-39), the suggestion is cleared, a result that arrives later for the earlier photo is discarded, and one analysis of the new first photo starts under the same conditions.<br>(4) *Who sees it.* Only Operators; never Residents, Guests or City Reports. It is not the report's priority, which stays as the Operator set it (FR-54), unset by default, and it never changes a status.<br>(5) *Failure and limits.* If the analysis fails, takes more than 10 seconds or returns anything other than the three values, no suggestion is shown. The input limits of FR-31 apply; it does not count toward the two category analyses of FR-28. | Operator |

**Referenced, owned elsewhere:** FR-54 (C-21) — the Operator's own priority, which the suggestion
never sets; FR-23, FR-08 and FR-31 (C-24) — the AI explanation (which names this use once C-27 is
built, FR-23 (2)), the switch and the data sent; FR-39 (C-09) — replacing the first photo while
Submitted; FR-60 and FR-67 (C-29, C-13) — never returned to Residents or Guests.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.7.

**US-28 (Should) — See an AI-suggested priority** · FR-73, FR-54 · SCR-13
*As a Municipal Operator, I want the application to suggest how urgent a report is, so that I notice
the most urgent reports first, while I still decide the priority.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-28.1 | H | A report was submitted by a Resident with AI suggestions on and the current AI explanation accepted, and its analysis returned High | The Operator opens the report | "AI Suggested priority: High" is shown, separate from the report's own priority, which is still unset | C-27 |
| AC-28.2 | X | The suggestion is shown | The Operator takes no action | The priority stays unset and the status is unchanged | C-27 |
| AC-28.3 | E | The analysis fails, times out or returns another value | The Operator opens the report | No suggestion is shown, nothing else changes, and the Operator can set a priority as usual once the report is In Review (FR-54) | C-27 |
| AC-28.4 | X | A Resident or a Guest requests the report or City Reports, by any means | The data is returned | It contains no AI-suggested priority (FR-60, FR-67) | C-27 |
| AC-28.5 | X | A report was submitted while its owner had AI suggestions off, or had not accepted the current AI explanation | The report is stored and an Operator opens it | No priority analysis request is made and no suggestion is shown; switching AI suggestions on later does not start one for this report | C-27 |
| AC-28.6 | X | A Submitted report has a priority suggestion for photo A | The owner replaces photo A with photo B (FR-39), and the result for A arrives afterwards | The suggestion for A is cleared, the late result is discarded, and only a result for photo B can be shown | C-27 |
| AC-28.7 | X | A report was submitted with AI suggestions on, and its owner then switched them off | The owner replaces the first photo while the report is Submitted (FR-39) | No priority analysis starts, and no suggestion is shown | C-27 |
| AC-28.8 | X | A report was submitted with AI suggestions on and the AI explanation accepted; before its priority analysis is sent, the explanation wording changes and the owner has not accepted the new version | The data service is about to send the photo | No photo is sent, no suggestion is shown, and no analysis of that photo starts later (FR-73, NFR-V4) | C-27 |

## Screens

| Screen | C-27 content | Wireframe |
|---|---|---|
| SCR-13 Operator Report Detail | "AI Suggested priority: Low, Medium or High", shown apart from the report's own priority (C-21); nothing when no valid result exists | WF-07 (dashed: Should-have) |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Report:** whether a priority analysis is allowed (recorded at submission), the AI-suggested
  priority with its time; seen only by Operators.
- **Sent to the AI relay (EXT-5), started by the data service:** the first photo without metadata;
  nothing identifying (FR-31, NFR-V2).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Privacy | NFR-V1, NFR-V2, NFR-V4 (no request without consent), NFR-V5, NFR-V8 |
| Security | NFR-S1 (AC-28.4), NFR-S3, NFR-S4 (only Low, Medium or High accepted), NFR-S6 (priority requests only from the data service; one per first photo), NFR-S9 (counted against the owner's daily limit) |
| Accessibility | NFR-A5, NFR-A7 |

## Edge cases (from the acceptance criteria and the requirements above)

- Owner had AI off, or the explanation not accepted, at submission: no analysis ever for that report
  (AC-28.5).
- Consent withdrawn or the explanation changed before sending: no photo sent (AC-28.7, AC-28.8).
- First photo replaced: old suggestion cleared, late result discarded (AC-28.6).
- Failure, timeout or invalid value: nothing shown, nothing else changes (AC-28.3).
- The Operator ignores the suggestion: priority stays unset, status unchanged (AC-28.2).

## Scope

**In scope (Should):** the AI-suggested priority for Operators with double consent (FR-73).

**Out of scope**
- The Operator's own priority — C-21; AI duplicate detection — C-26 (Could, DP-13).
- An accuracy target — none in this version (OQ-26).

## Dependencies

- **C-03** (the analysis runs after the report is stored), **C-17** (the Operator report detail
  shows the suggestion), **C-24** (consent, relay, data rules), **C-21** (Operator priority), **C-09** (photo
  replacement), **C-29** (checks). Built only after the MVP works.

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | AI-suggested priority | After a consenting Resident's report is stored, Operators see an AI-suggested priority apart from their own | pending | — |

## Open questions

- [ ] OQ-26 — How is the AI-suggested priority evaluated, and what exactly do Low, Medium and High
  mean for an Operator?
- [ ] OQ-05, OQ-06, OQ-24 — AI service, budget and relay limits (shared with C-24).

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Operators treat the suggestion as a decision | Medium | Medium | Labelled "AI Suggested priority", separate from the Operator's priority, never set automatically (FR-73, AC-28.2) |
| A photo is analysed without current consent | Low | High | Double consent check (DP-15, AC-28.8) |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-73 (owned); FR-08, FR-23, FR-31, FR-39, FR-54, FR-60, FR-67 (referenced) |
| Stories | US-28 |
| Acceptance criteria | AC-28.1 to AC-28.8 |
| Screens / wireframes | SCR-13 / WF-07 |
| Decisions | D-137, DP-13 (Should, Operator decides), DP-15 (double consent) |
| Open questions | OQ-05, OQ-06, OQ-24, OQ-26 |

---
*Status: DRAFT — requirements only. Technical plan pending (`/speckit-plan` after stage 2).*
