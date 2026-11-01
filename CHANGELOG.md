# Changelog

All notable changes to FixMyCity are documented here.
Format based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
Versioning will follow [Semantic Versioning](https://semver.org/) once releases begin.

## [Unreleased]

### Added
- Phase 0 documentation scaffold (2026-11-01): `CLAUDE.md`, `HANDOFF.md`, `CHANGELOG.md`,
  `README.md`, `docs/course/COURSE-REQUIREMENTS.md`, `docs/course/AI-USAGE-LOG.md`,
  `docs/product/PRD.md`, `docs/architecture/ARCHITECTURE.md`, `docs/design/DESIGN-SYSTEM.md`.
- ECC (Everything Claude Code) project install under `.claude/` (git-ignored, not versioned).

### Changed
- `README.md` replaced the default Flutter boilerplate with a project README.
- `.gitignore` extended: ECC-managed `.claude/`, secrets and signing material, local Flutter
  tooling files, and test/build outputs.

### Notes
- No application features, dependencies, or backend configuration have been added.
  The Flutter counter scaffold (`lib/main.dart`, `test/widget_test.dart`) is unchanged.
