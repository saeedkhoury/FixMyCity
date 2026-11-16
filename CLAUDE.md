# CLAUDE.md — FixMyCity

Guidance for Claude Code (and humans) working in this repository.

## Project

FixMyCity is a Flutter/Dart mobile app built by two Software Engineering students for
Dr. Adnan Agbaria's *Developing Smart Mobile Apps with AI* course. Citizens report
municipal problems with a photo and GPS location, receive AI-assisted classification and
description, see possible duplicate reports, and track report status. A **simulated**
municipal operator interface lets reports be reviewed and updated.

- Course proposal approval: **NOT YET CONFIRMED** (see `docs/course/COURSE-REQUIREMENTS.md`).
- Current phase: **Phase 0 — documentation only.** No features, no new dependencies,
  no backend. See `HANDOFF.md` for exact status and next steps.

## Document map

| Doc | Purpose |
|---|---|
| `HANDOFF.md` | Current status, open decisions, next steps. **Update at the end of every session.** |
| `CHANGELOG.md` | User-visible and structural changes (Keep a Changelog). |
| `docs/course/COURSE-REQUIREMENTS.md` | Verified course facts; everything else is `TODO/Unconfirmed`. |
| `docs/course/AI-USAGE-LOG.md` | Log of AI tool use for the course. Append every significant AI-assisted change. |
| `docs/product/PRD.md` | Draft product requirements and scope (MVP / should / stretch). |
| `docs/architecture/ARCHITECTURE.md` | Layering, state, AI boundary, backend options (undecided). |
| `docs/design/DESIGN-SYSTEM.md` | Liquid Glass direction, motion, accessibility, RTL. |
| `docs/process/GIT-WORKFLOW.md` | Two-person Git/GitHub workflow, CI, review rules. |

`AGENTS.md` is only a pointer to this file for Codex; keep all instructions here.

## Commands

```bash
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
- **Backend undecided**: Firebase and Supabase are options only. Do not select, configure, or add either without an explicit decision recorded in `ARCHITECTURE.md`.
- **Secrets**: never commit API keys, tokens, `google-services.json`, `GoogleService-Info.plist`, `.env*`, or keystores. AI provider keys must never ship inside the app binary — use a thin backend/proxy.
- **Privacy**: collect the minimum; request camera/location permission in context; strip EXIF/GPS from stored photos unless the user consents.
- **Responsible AI**: AI output is a *suggestion* the user confirms or edits; show confidence; always provide a manual fallback; duplicate detection warns but never blocks or merges automatically.
- **Simulated operator**: no real municipal system integration.
- **Localization**: build localization-ready (English, Arabic, Hebrew + RTL) from the start; full ar/he translations are a Should-have (PRD S3); RTL must be tested. Use `EdgeInsetsDirectional`/`AlignmentDirectional`, never hardcode left/right.
- **Accessibility**: 4.5:1 contrast, 48dp targets, screen-reader labels, Reduce Motion and Reduce Transparency respected.
- **Git**: do not commit or push without explicit approval. Never commit `.claude/` or `.agents/` (ECC-managed, git-ignored), credentials, or secrets. Follow `docs/process/GIT-WORKFLOW.md`.
- **AI disclosure**: log significant AI assistance in `docs/course/AI-USAGE-LOG.md`.
