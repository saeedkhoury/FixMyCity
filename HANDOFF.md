# HANDOFF — FixMyCity

Last updated: 2026-12-03 · PRD v1.2 submitted on Moodle (confirmed by Saeed) and merged into `main`
([PR #1](https://github.com/saeedkhoury/FixMyCity/pull/1), approved by Fdl, 27 November). Next course
step started: one feature PRD and one spec-kit specification per feature (pro-build, stage 1). Backend
decided: Firebase (ADR-0001). Pro-build state: [`BUILD-STATE.md`](BUILD-STATE.md).

## Project status (exact)

| Area | Status |
|---|---|
| Course proposal approval (Dr. Adnan Agbaria) | **NOT CONFIRMED** (pending; nothing received as of 2026-12-03) |
| PRD assignment (Khalid Zoabi) | PRD v1.2 PDF submitted on Moodle before the deadline (00:00, 28 November 2026) |
| PRD | `docs/product/PRD.md` **v1.2** (submitted, unchanged): FR-01 to FR-76, US-01 to US-30, 168 acceptance criteria, 59 NFRs, WF-01 to WF-17, DG-01 to DG-05; PDF `docs/product/FixMyCity-PRD-v1.2.pdf` (66 pages) |
| Feature PRDs | Brief approved 2026-12-03 (`docs/company/00-brief.md`). Index and ownership table: `docs/product/features/README.md` (32 features + X-01; every FR and AC owned once, D-137 to D-139). C-01 drafted and approved by Saeed; each feature goes to its own PR reviewed by Fdl |
| spec-kit | Initialised (`.specify/`, constitution v1.0.0); `/speckit-*` skills are local in git-ignored `.claude/`. Requirements only until the technical-plan stage |
| Mockups | MK-01 to MK-17 in `docs/design/mockups/` ([PR #2](https://github.com/saeedkhoury/FixMyCity/pull/2), approved by Fdl, merged 2026-12-13); illustrative only, not part of the PRD — the wireframes stay the requirement |
| Decision register | Up to D-139 (2026-12-03): Firebase (D-135), feature PRDs (D-136), AC ownership (D-137), FR-07 owner (D-138), cross-cutting X-01 (D-139) |
| Backend | **Firebase** — Authentication, Firestore, Storage, Cloud Functions (ADR-0001, D-135). Blaze plan needed; the team creates the project and billing. Nothing created or configured |
| AI provider / libraries / maps | **Undecided** (PRD OQ-05 to OQ-07, OQ-16; address lookup EXT-10) |
| Application code | Unchanged default Flutter counter scaffold (`lib/main.dart`, `test/widget_test.dart`) |
| Dependencies | None added (`pubspec.yaml` unchanged) |
| Git / GitHub | Private repository `saeedkhoury/FixMyCity`; collaborators `saeedkhoury` (admin) and `Fdlaboshaheen` (write). No branch protection |
| CI | `.github/workflows/flutter-ci.yml` runs on push and PR to `main`; coverage gate present but disabled |
| ECC | `.claude/` and `.agents/` are local installs, git-ignored |

## Open decisions

1. Daily AI limit per account: 20 per day is provisional (NFR-S9, OQ-24).
2. Professor's proposal approval; lecturer clarifications (course dates, technology restrictions): PRD OQ-19, OQ-21, OQ-22.
3. AI provider, model and budget; libraries; map and address-lookup service (OQ-05 to OQ-07, OQ-16, EXT-10); Firebase region.
4. Acceptance criteria for the seven features that have none in PRD v1.2 (C-07, C-11, C-23, C-26, C-30, C-31, C-32): to be written and approved by the team in their batch.
5. Deadline for the feature PRDs: not announced (TODO/Unconfirmed).
6. CODEOWNERS template still inactive (usernames now known: `saeedkhoury`, `Fdlaboshaheen`).
7. App identifier: still `com.example.fixmycity`; must change before Firebase setup.

## Next steps

1. Fdl reviews the groundwork PR (brief, Firebase decision, constitution, index) and the C-01 PR stacked on it.
2. Draft the remaining 15 Must features and X-01; Saeed approves each; one PR per feature for Fdl.
3. Then the 12 Should and 4 Could features; Codex and Claude review to 100/100; combined PDF.
4. Done: [PR #2](https://github.com/saeedkhoury/FixMyCity/pull/2) (mockups) approved by Fdl and merged 2026-12-13.
5. Create the shared team privacy contact address (stage I-2) before account deletion is built.
6. Prepare a Hebrew exam-preparation sheet for the PRD (offered, not started).

## Notes for the next session

- Follow the workflow in `CLAUDE.md`: plan → test → implement → review → verify → remember → improve.
- PRD v1.2 and `docs/product/DECISION-REGISTER.md` are the source of truth; specs govern implementation; feature PRDs are kept aligned.
- Feature PRD workflow: ECC `plan-prd` for the readable PRD, `/speckit-specify` for the spec in `specs/<ID>-<slug>/`; set `.specify/feature.json` to that folder; run `tools/prd_check/prd_check.py` (`coverage`, `drift <files>`, `index`) and its tests (`python3 -m unittest discover -s tools/prd_check`) before asking for approval.
- Append to `docs/course/AI-USAGE-LOG.md` and `CHANGELOG.md` when work is done.
- The default `test/widget_test.dart` breaks once `main.dart` is replaced; handle it in the first implementation step.
- Reinstalling ECC for Codex may regenerate `AGENTS.md`; restore the pointer version if so.
- An ECC GateGuard hook requires stating facts before the first Bash command and the first edit of each file.
