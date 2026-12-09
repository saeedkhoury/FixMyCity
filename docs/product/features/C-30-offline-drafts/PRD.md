# C-30 Offline drafts — Feature PRD

| Item | Value |
|---|---|
| Feature | C-30 — Offline drafts, sent when a connection returns |
| Priority | Could (PRD v1.2 Section 7.3) |
| Owned requirements | FR-42 |
| Owned acceptance criteria (D-137) | None — PRD v1.2 has no story or acceptance criteria for C-30; they are written when the feature is scheduled (PRD Section 9) |
| Referenced, owned elsewhere | FR-17 to FR-20 submission rules (C-03); FR-72 session end (C-01); FR-10 to FR-12 photos (C-04) |
| Screens and wireframes | SCR-06 New Report (WF-03) — *save as draft; details TBD when scheduled* |
| Lead | Not assigned in PRD v1.2 (Could); Resident side is Fdl Abo Shaheen (PRD Section 1) |
| Specification | [`specs/C-30-offline-drafts/spec.md`](../../../../specs/C-30-offline-drafts/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; acceptance criteria pending (team); not scheduled |

## Problem

In this version a report is sent only while connected, and an unsubmitted form is lost when the
application is closed (NFR-C4). FR-42 would let a Resident save an unfinished report on the device and
submit it when a connection is available.

## Evidence

- Assumption — needs validation if the feature is scheduled. No interviews were held (OQ-20).

## Users

- **Resident** — saves an unfinished report and submits it later.
- **Not for:** Guests and Operators.

## Hypothesis

We believe **saving unfinished reports on the device** will **stop reports being lost where there is
no signal** for **Residents** (*measurable outcome TBD when scheduled*).

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Acceptance criteria for FR-42 passing | All (to be written) | Acceptance tests | PRD Section 9 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.4. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-42 | A Resident can save an unfinished report on the device and submit it when a connection is available. | Resident |

## User stories and acceptance criteria

**None in PRD v1.2** ("written when a feature is scheduled", PRD Section 9). Not invented here.

**What the criteria must cover**, taken only from FR-42:
1. A Resident saves an unfinished report on the device.
2. The Resident submits it when a connection is available, under the submission rules of FR-17 to
   FR-20.

## Data touched

- **On the device:** an unfinished report, including photos. This conflicts with the current
  version's rules — see below.

## Non-functional requirements that apply

Owned by X-01 (D-139). **PRD v1.2 states in several places that this version keeps no unsubmitted
report.** Building C-30 requires the team to revise all of them together and record the decision:
- **NFR-C4** — "This version has no offline reporting: a report is sent only while connected, and a
  form that was not submitted is lost if the application is closed." (verified by AC-13.5, C-03)
- **NFR-V6** — "The device keeps only the sign-in session and the selected language; no report is
  saved on the device for later sending in this version."
- **FR-72 and DP-07** — when the sign-in session ends, a report form that was not submitted is lost
  and the message says so (AC-02.6, C-01).
- **DP-06** — leaving New Report with unsubmitted content warns that it will be lost (AC-13.5, C-03).
- **PRD Section 12, "Local storage" row** — no report data is kept on the device in this version.

This document does not propose the new wording. Also relevant: NFR-V1 (photos without metadata) and
NFR-R3 (exactly one report per submission, X-01).

## Edge cases

- *TBD — depend on the criteria the team writes*: for example, the sign-in session has ended when the
  draft is sent, or a draft's photos can no longer be read (FR-12). FR-72 cannot serve as the rule
  for drafts as written, because it says an unsubmitted form is lost.

## Scope

**In scope (Could):** saving and later submitting an unfinished report (FR-42). **Not decided:**
whether a saved draft is sent automatically when a connection returns or only by the Resident's
action — FR-42 allows either (open question).

## Dependencies

- **C-03**, **C-04**; a team decision revising NFR-C4, NFR-V6, FR-72/DP-07, DP-06 and the
  Section 12 local-storage row. Built only after the MVP works (PRD Section 7.3).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 0 | Requirement change | The team revises NFR-C4, NFR-V6, FR-72/DP-07, DP-06 and the Section 12 local-storage row for the version that includes C-30 and records the decision | pending — blocking | — |
| 1 | Acceptance criteria | The team writes and approves the story and criteria for FR-42 | pending | — |
| 2 | Offline drafts | A Resident saves an unfinished report on the device and submits it later | pending | — |

## Open questions

- [ ] Revising NFR-C4, NFR-V6, FR-72/DP-07, DP-06 and the Section 12 local-storage row for a version
  with C-30 (blocking).
- [ ] Story and acceptance criteria for FR-42; whether sending is automatic or by the Resident; lead.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Photos and locations stored on a lost or shared phone | Medium | Medium | Privacy rules decided with the NFR-V6 revision |
| A draft submitted twice | Low | Medium | FR-19 and NFR-R3 still apply |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-42 (owned); FR-10 to FR-12, FR-17 to FR-20, FR-72 (referenced); NFR-C4, NFR-V6, FR-72/DP-07, DP-06 and the Section 12 local-storage row (must change) |
| Stories / criteria | None yet |
| Decisions | D-137 |
| Open questions | none numbered in PRD v1.2; 2 open team questions without a PRD number (listed under Open questions) |

---
*Status: DRAFT — requirements only; Could; blocked by the no-drafts rules of PRD v1.2; acceptance criteria pending team approval.*
