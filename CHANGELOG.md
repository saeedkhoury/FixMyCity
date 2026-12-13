# Changelog

All notable changes to FixMyCity are documented here.
Format based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
Versioning will follow [Semantic Versioning](https://semver.org/) once releases begin.

## [Unreleased]

### Added
- Feature PRD PDFs (2026-12-10): a `PRD.pdf` next to each `PRD.md` in `docs/product/features/<ID>-<slug>/` (33 files, 148 pages), rendered from the approved and merged documents with section bookmarks and page numbers. The Markdown files remain the source; the PDFs are copies for reading and submission.
- Feature PRDs and specifications (2026-12-03 to 2026-12-09): one feature PRD, one spec-kit specification and one quality checklist for each of C-01 to C-32 and the cross-cutting X-01, each in its own pull request (#4 to #36); decisions D-140 to D-143; `tools/prd_check` gains an `inventory` command and a narrower cross-reference rule (13 tests). All documents were reviewed with claudex-loop by Codex and an independent Claude session in repeated rounds until both scored every document 100/100. PRD v1.2 is unchanged.
- Feature PRD groundwork (2026-12-03): pro-build brief `docs/company/00-brief.md` and `BUILD-STATE.md`; backend decision Firebase (Authentication, Firestore, Storage, Cloud Functions) in `docs/architecture/adr/0001-backend-firebase.md`, `ARCHITECTURE.md` and the decision register (D-135, replacing D-087); decisions D-136 to D-139 (feature PRDs, acceptance-criterion ownership, FR-07 owner, cross-cutting X-01); spec-kit initialised (`.specify/`) with constitution v1.0.0; features index and ownership table `docs/product/features/README.md` (76 FRs and 168 acceptance criteria each owned once). Nothing is created or configured in Firebase; PRD v1.2 is unchanged.
- High-fidelity mockups (2026-11-27): `docs/design/mockups/MK-01` to `MK-17` (SVG), one for each wireframe WF-01 to WF-17, with the same screen text in the Liquid Glass style of the team's concept image, and a gallery `docs/design/mockups/README.md` showing each mockup beside its wireframe. Where the concept image conflicts with the PRD (confidence value, translucent cards, navigation, status names), the PRD wins. PRD v1.2, its PDF and its wireframes are unchanged.
- PRD version 1.2 (2026-11-26): v1.1 content (approved by the team on 24 November; its source existed only as a PDF) restored into `docs/product/PRD.md`, plus a consistency pass after an independent review: AI priority suggestion tied to the Resident's consent at submission (FR-73, DP-15) with its own AI relay task (EXT-5); account-deletion outcome defined (FR-74, DP-14); FR-75 (self-service deletion, Should) and FR-76 (City Reports map, Should); FR-20 reports an unconfirmed submission; AC-19.1/19.2 narrowed; data model records AI decision times (DG-05); new acceptance criteria so every story has happy-path, error and edge cases (168 in total), US-21 split into US-21 (Resident) and US-30 (Operator), new US-29 (self-service deletion); submission deadline recorded as 00:00 on 28 November (OQ-02 resolved); DP-14, DP-15 and NFR-C3 confirmed by the team on 26 November. Wireframes WF-12 to WF-17 drawn, WF-07 (Hide from City Reports) and WF-10 (language switch) completed; all diagrams DG-01 to DG-05 as SVG in `docs/product/diagrams/`; submission PDF `docs/product/FixMyCity-PRD-v1.2.pdf` (66 pages, contents with page numbers, bookmarks, page footers).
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
- Stale wording corrected to PRD v1.2 (2026-12-03): no confidence value is shown (FR-25) in `CLAUDE.md`, `ARCHITECTURE.md` and `DESIGN-SYSTEM.md`; English, Arabic and Hebrew are a Must (C-28) in `CLAUDE.md`; the PRD assignment by Khalid Zoabi recorded in `CLAUDE.md` and `COURSE-REQUIREMENTS.md`; `CLAUDE.md` now records the Firebase decision and the feature-PRD workflow; `HANDOFF.md` updated after submission.
- `README.md` replaced the default Flutter boilerplate with a project README.
- `.gitignore` extended: ECC-managed `.claude/`, secrets and signing material, local Flutter
  tooling files, and test/build outputs.
- `.gitignore` also ignores the generated ECC/Codex `.agents/` directory (2026-11-12).
- `AGENTS.md` reduced to a pointer that directs Codex to the canonical `CLAUDE.md` (2026-11-12).

### Notes
- No application features, dependencies, or backend configuration have been added.
  The Flutter counter scaffold (`lib/main.dart`, `test/widget_test.dart`) is unchanged.
