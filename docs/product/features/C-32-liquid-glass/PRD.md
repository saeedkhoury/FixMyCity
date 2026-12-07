# C-32 Liquid Glass visual style — Feature PRD

| Item | Value |
|---|---|
| Feature | C-32 — "Liquid Glass" visual style: translucent, glass-like surfaces on navigation bars and sheets, as in recent Apple interfaces; a visual direction, never at the cost of accessibility or performance |
| Priority | Should (PRD v1.2 Section 7.3; D-084) |
| Owned requirements | No functional requirement. Its requirement is NFR-U4 (*Should*), which is held in the cross-cutting document X-01 with the other NFRs (D-139) and delivered by this feature |
| Owned acceptance criteria (D-137) | None — PRD v1.2 has no story or acceptance criteria for C-32 (Appendix A: "None yet"); NFR-U4 is verified by design review |
| Referenced, owned elsewhere | NFR-A1, NFR-A2 contrast, NFR-A12 reduced motion, NFR-A13 reduced transparency, NFR-P4 feedback time (X-01); FR-62 right-to-left (C-28) |
| Screens and wireframes | All screens — navigation bars, sheets and the New Report action only |
| Lead | Both team members (design and testing) — PRD Section 1 |
| Specification | [`specs/C-32-liquid-glass/spec.md`](../../../../specs/C-32-liquid-glass/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md), the [decision register](../../DECISION-REGISTER.md) and the [design system](../../../design/DESIGN-SYSTEM.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; acceptance criteria pending (team); technical plan pending |

## Problem

The team wants FixMyCity to feel modern and polished, following the translucent "Liquid Glass"
direction of recent Apple interfaces. Translucency easily lowers text contrast, distracts people who
prefer reduced motion or transparency, and costs performance on mid-range phones. C-32 applies the
glass style only where it helps — navigation bars, sheets and the New Report action — and never
where it would break accessibility or the 300-millisecond feedback target.

## Evidence

- Assumption — a visual direction chosen by the team (D-084, D-055); its value is judged in the
  design review and the usability session at stage I-10 (G-8). No interviews were held (OQ-20).

## Users

- **Everyone** — Guests, Residents and Operators see the glass surfaces; people who ask for reduced
  transparency or motion see solid surfaces and no non-essential animation.

## Hypothesis

We believe **translucent glass on navigation bars, sheets and the New Report action only** will
**make the application feel current without harming accessibility or speed** for **all users**.
We'll know we're right when **NFR-U4 passes the design review and NFR-A1, NFR-A2, NFR-A12, NFR-A13
and NFR-P4 still pass on every screen with glass** (*a usability measure is TBD*).

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| NFR-U4 | Passes | Design review | NFR-U4 |
| Contrast on glass surfaces | At least 4.5:1 for normal text and 3:1 for large text and controls, measured over real backgrounds | Contrast measurement | NFR-A1, NFR-A2 |
| Reduced transparency honoured | 100% of glass surfaces become solid | AC-24.4 (X-01) | NFR-A13 |
| Feedback time on screens with glass | Within 300 ms | Timed runs | NFR-P4 |

## Requirements

Quoted from PRD v1.2. The wording of the PRD is authoritative.

| Source | Text |
|---|---|
| Section 7.3, C-32 | "Liquid Glass" visual style: translucent, glass-like surfaces on navigation bars and sheets, as in recent Apple interfaces; a visual direction, never at the cost of accessibility or performance |
| NFR-U4 (*Should*, held in X-01) | Translucent visual effects are used only on navigation bars, sheets and the New Report action, never behind body text or form fields, and never where they break NFR-A1 to NFR-A13 or NFR-P4 — verified by design review |

**Related decisions:** D-084 (Should-have visual direction, never at the expense of accessibility,
performance or usability; translucent treatments on navigation bars, sheets and the New Report
action) and D-055 (motion, translucency and Liquid Glass must not compromise accessibility or
performance).

## User stories and acceptance criteria

**None in PRD v1.2** (Appendix A: "None yet"). NFR-U4 is verified by design review. This document
does not invent criteria.

**What the criteria must cover**, taken only from the wording of NFR-U4 and the accessibility
requirements it names (for the team to turn into Given/When/Then criteria if they want testable
scenarios beyond the design review):

1. Translucency appears only on navigation bars, sheets and the New Report action.
2. Translucency never appears behind body text or form fields.
3. NFR-A1 to NFR-A13 still pass where glass is used, including reduced transparency (NFR-A13) and
   reduced motion (NFR-A12).
4. NFR-P4 (feedback within 300 ms) still passes where glass is used.

## Screens

| Screen | C-32 content | Wireframe |
|---|---|---|
| All screens | Glass on the bottom navigation bar, sheets and the New Report action only; solid surfaces when reduced transparency is on | — (wireframes are greyscale; the style is a visual layer) |

## Data touched

- None.

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Usability | NFR-U4 (the requirement this feature delivers) |
| Accessibility | NFR-A1, NFR-A2, NFR-A7, NFR-A12, NFR-A13 |
| Performance | NFR-P4 |
| Languages | FR-62 (mirroring in right-to-left layouts, C-28) |

## Edge cases (from the requirements above)

- Reduced transparency: glass becomes solid (NFR-A13).
- Reduced motion: non-essential animation of glass elements removed (NFR-A12).
- A busy or bright background behind glass lowers contrast: contrast is measured over real
  backgrounds (DESIGN-SYSTEM.md, Section 5).

## Scope

**In scope (Should):** the glass style on navigation bars, sheets and the New Report action, within
NFR-U4.

**Out of scope**
- Glass behind body text or form fields — excluded by NFR-U4.
- Brand colours, fonts and other tokens — DESIGN-SYSTEM.md open questions.

## Dependencies

- X-01 accessibility and performance requirements; `docs/design/DESIGN-SYSTEM.md`.

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 0 | Criteria (optional) | The team decides whether design review alone verifies NFR-U4 or writes acceptance criteria | pending | — |
| 1 | Glass surfaces | Navigation bars, sheets and the New Report action use glass within NFR-U4 | pending (a floating glass navigation bar exists in the MVP demonstration, branch `feat/mvp-demo`) | — |

## Open questions

- [ ] Is design review enough to verify NFR-U4, or should the team write acceptance criteria for
  C-32?
- [ ] Target devices for the performance baseline (DESIGN-SYSTEM.md open question).

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Glass lowers contrast below NFR-A1 | Medium | Medium | Measure over real backgrounds; solid fallback |
| Blur slows mid-range phones | Medium | Medium | Glass only on a few surfaces; NFR-P4 timed runs |

## Traceability

| Item | Links |
|---|---|
| Goals | G-5 (accessible), G-8 (easy to use) |
| Requirements | NFR-U4 (held in X-01); NFR-A1, NFR-A2, NFR-A12, NFR-A13, NFR-P4, FR-62 (referenced) |
| Stories | None yet |
| Acceptance criteria | None yet |
| Screens / wireframes | All screens |
| Decisions | D-055, D-084, D-137, D-139 |
| Open questions | Verification by review or criteria; target devices |

---
*Status: DRAFT — requirements only; acceptance criteria pending team decision. Technical plan pending.*
