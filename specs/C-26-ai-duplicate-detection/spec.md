# Feature Specification: C-26 AI duplicate detection

**Feature Branch**: `docs/feature-C-26-ai-duplicate-detection` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Draft — blocked by OQ-18 (privacy rules); acceptance criteria pending (team); Could

**Input**: User description: "C-26 AI finds reports that show the same problem and proposes them to the Operator, who decides, for FixMyCity (Could). Source of truth: PRD v1.2 FR-57. Not scheduled until its privacy rules are defined (OQ-18). PRD v1.2 has no story or acceptance criteria for C-26."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-26-ai-duplicate-detection/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Review AI-proposed duplicates (Priority: P1)

*No PRD story yet.* An Operator sees reports that AI proposes as showing the same problem and decides;
nothing happens automatically.

**Why this priority**: It is the whole of C-26.

**Independent Test**: [NEEDS CLARIFICATION: the privacy rules for AI comparison of reports (OQ-18) must be defined first; FR-57 is "not scheduled until its own privacy rules are defined"]

**Acceptance Scenarios**: [NEEDS CLARIFICATION: the team writes the story and Given/When/Then criteria for FR-57 after OQ-18; they must cover AI-proposed matches, including different angles, and the Operator deciding with nothing merged, linked or hidden automatically]

---

### Edge Cases

- Nothing is merged, linked or hidden automatically (FR-57); linking stays the Operator's action (FR-55, owned by C-22).
- No photo is sent for any AI task without its owner's consent (NFR-V4); the privacy rules must say how this applies to C-26.
- PRD v1.2 as written conflicts with FR-57: FR-31 and NFR-V2 (first photo only, no location, nothing identifying), EXT-5 and NFR-S6 (three AI tasks only) and NFR-V4 (each owner's consent). These are inputs to OQ-18 and are not resolved in this spec.

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.5 (owned by C-26).

- **FR-57**: The application compares the photos and locations of reports with AI assistance and proposes to an Operator reports that may show the same problem, even when it was photographed from a different angle. The Operator decides: nothing is merged, linked or hidden automatically (FR-55). Not scheduled until its own privacy rules are defined (OQ-18).

**Referenced, owned by other features**: FR-55 (C-22), FR-22 (C-12), FR-23, FR-31 (C-24).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-V2, NFR-V4, NFR-V5, NFR-V9, NFR-S3, NFR-S4.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 0 reports are merged, linked or hidden automatically (FR-57).
- **SC-002**: All acceptance criteria the team approves for FR-57 pass.

## Assumptions

- C-26 stays Could-have (DP-13) and is not planned before OQ-18 is answered.
