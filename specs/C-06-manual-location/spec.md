# Feature Specification: C-06 Manual location

**Feature Branch**: `docs/feature-C-06-manual-location` (requirements); implemented on `feat/mvp-demo`, pull request #38 (Sprint 01)

**Created**: 2026-12-06

**Status**: Implemented in the Sprint 01 MVP (see the feature PRD, section "Implementation (Sprint 01)")

**Responsible student**: Fdl Abo Shaheen

**Input**: User description: "C-06 Manual location for FixMyCity — type the location when location access is refused, unavailable or wrong. Source of truth: PRD v1.2 FR-15 and the owned acceptance criteria AC-06.3, AC-07.1, AC-07.3 and AC-07.4 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-06-manual-location/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Report without sharing my position (Priority: P1)

*PRD US-07 (C-06 part).* A Resident who refused location access types the location with guidance
and submits the report.

**Why this priority**: Refusing location must never prevent a report (PRD Section 12).

**Independent Test**: Refuse location access, open New Report, type a location and a street or
area, and submit.

**Acceptance Scenarios**:

1. **AC-07.1** — **Given** The Resident has refused location access, **When** They open New Report, **Then** Manual entry is offered with guidance; the report can be submitted with a typed location and a street or area (FR-17)

---

### User Story 2 - Correct a wrong position with text (Priority: P1)

*PRD US-07 (C-06 part).* A Resident who judges the detected position wrong types the location; the
text is stored and shown as text, and Operators see no coordinates for a typed-only report.

**Why this priority**: PRD Section 3.1 names reports whose location is unclear as a problem for
municipal staff; typed text must never be presented as coordinates or a verified address (FR-15).

**Independent Test**: With a detected position, choose Enter manually and type a location; submit a
typed-only report and open it as an Operator.

**Acceptance Scenarios**:

1. **AC-07.3** — **Given** A position was obtained but the Resident judges it wrong, **When** They choose Enter manually and type a location, **Then** The typed text is saved with the report and shown as typed text, not as coordinates
2. **AC-07.4** — **Given** A report was submitted with a typed location only, **When** An Operator opens it, **Then** The location text is shown and no coordinates are shown

---

### User Story 3 - Refuse an empty location (Priority: P2)

*PRD US-06 (C-06 part).* Text that is empty or only spaces is refused with guidance.

**Why this priority**: Keeps every report's location meaningful (G-2).

**Independent Test**: Type only spaces on Set Location and confirm.

**Acceptance Scenarios**:

1. **AC-06.3** — **Given** The Resident typed only spaces as the location, **When** They confirm the location, **Then** The location is refused; the guidance on what to enter is shown

---

### Edge Cases

- No position within 10 seconds: manual entry is offered (AC-07.2, owned by C-05).
- A typed-only location leaves the street or area for the Resident to enter; leaving it empty refuses submission (FR-68; AC-26.4, owned by C-13).
- A typed-only report gets no duplicate suggestions (AC-21.2, owned by C-12, Should).
- A location typed in Arabic or Hebrew, or mixing directions, is shown as typed (FR-63, owned by C-28).
- Typed text is never converted into coordinates or shown as a verified address (FR-15).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.2 (owned by C-06).

- **FR-15**: The Resident can type the location, in addition to or instead of the detected position, without granting location access. The screen shows guidance to enter a street, an address, a landmark or a named public place. Text that is empty or contains only spaces is refused. Typed text is stored and displayed as text, and is never presented as coordinates or as a verified address.

**Referenced, owned by other features**: FR-14 (C-05), FR-17 (C-03), FR-68 (C-13), FR-44 (C-17), FR-21 (C-07, Should), FR-61 to FR-64 (C-28).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-P4, NFR-S8, NFR-V3, NFR-V8, NFR-A5, NFR-A8, NFR-A10, NFR-A11.

### Key Entities

- **Report**: location text and location source; no coordinates when the location was only typed (PRD Section 11.1).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All four owned acceptance criteria (AC-06.3, AC-07.1, AC-07.3, AC-07.4) pass.
- **SC-002**: 100% of Residents who refused location access in test runs can submit a report with a typed location (AC-07.1).
- **SC-003**: 0% of typed-only reports show coordinates to an Operator (AC-07.4).

## Assumptions

- Set Location (SCR-08) holds the text field and guidance; the map pin on the same screen is Should-have (C-07).
- No forward address lookup is made for a report's typed location in PRD v1.2.
