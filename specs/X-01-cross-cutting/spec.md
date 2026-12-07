# Feature Specification: X-01 Cross-cutting requirements

**Feature Branch**: `docs/feature-X-01-cross-cutting` (requirements only; implementation branch created at build time)

**Created**: 2026-12-06

**Status**: Draft

**Input**: User description: "X-01 Cross-cutting requirements for FixMyCity: accessibility (US-24) and the 59 non-functional requirements of PRD v1.2 Section 13 (D-139). Owned acceptance criteria AC-24.1 to AC-24.6 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/X-01-cross-cutting/PRD.md) (readable companion, kept aligned with this spec; it quotes all 59 NFRs) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Use the application with assistive settings (Priority: P1)

*PRD US-24.* Every Must-have screen keeps working with 200% text, a screen reader, reduced motion,
reduced transparency, and without relying on colour.

**Why this priority**: Accessibility is a Must for every screen (G-5; Constitution principle 5).

**Independent Test**: On each Must-have screen, set 200% text, turn on the screen reader, enable
reduced motion and transparency, use a greyscale check; trigger an AI result, a status change and a
failed submission with the screen reader on.

**Acceptance Scenarios**:

1. **AC-24.1** — **Given** The device text size is set to 200%, **When** Each Must-have screen is opened, **Then** No essential content is clipped or overlapped, and every action can be reached
2. **AC-24.2** — **Given** A screen reader is on, **When** The user moves through a screen, **Then** Every control, meaningful icon, status and report photo has a spoken label, in the visual reading order
3. **AC-24.3** — **Given** A screen reader is on, **When** An AI result arrives or a status changes on screen, **Then** The change is announced without moving focus
4. **AC-24.4** — **Given** The device asks for reduced motion or reduced transparency, **When** Any screen is shown, **Then** Non-essential animation is removed, and translucent surfaces are replaced by solid ones
5. **AC-24.5** — **Given** Colours cannot be distinguished, **When** A status, warning or error is shown, **Then** It is identified by text or an icon with a label, not by colour alone
6. **AC-24.6** — **Given** A screen reader is on, **When** A submission fails, **Then** The error message is announced, says what happened and how to correct it, and Retry can be reached (NFR-A6, NFR-A8)

---

### User Story 2 - Meet the shared quality targets (Priority: P1)

*PRD Section 13.* Every feature meets the performance, reliability, connection, security, privacy,
usability, language and quality requirements that apply to it, measured under recorded conditions.

**Why this priority**: The MVP is complete only when all non-functional requirements are met, except
NFR-U4, NFR-U6 and NFR-U7 (PRD Section 7.2).

**Independent Test**: Run each requirement's own verification method from PRD Section 13 (for
example timed runs on the reference network, forced-failure tests, direct authorisation requests,
inspection of stored photos and network traffic, coverage report) and record the conditions.

**Acceptance Scenarios**: each non-functional requirement's "How it is verified" column in PRD
Section 13 (quoted in full in the feature PRD) is its acceptance test; criteria owned by other
features that verify an NFR are listed there.

---

### Edge Cases

- A connection slower than the reference network: NFR-P1 to NFR-P5 do not apply; NFR-P6, NFR-R4, NFR-C1 and NFR-C2 still hold (NFR-C3).
- A check that needs an unavailable physical device is listed as not verified (OQ-23, PRD Section 13.6).
- No uptime, recovery-time or backup target is set for the demonstration (PRD Section 13.2).
- Right-to-left layouts: focus order and announcements follow the mirrored reading order (NFR-A9).

## Requirements *(mandatory)*

### Functional Requirements

X-01 owns no functional requirement (D-139). It owns all 59 non-functional requirements of PRD v1.2
Section 13, quoted verbatim in the feature PRD:

- **Performance**: NFR-P1 to NFR-P8
- **Reliability**: NFR-R1 to NFR-R5
- **Weak or no connection**: NFR-C1 to NFR-C5
- **Information security**: NFR-S1 to NFR-S9
- **Privacy**: NFR-V1 to NFR-V9
- **Accessibility**: NFR-A1 to NFR-A13
- **Usability, languages and quality**: NFR-U1 to NFR-U7, NFR-L1, NFR-Q1, NFR-Q2 (NFR-U4 is Should, delivered with C-32)

### Key Entities

- None of its own; the privacy requirements govern the data of every feature (PRD Section 11.1).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All six owned acceptance criteria (AC-24.1 to AC-24.6) pass on every Must-have screen.
- **SC-002**: 100% of NFR-A1 to NFR-A13 that can be tested in the available environments pass on Must-have screens; the rest are listed (G-5).
- **SC-003**: Each of the 59 non-functional requirements has recorded evidence: passed, failed, or not verified with the reason.
- **SC-004**: Automated tests cover at least 80% of the testable business-logic code (NFR-Q1).

## Assumptions

- Nothing in PRD Section 13 has been measured yet; *Provisional* targets are confirmed by measurement before the MVP review.
- Test environments are the Android emulator and the iOS simulator; physical devices depend on OQ-23.
