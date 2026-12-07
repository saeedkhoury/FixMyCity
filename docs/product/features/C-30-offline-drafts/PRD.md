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

In this version a report can be sent only while connected, and an unsubmitted form is lost when the
application is closed (NFR-C4). A Resident who finds a problem in a place with no signal must
remember to report it later. C-30 would let the Resident save an unfinished report on the device and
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

Owned by X-01 (D-139). **Building C-30 requires changing two approved requirements, which state the
current version's limits:**
- **NFR-C4** — "This version has no offline reporting: a report is sent only while connected, and a
  form that was not submitted is lost if the application is closed."
- **NFR-V6** — "The device keeps only the sign-in session and the selected language; no report is
  saved on the device for later sending in this version."

Also relevant: NFR-V1 (photos without metadata), NFR-R3 (exactly one report per submission).

## Edge cases

- *TBD — depend on the criteria the team writes*: for example, the sign-in session has ended when the
  draft is sent (FR-72), or a draft's photos can no longer be read (FR-12).

## Scope

**In scope (Could):** saving and later submitting an unfinished report (FR-42). **Out of scope:**
automatic background sending without the Resident's action — *not specified in PRD v1.2; TBD*.

## Dependencies

- **C-03**, **C-04**; a decision to revise NFR-C4 and NFR-V6. Scheduled only after the MVP and Should
  features.

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 0 | Requirement change | The team revises NFR-C4 and NFR-V6 for the version that includes C-30 and records the decision | pending — blocking | — |
| 1 | Acceptance criteria | The team writes and approves the story and criteria for FR-42 | pending | — |
| 2 | Offline drafts | A Resident saves an unfinished report on the device and submits it later | pending | — |

## Open questions

- [ ] Revising NFR-C4 and NFR-V6 for a version with C-30 (blocking).
- [ ] Story and acceptance criteria for FR-42; whether sending is automatic or by the Resident; lead.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Photos and locations stored on a lost or shared phone | Medium | Medium | Privacy rules decided with the NFR-V6 revision |
| A draft submitted twice | Low | Medium | FR-19 and NFR-R3 still apply |

## Traceability

| Item | Links |
|---|---|
| Goals | G-2 |
| Requirements | FR-42 (owned); FR-10 to FR-12, FR-17 to FR-20, FR-72 (referenced); NFR-C4, NFR-V6 (must change) |
| Stories / criteria | None yet |
| Decisions | D-137 |

---
*Status: DRAFT — requirements only; Could; blocked by NFR-C4 and NFR-V6; acceptance criteria pending team approval.*
