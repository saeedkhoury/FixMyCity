<!--
Sync Impact Report
- Version change: template → 1.0.0 (first ratification)
- Principles added: I. The PRD Is the Source of Truth; II. Privacy by Design;
  III. Responsible AI; IV. Server-Side Security; V. Accessible and Right-to-Left Ready;
  VI. Test-First Quality Gates; VII. Simple Enough for Two Students
- Sections added: Technology Constraints; Development Workflow; Governance
- Templates: spec-template.md, plan-template.md, tasks-template.md, checklist-template.md read
  this file at runtime; no template change needed (✅)
- Deferred: AI provider and model (PRD OQ-05, OQ-06); libraries (OQ-07); Firebase region
  (ADR-0001); address lookup and map service (EXT-10, OQ-16)
-->

# FixMyCity Constitution

## Core Principles

### I. The PRD Is the Source of Truth

- `docs/product/PRD.md` (version 1.2, submitted) and `docs/product/DECISION-REGISTER.md` are the
  highest authority for what the product does. Every specification MUST cite the PRD identifiers
  it implements (C-, FR-, US-, AC-, NFR-, SCR-, WF-, EXT-, DP-, OQ-) and MUST NOT contradict them.
- Each functional requirement and acceptance criterion of the PRD belongs to exactly one feature
  specification; other features reference it, never restate it differently.
- Nothing is invented: no requirements, interviews, statistics, approvals, deadlines or results.
  Unknowns stay marked as open questions (PRD Section 15.2) or `NEEDS CLARIFICATION`.
- A gap or conflict found in the PRD is raised with the team and recorded in the decision register
  before any specification works around it.
- Rationale: the PRD was reviewed and submitted for the course; specifications that drift from it
  would make the implementation unassessable.

### II. Privacy by Design

- Collect the minimum. Camera, photo library, location and notification permissions are requested
  in context, and every feature works when a permission is refused (manual fallbacks).
- Embedded photo metadata, including location, MUST be removed from stored photos and from any
  photo sent for AI analysis (FR-31, D-094).
- Report photos are private: only the owner and Operators can view them, and they have no public
  address (NFR-S5, D-092). City Reports shows only category, status, date, street or area and
  description (FR-67, D-133).
- Retention and deletion follow FR-74 and DP-14.
- Rationale: citizens report problems near their homes; photos and positions are personal data.

### III. Responsible AI

- AI output is a suggestion the user confirms, edits or rejects; it never replaces a choice the
  user made (FR-26) and never blocks or delays submission (FR-27, FR-29).
- No confidence value or percentage is shown (FR-25).
- AI analysis happens only with the user's consent and while AI suggestions are on (FR-08, FR-23,
  DP-15); a manual path always exists.
- Every AI answer is untrusted: anything outside the permitted output of its task is discarded
  (NFR-S4).
- AI provider keys never ship in the application; all AI calls go through the server-side relay
  (EXT-5, NFR-S3, D-095).
- Duplicate detection warns and proposes; it never blocks, merges or links automatically.
- Rationale: the course is about AI-assisted apps; trust depends on the user staying in control.

### IV. Server-Side Security

- Every read and write is authorised where the data is held, against the signed-in account's role
  and ownership, not only hidden in the interface (FR-60, NFR-S1, NFR-S8).
- No user can change their own role; Operator accounts are provided only by the team (NFR-S2,
  D-088).
- A status change and its history entry succeed or fail together; history is append-only (FR-58,
  FR-59, D-089). Stale concurrent changes are refused (FR-50, D-090). One submission creates one
  report (FR-19, D-101).
- Secrets and service configuration files (`google-services.json`, `GoogleService-Info.plist`,
  service-account keys, `.env*`, keystores) are never committed.
- Rationale: the app handles personal reports from many residents in one shared queue.

### V. Accessible and Right-to-Left Ready

- Every screen meets NFR-A1 to NFR-A13: 4.5:1 text contrast, 48 by 48 logical-pixel touch targets,
  screen-reader labels, announcements without moving focus, no meaning by colour alone, and the
  system's Reduce Motion and Reduce Transparency settings respected.
- Every interface text exists in English, Arabic and Hebrew (FR-61); Arabic and Hebrew layouts are
  mirrored right-to-left (FR-62) using direction-aware layout, never hard-coded left or right.
  User text is shown as entered and is not translated (FR-63).
- Right-to-left layout and accessibility MUST be tested, not assumed.
- Rationale: residents of the demonstration city read Arabic, Hebrew and English.

### VI. Test-First Quality Gates

- Implementation follows test-driven development: a failing test first, then the minimal code,
  then refactoring.
- Each acceptance criterion of the PRD maps to at least one test before its feature is complete.
- Before work is called done: `dart format`, `flutter analyze` and `flutter test` pass; domain and
  data logic reach at least 80% coverage; security rules and functions are tested against the
  Firebase Local Emulator Suite.
- A check that needs hardware that is not available is reported as not verified, never claimed.
- Rationale: two students must be able to change the code safely in a short semester.

### VII. Simple Enough for Two Students

- Must features (PRD Section 7.2) are built and working end to end before any Should or Could
  feature starts.
- Keep it simple: no speculative abstractions, no enterprise infrastructure, small files (under
  800 lines), immutable state, feature-first organisation.
- Rationale: the project has two developers and one semester.

## Technology Constraints

- Application: Flutter and Dart for iOS and Android phones, portrait only (D-104, DP-11).
- Backend: Firebase — Authentication (email and password), Cloud Firestore, Cloud Storage and
  Cloud Functions — per `docs/architecture/adr/0001-backend-firebase.md` (D-135). The Blaze plan
  is created by the team; nothing is set up without their action.
- Data access, photo storage, authentication and AI sit behind interfaces with in-memory fakes so
  the interface and domain can be tested without Firebase.
- Still open and decided only through a new architecture decision record: AI provider and model
  (OQ-05, OQ-06), state-management and navigation libraries (OQ-07), address lookup and maps
  (EXT-10, OQ-16), Firebase region.
- Packages are added one at a time, each with a stated reason.
- Specifications stay technology-neutral; technology belongs in plans.

## Development Workflow

- Per feature: `/speckit-specify` → `/speckit-clarify` → `/speckit-checklist` (features with
  personal data, authentication or AI) → `/speckit-plan` → `/speckit-tasks` → `/speckit-analyze`
  → `/speckit-implement` ⇄ `/speckit-converge`. Plans and tasks start only after the technical
  plan stage is approved.
- Each feature has a readable PRD in `docs/product/features/C-NN-<slug>/PRD.md` and its
  specification in `specs/C-NN-<slug>/spec.md`. The specification governs implementation; the
  feature PRD is updated in the same change whenever the specification changes.
- Work happens on a branch per change, through pull requests to `main`; CI must pass. Nothing is
  committed, pushed or merged without the team's explicit approval.
- Each pull request is reviewed by Claude and independently by Codex; changes touching photos,
  location, authentication, networking or AI also get a security review.
- Significant AI assistance is logged in `docs/course/AI-USAGE-LOG.md`; `HANDOFF.md` and
  `CHANGELOG.md` are updated at the end of each session.

## Governance

- This constitution sits below PRD v1.2 and the decision register, and above specifications,
  plans and tasks. When they conflict, work stops and the team decides.
- Amendments are proposed in a pull request, approved by the team, recorded in the decision
  register, and versioned: MAJOR for removed or redefined principles, MINOR for new principles or
  sections, PATCH for wording.
- Every review checks compliance with this constitution; deviations are justified in writing.
- Runtime guidance for agents is in `CLAUDE.md`.

**Version**: 1.0.0 | **Ratified**: 2026-12-03 | **Last Amended**: 2026-12-03
