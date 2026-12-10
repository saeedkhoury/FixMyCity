# C-25 AI-suggested description — Feature PRD

| Item | Value |
|---|---|
| Feature | C-25 — AI-suggested description |
| Priority | Should (PRD v1.2 Section 7.3) |
| Owned requirements | FR-33 |
| Owned acceptance criteria (D-137) | AC-23.1 to AC-23.4 (4) |
| Referenced, owned elsewhere | FR-23 AI explanation and consent, FR-08 AI switch, FR-31 data sent (C-24); FR-16 description of at most 500 characters (C-03); FR-61 interface language (C-28); FR-69 the description is published as written (C-13) |
| Screens and wireframes | SCR-06 New Report — Suggest Description *(Should)* (WF-03) |
| Lead | Fdl Abo Shaheen (AI suggestion and the AI relay, EXT-5; proposed) — PRD Section 1 |
| Specification | [`specs/C-25-ai-description/spec.md`](../../../../specs/C-25-ai-description/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; technical plan pending |

## Problem

US-23 asks for a suggested description "so that describing the issue takes less effort". C-25 lets a
Resident request a description based on the first photo, in the interface language, which they can
edit, accept or discard (FR-33). It follows the consent and data rules of the category suggestion
(C-24) and never fills the field without the Resident's action.

## Evidence

- Assumption — needs validation when the feature is scheduled. No interviews were held (OQ-20); the
  need comes from US-23 ("so that describing the issue takes less effort").

## Users

- **Resident** — presses Suggest Description on New Report, with AI suggestions on and the current
  explanation accepted.
- **Not for:** Guests and Operators.

## Hypothesis

We believe **an optional, editable AI description suggestion** will **make describing an issue
easier** for **Residents who use AI suggestions**.
We'll know we're right when **all four owned acceptance criteria pass** (*a measure of description
quality or use is TBD*).

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 4 of 4 | Acceptance tests | D-137 |
| Requests per report | At most two | AC-23.3; relay limit | FR-33, NFR-S6 |
| Requests while AI suggestions are off or the explanation is not accepted | 0 | Inspection of requests | NFR-V4 |
| Answers outside 1 to 500 characters of plain text that are shown | 0 | Test with invalid answers | NFR-S4, EXT-5 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.3. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-33 | On the Resident's request, and only while AI suggestions are on and the current AI explanation is accepted (FR-23), the application proposes a description of at most 500 characters based on the first photo, in the current interface language, labelled as an AI suggestion. The Resident can edit, accept or discard it. At most two requests per report. If no usable text is returned, the description field is left as it was. | Resident |

**Referenced, owned elsewhere:** FR-23, FR-08 and FR-31 (C-24) — consent, the switch, and only the
first photo without identifying data; once C-25 is built, the AI explanation also names this use
(FR-23 (2)); FR-16 (C-03) — the 500-character limit; FR-61 (C-28) — the interface language; FR-69
(C-13) — the description is published in City Reports as written.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.7.

**US-23 (Should) — Get a description suggestion** · FR-33 · SCR-06
*As a Resident, I want a suggested description that I can edit, so that describing the issue takes
less effort.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-23.1 | H | AI suggestions are on, the current AI explanation is accepted and a first photo is selected | The Resident presses Suggest Description | A text of at most 500 characters in the interface language is proposed, labelled as an AI suggestion, and can be edited, accepted or discarded | C-25 |
| AC-23.2 | E | A request returns no usable text | The result arrives | The description field is unchanged and a message says no suggestion is available | C-25 |
| AC-23.3 | X | Two requests were made for this report | The Resident looks for the action | It is not offered | C-25 |
| AC-23.4 | X | AI suggestions are off | The Resident looks for the action | It is not offered | C-25 |

## Screens

| Screen | C-25 content | Wireframe |
|---|---|---|
| SCR-06 New Report | Suggest Description next to the description field, offered only with AI suggestions on, the explanation accepted, a first photo selected, and fewer than two requests made; the proposal labelled as an AI suggestion with edit, accept and discard; a message when no suggestion is available | WF-03 |

## Data touched

- **Sent to the AI relay (EXT-5):** the first photo without metadata and the requested interface
  language; nothing identifying (FR-31, NFR-V2).
- **Report:** the description only if the Resident accepts or edits the proposal. Whether the
  suggestion itself is recorded is not stated in PRD v1.2 (FR-32 records the category suggestion
  only) — *TBD*.

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | 10-second limit for description suggestions (EXT-5, OQ-18 note) |
| Security | NFR-S3, NFR-S4, NFR-S6 (two description requests per report), NFR-S9 (daily limit) |
| Privacy | NFR-V1, NFR-V2, NFR-V4, NFR-V5 |
| Accessibility | NFR-A6 (the result announced), NFR-A8 |

## Edge cases (from the acceptance criteria and the requirements above)

- No usable text: the field is unchanged and a message says no suggestion is available (AC-23.2).
- Two requests made: the action is not offered (AC-23.3). A request that returned no usable text
  counts toward the two (FR-33 limits requests; NFR-S6).
- AI suggestions off: the action is not offered (AC-23.4).
- An answer longer than 500 characters, or not plain text, is discarded (EXT-5: "any other answer is
  discarded").
- The Resident already typed a description: *TBD — PRD v1.2 does not say whether a proposal replaces
  or is shown apart from existing text*; the Resident must act before anything changes ("can edit,
  accept or discard").

## Scope

**In scope (Should):** the on-request description suggestion (FR-33) with its limits.

**Out of scope**
- The category suggestion — C-24; the priority suggestion — C-27.
- Translating descriptions — Won't (PRD Section 7.5).

## Dependencies

- **C-24** (consent, switch, AI relay); **C-03** (description field); **C-28** (interface language).
  Built only after the MVP works.

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Description suggestion | On request, an editable AI description appears, within the consent and two-request limits | pending | — |

## Open questions

- [ ] What happens to text the Resident already typed when a suggestion arrives? (Not stated in PRD
  v1.2.)
- [ ] Is the description suggestion recorded with the report, like the category (FR-32)? (Not stated.)
- [ ] OQ-05, OQ-06 — AI service and budget (shared with C-24).

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| The suggestion includes details from the photo that identify a person and is then published | Medium | Medium | The Resident reviews before accepting; FR-69 warning; Operators can hide (FR-70) |
| Low-quality text in Arabic or Hebrew | Medium | Low | Editable; discard available |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-33 (owned); FR-08, FR-16, FR-23, FR-31, FR-61, FR-69 (referenced) |
| Stories | US-23 |
| Acceptance criteria | AC-23.1 to AC-23.4 |
| Screens / wireframes | SCR-06 / WF-03 |
| Decisions | D-137 |
| Open questions | OQ-05, OQ-06; 2 open team questions without a PRD number (listed under Open questions) |

---
*Status: DRAFT — requirements only. Technical plan pending (`/speckit-plan` after stage 2).*
