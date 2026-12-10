# Feature Specification: C-27 AI-suggested priority

**Feature Branch**: `docs/feature-C-27-ai-priority` (requirements only; implementation branch created at build time)

**Created**: 2026-12-07

**Status**: Draft

**Input**: User description: "C-27 AI-suggested priority for Operators, for FixMyCity (Should). Source of truth: PRD v1.2 FR-73 and the owned acceptance criteria AC-28.1 to AC-28.8 (D-137)."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-27-ai-priority/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - See an AI-suggested priority (Priority: P1)

*PRD US-28.* After a consenting Resident's report is stored, Operators see an AI-suggested priority
apart from their own; consent is checked again before the photo is sent; Residents and Guests never
receive it.

**Why this priority**: It is the whole of C-27.

**Independent Test**: Submit with AI on and the explanation accepted, stub High, and open as an
Operator; leave it unset; stub failure; request as a Resident and as a Guest; submit with AI off;
replace the first photo; switch AI off after submitting; change the explanation version before
sending.

**Acceptance Scenarios**:

1. **AC-28.1** — **Given** A report was submitted by a Resident with AI suggestions on and the current AI explanation accepted, and its analysis returned High, **When** The Operator opens the report, **Then** "AI Suggested priority: High" is shown, separate from the report's own priority, which is still unset
2. **AC-28.2** — **Given** The suggestion is shown, **When** The Operator takes no action, **Then** The priority stays unset and the status is unchanged
3. **AC-28.3** — **Given** The analysis fails, times out or returns another value, **When** The Operator opens the report, **Then** No suggestion is shown, nothing else changes, and the Operator can set a priority as usual once the report is In Review (FR-54)
4. **AC-28.4** — **Given** A Resident or a Guest requests the report or City Reports, by any means, **When** The data is returned, **Then** It contains no AI-suggested priority (FR-60, FR-67)
5. **AC-28.5** — **Given** A report was submitted while its owner had AI suggestions off, or had not accepted the current AI explanation, **When** The report is stored and an Operator opens it, **Then** No priority analysis request is made and no suggestion is shown; switching AI suggestions on later does not start one for this report
6. **AC-28.6** — **Given** A Submitted report has a priority suggestion for photo A, **When** The owner replaces photo A with photo B (FR-39), and the result for A arrives afterwards, **Then** The suggestion for A is cleared, the late result is discarded, and only a result for photo B can be shown
7. **AC-28.7** — **Given** A report was submitted with AI suggestions on, and its owner then switched them off, **When** The owner replaces the first photo while the report is Submitted (FR-39), **Then** No priority analysis starts, and no suggestion is shown
8. **AC-28.8** — **Given** A report was submitted with AI suggestions on and the AI explanation accepted; before its priority analysis is sent, the explanation wording changes and the owner has not accepted the new version, **When** The data service is about to send the photo, **Then** No photo is sent, no suggestion is shown, and no analysis of that photo starts later (FR-73, NFR-V4)

---

### Edge Cases

- Only Low, Medium or High is accepted from the AI; anything else is discarded (NFR-S4, EXT-5).
- At most one priority analysis per first photo (EXT-5); it counts against the owner's daily limit (NFR-S9).
- With C-27 built, the AI explanation also names this use (FR-23 (2), owned by C-24).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8.5 (owned by C-27).

- **FR-73**: An Operator sees, on a report, a priority of Low, Medium or High suggested by AI from the report's first photo, labelled "AI Suggested priority".<br>(1) *When it runs.* Once, automatically, after the report is stored, and only if, at submission, its owner had AI suggestions on and had accepted the current AI explanation (FR-23); this is recorded with the report.<br>(2) *Consent checked again.* Immediately before the photo is sent, AI suggestions must still be on and the AI explanation in force must have been accepted; otherwise the photo is not sent, no suggestion is shown, and no analysis of that photo starts later.<br>(3) *Photo replaced.* If the first photo is replaced or removed while the report is Submitted (FR-39), the suggestion is cleared, a result that arrives later for the earlier photo is discarded, and one analysis of the new first photo starts under the same conditions.<br>(4) *Who sees it.* Only Operators; never Residents, Guests or City Reports. It is not the report's priority, which stays as the Operator set it (FR-54), unset by default, and it never changes a status.<br>(5) *Failure and limits.* If the analysis fails, takes more than 10 seconds or returns anything other than the three values, no suggestion is shown. The input limits of FR-31 apply; it does not count toward the two category analyses of FR-28.

**Referenced, owned by other features**: FR-54 (C-21), FR-08, FR-23, FR-31 (C-24), FR-39 (C-09), FR-60 (C-29), FR-67 (C-13).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-V1, NFR-V2, NFR-V4, NFR-V5, NFR-V8, NFR-S1, NFR-S3, NFR-S4, NFR-S6, NFR-S9, NFR-A5, NFR-A7.

### Key Entities

- **Report**: whether a priority analysis is allowed (recorded at submission) and the AI-suggested priority with its time; Operators only (PRD Section 11.1).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All eight owned acceptance criteria pass.
- **SC-002**: 0 photos are sent for a priority analysis without both consent checks passing (DP-15, NFR-V4).
- **SC-003**: 0% of Resident or Guest data contains the AI-suggested priority (AC-28.4).

## Assumptions

- No accuracy target is set in this version (Section 11.4); evaluation is open (OQ-26).
- The AI relay and service are those of C-24 (OQ-05).
