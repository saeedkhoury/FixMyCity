# ADR-0001: Firebase as the backend platform

- **Status:** Accepted (2026-12-03)
- **Decided by:** the team (Saeed Khoury, for the team, in the Kickoff of the feature-PRD work)
- **Register entry:** D-135 in `docs/product/DECISION-REGISTER.md` (replaces D-087 "not selected")
- **Answers:** PRD OQ-04 for accounts, data storage and photo storage (EXT-1, EXT-3, EXT-4).
  The address lookup (EXT-10) stays open.

## Context

PRD v1.2 is technology-neutral and left the backend open (OQ-04, D-087). Firebase and Supabase
were both candidates (`ARCHITECTURE.md` §4). The criteria recorded in D-087 were: relational data
and audit-history needs; secure authentication and authorisation; private photo storage;
server-side AI integration; free-tier limits and billing; privacy and retention; Flutter
integration; testing and maintainability; costs; suitability for a two-person student team;
course restrictions.

## Decision

The backend is **Firebase**, using four services:

| Service | Used for | PRD links |
|---|---|---|
| Firebase Authentication (email and password) | Resident and Operator accounts, sign-in, sign-out, password reset, session end | FR-01 to FR-05, FR-72, EXT-1 |
| Cloud Firestore | Users and profiles, reports, history entries, public report summaries | FR-18, FR-19, FR-58 to FR-60, FR-67, EXT-3, DG-05 |
| Cloud Storage for Firebase | Private report photos (one to three per report) | FR-09, FR-31, D-092, EXT-4 |
| Cloud Functions for Firebase | The AI relay (keys never in the app), status changes with their history entry, role assignment, account deletion and retention jobs | FR-23 to FR-33, FR-46 to FR-50, FR-73, FR-74, D-088, D-089, D-095, EXT-5 |

**Plan:** Cloud Functions and new Cloud Storage buckets need Firebase's pay-as-you-go **Blaze**
plan, which needs a billing account (verify the current terms when setting up). The team creates
the Firebase project and the billing account themselves at the setup stage, with a low budget
alert. Nothing is created, configured or billed by this decision.

## Constraints this decision must respect (from the PRD and the register)

- **Server-side authorisation (FR-60, D-088, NFR-S8):** Firestore and Storage security rules plus
  Cloud Functions enforce role and ownership on every read and write. The Operator role is set only
  by a trusted server-side process (for example a custom claim set by an administrator script),
  never by the client.
- **Status change and history together (D-089, FR-58, FR-59):** a status change and its history
  entry are written in one transaction by a Cloud Function; history entries cannot be edited or
  deleted by any client.
- **Concurrency (FR-50, D-090):** the status change is refused when the report changed after the
  Operator opened it (for example by comparing an update time or version inside the transaction).
- **One report per submission (FR-19, D-101):** the client generates the report identifier, so a
  retry writes the same document.
- **Private photos (D-092, D-094):** photos are read only through authorised requests; public
  download-token addresses are not used. Embedded metadata is removed before upload and before AI
  analysis.
- **Public list (FR-67, D-133):** City Reports reads only the public fields (category, status,
  date, street or area, description), never photos, exact location, names or history.
- **No secrets in the repository (CLAUDE.md):** `google-services.json`, `GoogleService-Info.plist`,
  service-account keys and AI keys are never committed. AI keys live only in Cloud Functions'
  secret storage.
- **Tests without the cloud:** the Firebase Local Emulator Suite is used for rules and function
  tests, so development and CI need no live project.

## Consequences

- **Positive:** mature Flutter SDKs; one provider for accounts, data, photos and server code;
  local emulators; offline cache available for later (C-30).
- **Negative:** vendor lock-in; Firestore is a document database, so history and duplicate links
  need careful modelling; security rules have a learning curve; Blaze needs a billing account;
  the Firestore database location cannot be changed after creation.
- **Still open:** the region (choose the nearest supported region at setup; record it here);
  the AI provider and budget (OQ-05, OQ-06); libraries (OQ-07); the address lookup and map
  service (EXT-10, OQ-16); the concrete schema and rules (technical plan, stage 2).
- **Not changed:** PRD v1.2 (submitted) stays technology-neutral; its functional requirements are
  unchanged. Firebase appears only in the architecture, the decision register, the spec-kit
  constitution and later technical plans.

## Alternatives considered

- **Supabase:** SQL and row-level security suit the history and relations, but offline support is
  do-it-yourself and the team chose Firebase.
- **Custom backend:** too much to build and run for two students in one semester.
