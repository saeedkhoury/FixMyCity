# Feature Specification: C-25 AI-suggested description

**Feature Branch**: `docs/feature-C-25-ai-description` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Draft

**Input**: User description: "C-25 AI-suggested description, for FixMyCity (Should). Source of truth: PRD v1.2 FR-33 and the owned acceptance criteria AC-23.1 to AC-23.4 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-25-ai-description/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Get a description suggestion (Priority: P1)

*PRD US-23.* On request, with consent, the Resident receives an editable, labelled description of at
most 500 characters in the interface language, at most twice per report.

**Why this priority**: It is the whole of C-25.

**Independent Test**: With AI on, the explanation accepted and a first photo, press Suggest
Description; stub an unusable answer; make two requests; switch AI off.

**Acceptance Scenarios**:

1. **AC-23.1** — **Given** AI suggestions are on, the current AI explanation is accepted and a first photo is selected, **When** The Resident presses Suggest Description, **Then** A text of at most 500 characters in the interface language is proposed, labelled as an AI suggestion, and can be edited, accepted or discarded
2. **AC-23.2** — **Given** A request returns no usable text, **When** The result arrives, **Then** The description field is unchanged and a message says no suggestion is available
3. **AC-23.3** — **Given** Two requests were made for this report, **When** The Resident looks for the action, **Then** It is not offered
4. **AC-23.4** — **Given** AI suggestions are off, **When** The Resident looks for the action, **Then** It is not offered

---

### Edge Cases

- Any answer other than plain text of 1 to 500 characters in the requested language is discarded (EXT-5, NFR-S4).
- With C-25 built, the AI explanation also names the description use (FR-23 (2), owned by C-24).
- Text already typed when a suggestion arrives: [NEEDS CLARIFICATION: PRD v1.2 does not say whether the proposal replaces it or is shown apart; it only says the Resident can edit, accept or discard]
- Recording the description suggestion: [NEEDS CLARIFICATION: FR-32 records the category suggestion only; PRD v1.2 does not say whether a description suggestion is recorded]
- A request that returns no usable text still counts toward the two requests per report: FR-33 limits requests, not successful suggestions, and AC-23.3 removes the action after two requests were made (enforced by the relay, NFR-S6).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.3 (owned by C-25).

- **FR-33**: On the Resident's request, and only while AI suggestions are on and the current AI explanation is accepted (FR-23), the application proposes a description of at most 500 characters based on the first photo, in the current interface language, labelled as an AI suggestion. The Resident can edit, accept or discard it. At most two requests per report. If no usable text is returned, the description field is left as it was.

**Referenced, owned by other features**: FR-08, FR-23, FR-31 (C-24), FR-16 (C-03), FR-61 (C-28), FR-69 (C-13).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-S3, NFR-S4, NFR-S6, NFR-S9, NFR-V1, NFR-V2, NFR-V4, NFR-V5, NFR-A6, NFR-A8.

### Key Entities

- **AI request** (description task, EXT-5): the first photo without metadata and the requested language; nothing identifying.
- **Report**: the description, changed only by the Resident's action.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All four owned acceptance criteria pass.
- **SC-002**: 0 description requests are made while AI suggestions are off or the explanation is not accepted (NFR-V4).
- **SC-003**: At most two description requests per report, enforced by the relay (NFR-S6).

## Assumptions

- The AI relay, consent and data rules are those of C-24; the description task has a 10-second limit (EXT-5).
