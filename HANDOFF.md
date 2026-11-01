# HANDOFF — FixMyCity

Last updated: 2026-11-01 · Phase 0 complete (documentation + git baseline). Awaiting team review
and professor approval before any feature work.

## Project status (exact)

| Area | Status |
|---|---|
| Course proposal approval (Dr. Adnan Agbaria) | **NOT CONFIRMED** |
| Phase 0 documentation | Nine files written (drafts), consistency-reviewed; **team review pending** |
| Application code | Unchanged default Flutter counter scaffold (`lib/main.dart`, `test/widget_test.dart`) |
| Dependencies | None added (`pubspec.yaml` unchanged) |
| Backend | **Undecided** (Firebase / Supabase documented as options only; nothing configured) |
| State management / AI provider | Undecided |
| Baseline checks | `flutter analyze`: no issues · `flutter test`: 1/1 passing (default scaffold test) |
| Git | Two local commits on `main` (see below). **Not pushed; no remote configured.** |
| ECC | Installed in `.claude/` (git-ignored) + user-level rules at `~/.claude/rules/ecc/` |

## Git baseline

| Commit | Message |
|---|---|
| `b999a06` | `chore: initialize Flutter project foundation` |
| next commit (see `git log`) | `docs: establish FixMyCity Phase 0 documentation` |

`.gitignore` excludes `.claude/` (ECC-managed), `.env*`, keystores/certificates,
`google-services.json`, `GoogleService-Info.plist`, `key.properties`, `local.properties`,
service-account JSON, coverage and build outputs. Never commit credentials or API keys.

## Not done (intentionally)
No features, no dependencies, no backend configuration, no deployment, no push.

## Open decisions
1. Professor's proposal approval and any requested changes.
2. Official course requirements: deliverables, rubric, AI requirement, deadlines, AI-usage policy, platforms.
3. Backend (Firebase vs Supabase vs other) and AI provider/model + budget.
4. State management package.
5. License.
6. Git remote (GitHub or other) and whether the course requires a specific submission mechanism.

## Next steps
1. Team reads all nine docs; correct anything wrong; fill TODO/Unconfirmed from the syllabus.
2. Get and record proposal approval (update `COURSE-REQUIREMENTS.md` and the PRD status).
3. Set the git author identity deliberately for both team members (current local config is a single user).
4. **Next ECC milestone — Phase 1 plan (`/plan`), after approval:**
   - replace the counter scaffold; move the default test accordingly;
   - add `flutter_localizations` + `intl` + ARB files (en/ar/he) with RTL tests;
   - choose state management; set up `test/unit`, `test/widget`, `integration_test/`;
   - define repository interfaces with in-memory fakes (no backend needed yet);
   - build design-system tokens (Liquid Glass with Reduce Motion/Transparency fallbacks);
   - first vertical slice via TDD: create a report (photo + GPS + category) locally.
5. Decide the backend using the criteria in `ARCHITECTURE.md`; record it in the decision log.

## Notes for the next session
- Follow the workflow in `CLAUDE.md`: plan → test → implement → review → verify → remember → improve.
- Append to `docs/course/AI-USAGE-LOG.md` and `CHANGELOG.md` when work is done.
- The default `test/widget_test.dart` breaks once `main.dart` is replaced — handle it in the first implementation step.
