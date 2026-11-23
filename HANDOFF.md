# HANDOFF — FixMyCity

Last updated: 2026-11-23 · PRD version 1.0 written and the submission PDF produced
(`docs/product/FixMyCity-PRD-v1.0.pdf`). Not yet committed. Waiting for both students to read it.
No feature work until the proposal is approved and the PRD is finalised.

## Project status (exact)

| Area | Status |
|---|---|
| Course proposal approval (Dr. Adnan Agbaria) | **NOT CONFIRMED** (pending) |
| PRD assignment (Khalid Zoabi) | Due 28 November 2026 (time not confirmed); internal target 26 November |
| PRD | `docs/product/PRD.md` **v1.0**: 15 sections, FR-01 to FR-72, US-01 to US-27, WF-01 to WF-11; guest access and public City Reports added; review findings applied. PDF: 62 pages, checked page by page |
| Decision register | `docs/product/DECISION-REGISTER.md`: Rounds A–G recorded; baseline approved with corrections on 2026-11-12 |
| Wireframes | Nine greyscale SVGs in `docs/product/wireframes/` (WF-01 to WF-09) |
| Application code | Unchanged default Flutter counter scaffold (`lib/main.dart`, `test/widget_test.dart`) |
| Dependencies | None added (`pubspec.yaml` unchanged) |
| Backend / AI provider / state management | **Undecided** (PRD OQ-04 to OQ-07); nothing configured |
| Local checks (2026-11-12) | `dart format`: no changes · `flutter analyze`: no issues · `flutter test`: 1/1 passing |
| Git / GitHub | Private repository `saeedkhoury/FixMyCity`, branch `main`, remote `origin`. No branch protection |
| CI | `.github/workflows/flutter-ci.yml` runs on push and PR to `main`; coverage gate present but disabled |
| ECC | `.claude/` and `.agents/` are local installs, git-ignored |

## Open decisions

1. Submission time on 28 November (PRD OQ-02).
2. Daily AI limit per account: the number (NFR-S9, OQ-24).
3. Professor's proposal approval; lecturer clarifications (interviews, course dates,
   technology restrictions): PRD OQ-19 to OQ-22.
4. Backend, AI provider/model and budget, libraries (PRD OQ-04 to OQ-07).
5. Both students' GitHub usernames for CODEOWNERS (template still inactive).
6. App identifier: still `com.example.fixmycity`; must change before any backend/store setup.

## Next steps

1. Both students read the PDF; commit and push once approved.
2. Submit the PDF on Moodle (team action) by 28 November.
3. Prepare a Hebrew exam-preparation sheet for the PRD (offered, not started).
4. After team approval: generate and check the submission PDF; submit through Moodle (team action).
5. Add Fadel Abu Shaen as a collaborator on GitHub.
6. Known stale content to fix at the next documentation pass: `CLAUDE.md`, `ARCHITECTURE.md`
   and the course docs still say "show confidence", call ar/he translations Should-have, and
   name only Dr. Agbaria (the PRD assignment is by Khalid Zoabi).

## Notes for the next session

- Follow the workflow in `CLAUDE.md`: plan → test → implement → review → verify → remember → improve.
- `docs/product/DECISION-REGISTER.md` is the source of truth for the PRD; its "Baseline approval" section overrides earlier PROPOSED answers.
- Append to `docs/course/AI-USAGE-LOG.md` and `CHANGELOG.md` when work is done.
- The default `test/widget_test.dart` breaks once `main.dart` is replaced; handle it in the first implementation step.
- Reinstalling ECC for Codex may regenerate `AGENTS.md`; restore the pointer version if so.
- An ECC GateGuard hook requires stating facts before the first Bash command and the first edit of each file.
