# C-11 Push notifications — Feature PRD

| Item | Value |
|---|---|
| Feature | C-11 — Push notifications on status changes |
| Priority | Could (PRD v1.2 Section 7.3) |
| Owned requirements | FR-41 |
| Owned acceptance criteria (D-137) | None — PRD v1.2 has no story or acceptance criteria for C-11; they are written when the feature is scheduled (PRD Section 9) |
| Referenced, owned elsewhere | FR-36 in-app "Updated" markers (C-10); FR-46, FR-47, FR-49 to FR-51 status changes (C-18) and FR-48 rejection reason (C-19) |
| Screens and wireframes | None in PRD v1.2; the device's notification permission is asked only if FR-41 is built (PRD Section 12) |
| Lead | Not assigned in PRD v1.2 (Could) |
| Specification | [`specs/C-11-push-notifications/spec.md`](../../../../specs/C-11-push-notifications/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; acceptance criteria pending (team); not scheduled |

## Problem

The in-app "Updated" markers (C-10) are seen only when the Resident opens the application. FR-41
adds a notification on a status change for Residents who allow notifications, and requires the
in-app markers to work unchanged without that permission.

## Evidence

- Assumption — needs validation if the feature is scheduled. No interviews were held (OQ-20).

## Users

- **Resident** who has allowed notifications.
- **Not for:** Guests and Operators.

## Hypothesis

We believe **a notification on each status change** will **let Residents follow reports without
opening the application** for **Residents who allow notifications** (*measurable outcome TBD when
scheduled*).

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Acceptance criteria for FR-41 passing | All (to be written) | Acceptance tests | PRD Section 9 |
| In-app markers without notification permission | Work unchanged | Test with permission refused | FR-41, FR-36 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8.4. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-41 | A Resident who has allowed notifications receives a notification when the status of one of their reports changes. Without that permission, the in-app markers of FR-36 work unchanged. | Resident |

## User stories and acceptance criteria

**None in PRD v1.2** ("written when a feature is scheduled", PRD Section 9). Not invented here.

**What the criteria must cover**, taken only from FR-41 and PRD Section 12:
1. A Resident who allowed notifications receives one when a report's status changes.
2. Without the permission, the FR-36 markers work unchanged.
3. The permission is asked only if FR-41 is built, and in context, never at first launch (PRD
   Section 12).

## Data touched

- A device notification address held by the notification service (EXT-9) — *details TBD at
  planning*; the notification content is not specified in PRD v1.2.

## Non-functional requirements that apply

Owned by X-01 (D-139): NFR-V9 (minimum personal data), NFR-S7, NFR-A6; FR-61 (C-28) — text in three
languages.

## Edge cases

- Permission refused: markers only (FR-41).
- The Resident's own Withdraw: no "Updated" marker (D-142). Whether it sends a notification is *TBD —
  the team decides when scheduling, consistent with D-142*.

## Scope

**In scope (Could):** notifications on status changes (FR-41). **Out of scope:** notifications to
Operators or Guests; email or SMS — not in PRD v1.2.

## Dependencies

- **C-10**, **C-18**; **EXT-9** notification service. Built only after the MVP works (PRD Section 7.3).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 0 | Acceptance criteria | The team writes and approves the story and criteria for FR-41 | pending | — |
| 1 | Notifications | Residents who allowed notifications are told about status changes | pending | — |

## Open questions

- [ ] Story and acceptance criteria for FR-41 (when scheduled).
- [ ] Notification content and whether the Resident's own Withdraw notifies (D-142 applies to
  markers).
- [ ] Notification service (EXT-9) and lead.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Notification text on a lock screen reveals report details | Low | Medium | Content decided with NFR-V9 in mind when scheduled |

## Traceability

| Item | Links |
|---|---|
| Goals | None in PRD v1.2 (Appendix A lists no goal for this feature) |
| Requirements | FR-41 (owned); FR-36, FR-46 to FR-51 (referenced) |
| Stories / criteria | None yet |
| Decisions | D-137, D-142 |
| Open questions | none numbered in PRD v1.2; 3 open team questions without a PRD number (listed under Open questions) |

---
*Status: DRAFT — requirements only; Could; acceptance criteria pending team approval.*
