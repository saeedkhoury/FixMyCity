# Changelog

All notable changes to FixMyCity are documented here.
Format based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
Versioning will follow [Semantic Versioning](https://semver.org/) once releases begin.

## [Unreleased]

### Added
- PRD version 1.0 (2026-11-23): guest access and the public City Reports list (FR-65 to FR-72, US-25 to US-27, SCR-17, SCR-18), responsibility split, confirmed drafting proposals, review fixes; wireframes WF-10 and WF-11; WF-02, WF-03, WF-04, WF-05, WF-06 updated; submission PDF `docs/product/FixMyCity-PRD-v1.0.pdf` (62 pages).
- PRD work (2026-11-12): `docs/product/DECISION-REGISTER.md` (requirements decisions, Rounds
  A–G, baseline approval), `docs/product/PRD.md` rewritten as draft v0.9 in the lecturer's
  15-section structure, and nine greyscale wireframes in `docs/product/wireframes/`.
- Private GitHub repository `saeedkhoury/FixMyCity` (2026-11-16).
- Repository preparation (2026-11-12): GitHub Actions CI (`.github/workflows/flutter-ci.yml` —
  format check, analyze, unit/widget tests; no deployment; business-logic coverage gate prepared
  but disabled), pull request template, inactive CODEOWNERS template, and
  `docs/process/GIT-WORKFLOW.md`.
- Phase 0 documentation scaffold (2026-11-01): `CLAUDE.md`, `HANDOFF.md`, `CHANGELOG.md`,
  `README.md`, `docs/course/COURSE-REQUIREMENTS.md`, `docs/course/AI-USAGE-LOG.md`,
  `docs/product/PRD.md`, `docs/architecture/ARCHITECTURE.md`, `docs/design/DESIGN-SYSTEM.md`.
- ECC (Everything Claude Code) project install under `.claude/` (git-ignored, not versioned).

### Changed
- `README.md` replaced the default Flutter boilerplate with a project README.
- `.gitignore` extended: ECC-managed `.claude/`, secrets and signing material, local Flutter
  tooling files, and test/build outputs.
- `.gitignore` also ignores the generated ECC/Codex `.agents/` directory (2026-11-12).
- `AGENTS.md` reduced to a pointer that directs Codex to the canonical `CLAUDE.md` (2026-11-12).

### Notes
- No application features, dependencies, or backend configuration have been added.
  The Flutter counter scaffold (`lib/main.dart`, `test/widget_test.dart`) is unchanged.
