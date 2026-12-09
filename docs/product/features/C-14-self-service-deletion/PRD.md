# C-14 Self-service account deletion — Feature PRD

| Item | Value |
|---|---|
| Feature | C-14 — Self-service account deletion in Settings, with the effects defined in FR-74 |
| Priority | Should (PRD v1.2 Section 7.3) |
| Owned requirements | FR-75 |
| Owned acceptance criteria (D-137) | AC-29.1, AC-29.2, AC-29.3 (3) |
| Referenced, owned elsewhere | FR-74 effects of deleting an account, and deletion on request through the contact address (C-01, Must); FR-71 privacy contact (C-01); FR-03 sign out (C-01); FR-65 Guest Home (C-13) |
| Screens and wireframes | SCR-04 Settings — Delete account *(Should, Resident)* (WF-14) |
| Lead | Fdl Abo Shaheen (Settings and account deletion, FR-74, FR-75; proposed, confirmed at stage I-1) — PRD Section 1 |
| Specification | [`specs/C-14-self-service-deletion/spec.md`](../../../../specs/C-14-self-service-deletion/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; technical plan pending |

## Problem

In the MVP an account is deleted on its owner's request to the privacy contact address (FR-74,
C-01). US-29 asks to delete one's account from Settings "so that my personal details are removed
without having to ask anyone". C-14 adds Delete account to Settings, protected by a confirmation and
the password, with exactly the effects of FR-74 (DP-14).

## Evidence

- Assumption — needs validation when the feature is scheduled. No interviews were held (OQ-20); the
  need comes from US-29 and the privacy direction of NFR-V9.

## Users

- **Resident** — deletes their own account in Settings.
- **Not for:** Guests (no account) and Operators (accounts provided by the team, NFR-S2).

## Hypothesis

We believe **a protected Delete account action in Settings** will **let Residents remove their
personal details without asking anyone** for **Residents who stop using FixMyCity**.
We'll know we're right when **all three owned acceptance criteria pass and every deletion has
exactly the effects of FR-74**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 3 of 3 | Acceptance tests | D-137 |
| Deletions without the correct password | 0 | AC-29.2 plus direct requests | FR-75 |
| Deleted accounts whose sign-in, email address or display name remain | 0 | Inspection after deletion | FR-74 (1) |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.1. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-75 | A signed-in Resident can delete their own account in Settings, after confirming and entering their password. The effects are those of FR-74, and the application then returns to Home as a Guest. | Resident |

**Referenced, owned elsewhere:** FR-74 (C-01, Must) — what deletion removes and keeps, also used for
deletion on request and after 24 months without sign-in; FR-71 (C-01) — the privacy contact, which
remains available; FR-65 (C-13) — Home as a Guest after deletion.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.7.

**US-29 (Should) — Delete my account myself** · FR-75, FR-74 · SCR-04
*As a Resident, I want to delete my account from Settings, so that my personal details are removed
without having to ask anyone.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-29.1 | H | A signed-in Resident is in Settings | They choose Delete account, confirm and enter their password | The account is deleted with the effects of FR-74, and Home opens as for a Guest | C-14 |
| AC-29.2 | E | A signed-in Resident chose Delete account | They enter a wrong password, or cancel | Nothing is deleted; with a wrong password a message next to the field says so | C-14 |
| AC-29.3 | X | The Resident has a report In Progress | They delete their account | The report stays with Operators as "Deleted account" with its history, and stays in City Reports (FR-74) | C-14 |

**Criteria owned elsewhere that also verify C-14:** AC-01.7 and AC-01.8 (the effects of FR-74 on
deletion on request, C-01).

## Screens

| Screen | C-14 content | Wireframe |
|---|---|---|
| SCR-04 Settings | Delete account (Resident only); a confirmation step and a password field with a message next to it when the password is wrong; Cancel; after deletion, Home opens as a Guest | WF-14 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **Account credentials:** the sign-in and the email address are deleted at once (FR-74 (1)).
- **User Profile:** the display name is deleted at once; the profile stays only as an anonymous
  marker with the time the account was deleted, so that its reports and history keep a valid owner
  and actor (FR-74, PRD Sections 11.1 and 11.2).
- **Report, Report Photo, Report History Entry:** kept until their own retention period; owner shown
  as "Deleted account" and history actor as "Resident (deleted account)" (FR-74 (2)).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Privacy | NFR-V7 (retention), NFR-V9 |
| Security | FR-60 (only the account itself may delete itself; checked where the data is held, C-29), NFR-S7 |
| Accessibility | NFR-A8, NFR-A10 (confirmation dialog) |

## Edge cases (from the acceptance criteria and the requirements above)

- Wrong password or Cancel: nothing deleted (AC-29.2).
- A report In Progress: stays with Operators as "Deleted account" and in City Reports (AC-29.3).
- The same email address can then create a new account, which does not see the earlier reports
  (FR-74 (3)).
- No connection during deletion: *TBD — not specified for C-14 in PRD v1.2*; NFR-R4 applies (error
  and Retry).

## Scope

**In scope (Should):** the Delete account action in Settings with confirmation and password
(FR-75).

**Out of scope**
- The effects of deletion and deletion on request — C-01 (FR-74, Must).
- Deleting reports at once — rejected by DP-14.

## Dependencies

- **C-01** (FR-74 effects; sign-in; privacy contact); **C-13** (Guest Home); **C-29** (server-side
  checks). Built only after the MVP works.

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Delete account | A Resident deletes their own account in Settings after confirming with the password, with the effects of FR-74 | pending | — |

## Open questions

- [ ] OQ-15 — How completion is confirmed to the Resident, and whether a deleted account's reports
  should be hidden from City Reports earlier than their retention period.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Accidental deletion | Low | High | Confirmation and password (FR-75) |
| Personal data left behind in reports (descriptions) | Medium | Medium | Descriptions are kept by DP-14; OQ-15 considers hiding earlier |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-75 (owned); FR-03, FR-60, FR-65, FR-71, FR-74 (referenced) |
| Stories | US-29 |
| Acceptance criteria | AC-29.1, AC-29.2, AC-29.3 |
| Screens / wireframes | SCR-04 / WF-14 |
| Decisions | D-137, DP-14 (reports kept as "Deleted account") |
| Open questions | OQ-15 |

---
*Status: DRAFT — requirements only. Technical plan pending (`/speckit-plan` after stage 2).*
