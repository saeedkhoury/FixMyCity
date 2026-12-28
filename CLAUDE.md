# CLAUDE.md — FixMyCity

Guidance for Claude Code (and humans) working in this repository.

## Project

FixMyCity is a Flutter/Dart mobile app built by two Software Engineering students for
Dr. Adnan Agbaria's *Developing Smart Mobile Apps with AI* course (the PRD assignment is by
Khalid Zoabi). Citizens report
municipal problems with a photo and GPS location, receive AI-assisted classification and
description, see possible duplicate reports, and track report status. A **simulated**
municipal operator interface lets reports be reviewed and updated.

- Course proposal approval: **NOT YET CONFIRMED** (see `docs/course/COURSE-REQUIREMENTS.md`).
- PRD v1.2 and Sprint 01 are submitted on Moodle. The MVP (resident app, municipal CRM and a local
  demo server) is in `main`: in-memory data, simulated sign-in and simulated AI. Firebase is chosen
  but not set up; the AI provider is not chosen. See `HANDOFF.md` and `BUILD-STATE.md` for exact
  status and next steps.

## Document map

| Doc | Purpose |
|---|---|
| `HANDOFF.md` | Current status, open decisions, next steps. **Update at the end of every session.** |
| `CHANGELOG.md` | User-visible and structural changes (Keep a Changelog). |
| `docs/course/COURSE-REQUIREMENTS.md` | Verified course facts; everything else is `TODO/Unconfirmed`. |
| `docs/course/AI-USAGE-LOG.md` | Log of AI tool use for the course. Append every significant AI-assisted change. |
| `BUILD-STATE.md` | pro-build stage, gates, decisions, backlog, services. |
| `docs/product/PRD.md` | PRD v1.2 (submitted): the source of truth for requirements. |
| `docs/product/DECISION-REGISTER.md` | Every product and architecture decision (D-, DP-). |
| `docs/product/features/` | One feature PRD per feature (C-01 to C-35, X-01) and the ownership index. |
| `specs/` | One spec-kit specification per feature; governs implementation. |
| `.specify/memory/constitution.md` | spec-kit constitution (principles every spec, plan and task must follow). |
| `docs/architecture/ARCHITECTURE.md` | Layering, state, AI boundary, backend (Firebase, ADR-0001). |
| `docs/architecture/adr/` | Architecture decision records. |
| `docs/design/DESIGN-SYSTEM.md` | Liquid Glass direction, motion, accessibility, RTL. |
| `docs/process/GIT-WORKFLOW.md` | Two-person Git/GitHub workflow, CI, review rules. |

`AGENTS.md` is only a pointer to this file for Codex; keep all instructions here.

## Commands

```bash
flutter --version               # must be 3.47.9, as in CI
flutter pub get                 # install dependencies
flutter run                     # run on a connected device/emulator
dart format .                   # format
flutter analyze                 # static analysis (flutter_lints)
flutter test                    # unit + widget tests
flutter test --coverage         # coverage -> coverage/lcov.info
```

Integration tests (`integration_test/`) are planned, not yet set up.

## Workflow (ECC)

Every change follows: **plan → test → implement → review → verify → remember → improve.**

1. **Plan** — `/plan` (planner agent). Trace the change to a PRD item. Confirm scope.
2. **Test first** — `tdd-guide` / `tdd-workflow`: write a failing test (RED), then minimal code (GREEN), then refactor.
3. **Implement** — follow `dart-flutter-patterns` and the Dart rules below.
4. **Review** — `flutter-reviewer` / `code-reviewer`; add `security-reviewer` for anything touching photos, GPS, auth, networking, or AI calls.
5. **Verify** — `verification-loop`: `dart format`, `flutter analyze`, `flutter test` must pass before claiming done.
6. **Remember** — update `HANDOFF.md`, `CHANGELOG.md`, and `docs/course/AI-USAGE-LOG.md`.
7. **Improve** — short retrospective each week; fold lessons into these docs.

## Rules

ECC rules are installed at `~/.claude/rules/ecc/` (`common/` and `dart/`) and apply to this
project; they are referenced, not copied. Key points: immutability, small files (<800 lines),
no hardcoded secrets, 80% test coverage target, conventional commits
(`feat|fix|refactor|docs|test|chore|perf|ci: description`).

## Project guardrails

- **Scope**: keep it realistic for two students and ~13 weeks. Prefer the MVP in the PRD.
- **No invention**: never invent academic requirements, grading criteria, or deadlines. Unknowns stay `TODO/Unconfirmed`.
- **Backend**: Firebase (Authentication, Firestore, Storage, Cloud Functions), decided 2026-12-03 in `docs/architecture/adr/0001-backend-firebase.md` (D-135). The team creates the Firebase project and Blaze billing themselves; do not create, configure or bill anything, and add Firebase packages only in an approved implementation step. The AI provider, libraries and maps stay undecided until a new ADR.
- **Feature PRDs and specs**: PRD v1.2 and the decision register win; the spec in `specs/C-NN-*/spec.md` governs implementation and the feature PRD in `docs/product/features/` is updated in the same change. Each feature goes to its own pull request after Saeed approves it, reviewed by Fdl Abo Shaheen.
- **Secrets**: never commit API keys, tokens, `google-services.json`, `GoogleService-Info.plist`, `.env*`, or keystores. AI provider keys must never ship inside the app binary — use a thin backend/proxy.
- **Privacy**: collect the minimum; request camera/location permission in context; strip EXIF/GPS from stored photos unless the user consents.
- **Responsible AI**: AI output is a *suggestion* the user confirms or edits; no confidence value or percentage is shown (PRD FR-25); always provide a manual fallback; duplicate detection warns but never blocks or merges automatically.
- **Simulated operator**: no real municipal system integration.
- **Localization**: build localization-ready (English, Arabic, Hebrew + RTL) from the start; full English, Arabic and Hebrew translations are a Must (PRD C-28, FR-61 to FR-64); RTL must be tested. Use `EdgeInsetsDirectional`/`AlignmentDirectional`, never hardcode left/right.
- **Accessibility**: 4.5:1 contrast, 48dp targets, screen-reader labels, Reduce Motion and Reduce Transparency respected.
- **Git**: do not commit or push without explicit approval. Never commit `.claude/` or `.agents/` (ECC-managed, git-ignored), credentials, or secrets. Follow `docs/process/GIT-WORKFLOW.md`.
- **AI disclosure**: log significant AI assistance in `docs/course/AI-USAGE-LOG.md`.
