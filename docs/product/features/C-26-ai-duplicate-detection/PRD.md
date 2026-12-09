# C-26 AI duplicate detection — Feature PRD

| Item | Value |
|---|---|
| Feature | C-26 — AI finds reports that show the same problem, even from a different angle, and proposes them to the Operator, who decides *(needs privacy rules, OQ-18)* |
| Priority | Could (PRD v1.2 Section 7.3; DP-13) — **not scheduled until its own privacy rules are defined (OQ-18)** |
| Owned requirements | FR-57 |
| Owned acceptance criteria (D-137) | None — PRD v1.2 has no story or acceptance criteria for C-26; they are written when the feature is scheduled (PRD Section 9) |
| Referenced, owned elsewhere | FR-55 the Operator links duplicates (C-22); FR-22 Residents' duplicate suggestions (C-12); FR-23, FR-31 AI consent and data rules (C-24) |
| Screens and wireframes | None in PRD v1.2 (Operator side, SCR-13 / SCR-15 likely; *TBD when scheduled*) |
| Lead | Not assigned in PRD v1.2 (Could) |
| Specification | [`specs/C-26-ai-duplicate-detection/spec.md`](../../../../specs/C-26-ai-duplicate-detection/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; blocked by OQ-18 (privacy rules); acceptance criteria pending (team) |

## Problem

FR-57 lets AI compare the photos and locations of reports and propose to an Operator reports that may
show the same problem, even from a different angle; the Operator decides. PRD v1.2 blocks the feature
until its own privacy rules are defined (OQ-18).

## Evidence

- Assumption — needs validation if the feature is scheduled. No interviews were held (OQ-20). DP-13
  keeps it Could-have.

## Users

- **Municipal Operator** — receives proposals and decides.
- **Not for:** Guests and Residents.

## Hypothesis

We believe **AI-proposed matches that an Operator confirms** will **find duplicates that rules miss**
for **Municipal Operators** (*measurable outcome TBD; scheduling blocked by OQ-18*).

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Reports merged, linked or hidden automatically | 0 | Inspection after proposals | FR-57 |
| Acceptance criteria for FR-57 passing | All (to be written) | Acceptance tests | PRD Section 9 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.5. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-57 | The application compares the photos and locations of reports with AI assistance and proposes to an Operator reports that may show the same problem, even when it was photographed from a different angle. The Operator decides: nothing is merged, linked or hidden automatically (FR-55). Not scheduled until its own privacy rules are defined (OQ-18). | Operator |

## User stories and acceptance criteria

**None in PRD v1.2** ("written when a feature is scheduled", PRD Section 9). Not invented here.

**What the criteria must cover**, taken only from FR-57:
1. AI compares the photos and locations of reports and proposes possible same-problem reports to an
   Operator, including different angles.
2. The Operator decides; nothing is merged, linked or hidden automatically.

## Data touched

- **Report photos and locations** compared with AI assistance — *the rules (which photos, consent,
  what is sent, retention) are exactly what OQ-18 must define*.

## Non-functional requirements that apply

Owned by X-01 (D-139): NFR-V2, NFR-V4, NFR-V5, NFR-V9, NFR-S3, NFR-S4. NFR-V4 says no photo is sent
for **any** AI task without its owner's consent, so the privacy rules must cover consent for C-26.

**PRD v1.2 as written conflicts with FR-57 in these places; they are inputs to OQ-18, not resolved
here:**
- **FR-31 and NFR-V2** allow only the first photo, with nothing that identifies the Resident and no
  location, to be sent for AI analysis; FR-57 compares photos and locations of several reports.
- **EXT-5 and NFR-S6** define exactly three AI tasks (category, description, priority) with their
  callers and limits; a comparison task is not among them.
- **NFR-V4** requires each photo owner's consent; FR-57 compares reports of different Residents.

## Edge cases

- *TBD — depend on the privacy rules (OQ-18) and the criteria the team writes.*

## Scope

**In scope (Could):** AI-proposed same-problem matches for Operators (FR-57), once OQ-18 is answered.
**Out of scope:** automatic merging, linking or hiding (excluded by FR-57); proposals to Residents.

## Dependencies

- **OQ-18** (privacy rules) — blocking; **C-22** (linking); **C-24** (AI relay and consent).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 0 | Privacy rules | The team defines the privacy rules for AI comparison of reports (OQ-18) | pending — blocking | — |
| 1 | Acceptance criteria | The team writes and approves the story and criteria for FR-57 | pending | — |
| 2 | AI proposals | Operators see AI-proposed possible duplicates and decide | pending | — |

## Open questions

- [ ] **OQ-18 — privacy rules for AI comparison of reports.** Blocking: FR-57 is "not scheduled until
  its own privacy rules are defined".
- [ ] How OQ-18 resolves the conflicts with FR-31, NFR-V2, EXT-5/NFR-S6 and NFR-V4 listed above.
- [ ] Story and acceptance criteria for FR-57; screens; lead.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Residents' photos used for a purpose they did not agree to | Medium | High | Blocked until OQ-18; NFR-V4 consent |
| Operators trust a wrong match | Medium | Medium | The Operator decides; nothing automatic (FR-57) |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-57 (owned); FR-22, FR-23, FR-31, FR-55 (referenced) |
| Stories / criteria | None yet |
| Decisions | D-137, DP-13 (stays Could) |
| Open questions | OQ-18; 1 open team question without a PRD number (listed under Open questions) |

---
*Status: DRAFT — requirements only; Could; blocked by OQ-18; acceptance criteria pending team approval.*
