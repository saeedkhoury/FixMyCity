# Feature Specification: C-32 Liquid Glass visual style

**Feature Branch**: `docs/feature-C-32-liquid-glass` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Implemented with stated gaps in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Fdl Abo Shaheen — acceptance criteria pending (team decision)

**Input**: User description: "C-32 Liquid Glass visual style for FixMyCity (Should). Source of truth: PRD v1.2 Section 7.3 and NFR-U4 (held in X-01, D-139); decisions D-084 and D-055. PRD v1.2 has no story or acceptance criteria for C-32."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-32-liquid-glass/PRD.md) (readable companion, kept aligned with this spec) · [Design system](../../docs/design/DESIGN-SYSTEM.md) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Glass surfaces that never cost accessibility or speed (Priority: P1)

*No PRD story (Appendix A: "None yet").* Navigation bars, sheets and the New Report action use a
translucent glass style; everything else stays solid; accessibility and feedback time still pass.

**Why this priority**: It is the whole of C-32.

**Independent Test**: [NEEDS CLARIFICATION: PRD v1.2 verifies NFR-U4 by design review only; the team decides whether to add Given/When/Then criteria. If added, they must cover: glass only on navigation bars, sheets and the New Report action; never behind body text or form fields; NFR-A1 to NFR-A13 and NFR-P4 still passing]

**Acceptance Scenarios**: none in PRD v1.2 — NFR-U4 is verified by design review.

---

### Edge Cases

- Reduced transparency: glass becomes solid (NFR-A13; AC-24.4, owned by X-01).
- Reduced motion: non-essential animation removed (NFR-A12).
- Contrast is measured over real backgrounds behind the glass (NFR-A1, NFR-A2; DESIGN-SYSTEM.md Section 5).

## Requirements *(mandatory)*

### Functional Requirements

C-32 has no functional requirement. Its requirement, quoted from PRD v1.2 Section 13.7 and held in X-01 (D-139):

- **NFR-U4** *(Should)*: Translucent visual effects are used only on navigation bars, sheets and the New Report action, never behind body text or form fields, and never where they break NFR-A1 to NFR-A13 or NFR-P4. Verified by design review.

**Referenced**: NFR-A1, NFR-A2, NFR-A7, NFR-A12, NFR-A13, NFR-P4 (X-01); FR-62 (C-28).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: NFR-U4 passes the design review.
- **SC-002**: On every surface with glass, text contrast is at least 4.5:1 (3:1 for large text and controls), measured over real backgrounds (NFR-A1, NFR-A2).
- **SC-003**: With reduced transparency on, 100% of glass surfaces are solid (NFR-A13).
- **SC-004**: Feedback on screens with glass stays within 300 ms (NFR-P4).

## Assumptions

- D-084 and D-055 govern the visual direction; brand colours and tokens remain open in DESIGN-SYSTEM.md.
