# Git Workflow — Two-Person Team

How the two FixMyCity developers collaborate. Keep it lightweight; change it by PR when it
stops working for you.

## Status

| Item | Status |
|---|---|
| GitHub remote | **Not created yet** |
| Required submission mechanism (GitHub Classroom, ZIP, other) | **TODO/Unconfirmed** — check the syllabus or ask Dr. Adnan Agbaria before creating a remote |
| CI workflow | Prepared in `.github/workflows/flutter-ci.yml`; runs once the repo is on GitHub |
| CODEOWNERS | Template only (inactive) until real usernames are added |

If the course requires GitHub Classroom, use the repository it creates instead of a personal
one; the rest of this document still applies.

## One-time setup (after the submission mechanism is confirmed)

1. Create a **private** repository and add the teammate as a collaborator with write access.
2. Each student sets their own identity in this repo (prefer the GitHub no-reply email so
   personal addresses are not published in commit history):
   ```bash
   git config user.name  "Your Name"
   git config user.email "<id>+<username>@users.noreply.github.com"
   ```
3. Protect `main` (Settings → Branches / Rulesets):
   - require a pull request and **1 approval** (from the other student);
   - require the `Flutter CI` check to pass and the branch to be up to date;
   - block force-pushes and deletion; allow **squash merge** only.
4. Enable secret scanning and push protection (Settings → Code security), if available for the repo.
5. Activate `.github/CODEOWNERS` by filling in the two real usernames.
6. Each student installs ECC locally; `.claude/` and `.agents/` are git-ignored and never committed.

## Daily flow

1. Update `main`: `git switch main && git pull --ff-only`
2. Branch from `main`: `git switch -c feat/m1-create-report`
3. Work test-first in small commits (see `CLAUDE.md` workflow).
4. Before pushing, run: `dart format .` · `flutter analyze` · `flutter test`
5. Push and open a PR; fill in the PR template.
6. The **other** student reviews. Address comments with new commits (no force-push after review starts).
7. Squash-merge when CI is green and approved; delete the branch.

## Branches and commits

- Branch names: `feat/…`, `fix/…`, `docs/…`, `test/…`, `refactor/…`, `chore/…`, `ci/…`;
  include the PRD ID when there is one (`feat/s1-ai-category-suggestion`).
- Keep branches short-lived (ideally ≤ 2 days); rebase or merge `main` in daily.
- Conventional commits: `<type>: <description>` (types: feat, fix, refactor, docs, test, chore, perf, ci).
  The PR title becomes the squash-commit message, so it must follow the same format.

## Splitting work

- Work in **vertical slices** tied to PRD items (M1–M5, S1–S4) so you rarely edit the same files.
- Track work as GitHub Issues on a simple board (To do / In progress / Review / Done).
  Milestones follow the course schedule once it is confirmed.
- Pair on cross-cutting foundations (localization setup, design tokens, repository interfaces).

## Conflict hotspots

| File(s) | Rule |
|---|---|
| `pubspec.yaml`, `pubspec.lock` | Only one dependency change in flight at a time, in its own PR, agreed in advance |
| `lib/l10n/*.arb` (planned) | Add keys in the same PR as the UI that uses them; keep keys sorted |
| `HANDOFF.md`, `CHANGELOG.md` | Update at the end of a PR, not mid-branch |

## Reviews

- Every PR is reviewed by the other student — including documentation.
- Extra care (and `security-reviewer` when using ECC) for anything touching photos, GPS,
  authentication, networking, AI calls, or `.github/`.
- AI-assisted changes get a row in `docs/course/AI-USAGE-LOG.md` in the same PR.

## CI

`.github/workflows/flutter-ci.yml` runs on every PR and push to `main`: formatting check,
`flutter analyze`, `flutter test`. It never deploys.

**Coverage gate (future):** a disabled step in the workflow enforces 80% line coverage on
`domain/` and `data/` code. Enable it only after meaningful business-logic tests exist (for
example after the first vertical slice), and record the date in `CHANGELOG.md`. Until then,
no coverage figures are reported.

## Never commit

API keys or tokens, `.env*`, keystores and certificates, `key.properties`, `local.properties`,
`google-services.json`, `GoogleService-Info.plist`, service-account JSON, `.claude/`, `.agents/`,
`build/`, `coverage/`. If a secret is committed, **rotate it immediately** — removing it from
history is not enough.

## Fixing mistakes

- Undo a merged change with `git revert` in a new PR; do not rewrite `main`'s history.
- Never force-push to `main`.
