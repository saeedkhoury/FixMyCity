# HANDOFF — FixMyCity

Last updated: 2026-11-26 · PRD version 1.2 written and the submission PDF produced
(`docs/product/FixMyCity-PRD-v1.2.pdf`, 66 pages). Final review: Codex 100/100 and a separate Claude
reviewer 100/100, both APPROVED (reviewer-defined weights, not a lecturer grade). Committed on branch
`docs/prd-v1.2`, open as [PR #1](https://github.com/saeedkhoury/FixMyCity/pull/1) (Flutter CI passed).
Submit on Moodle before 00:00 on 28 November (midnight between 27 and 28 November).

## Project status (exact)

| Area | Status |
|---|---|
| Course proposal approval (Dr. Adnan Agbaria) | **NOT CONFIRMED** (pending) |
| PRD assignment (Khalid Zoabi) | Submission closes at **00:00 on 28 November 2026** (midnight between 27 and 28 November) |
| PRD | `docs/product/PRD.md` **v1.3** (27 November: Section 10.3 adds the mockups; nothing else changed; no v1.3 PDF): 15 sections + Appendices A–C, FR-01 to FR-76, US-01 to US-30 (168 acceptance criteria, each story with happy-path, error and edge cases), 59 NFRs, WF-01 to WF-17, DG-01 to DG-05. DP-14, DP-15 and NFR-C3 confirmed on 26 November. PDF: 66 pages, contents with page numbers and bookmarks, checked page by page |
| Diagrams | `docs/product/diagrams/`: all five diagrams as SVG (DG-01, DG-02 parts a and b, DG-03, DG-04 parts a to c, DG-05) |
| Wireframes | Seventeen greyscale SVGs in `docs/product/wireframes/` (WF-01 to WF-17) |
| Mockups | Seventeen high-fidelity SVGs in `docs/design/mockups/` (MK-01 to MK-17, 2026-11-27), same content as the wireframes in the concept-image style; embedded in PRD v1.3 Section 10.3 as illustrations; committed on `docs/mockups`, open as [PR #2](https://github.com/saeedkhoury/FixMyCity/pull/2) (stacked on PR #1) |
| Decision register | `docs/product/DECISION-REGISTER.md`: up to "PRD version 1.2 (2026-11-26)" |
| Application code | Unchanged default Flutter counter scaffold (`lib/main.dart`, `test/widget_test.dart`) |
| Dependencies | None added (`pubspec.yaml` unchanged) |
| Backend / AI provider / state management | **Undecided** (PRD OQ-04 to OQ-07); nothing configured |
| Git / GitHub | Private repository `saeedkhoury/FixMyCity`, branch `main`, remote `origin`. No branch protection |
| CI | `.github/workflows/flutter-ci.yml` runs on push and PR to `main`; coverage gate present but disabled |
| ECC | `.claude/` and `.agents/` are local installs, git-ignored |

## Open decisions

1. Daily AI limit per account: 20 per day is provisional (NFR-S9, OQ-24).
2. Professor's proposal approval; lecturer clarifications (interviews, course dates,
   technology restrictions): PRD OQ-19 to OQ-22.
3. Backend, AI provider/model and budget, libraries (PRD OQ-04 to OQ-07).
4. Both students' GitHub usernames for CODEOWNERS (template still inactive).
5. App identifier: still `com.example.fixmycity`; must change before any backend/store setup.

## Next steps

1. Fdl reviews [PR #1](https://github.com/saeedkhoury/FixMyCity/pull/1) (`docs/prd-v1.2` into `main`) and
   squash-merges it once approved; confirm the proposed owners in Section 1 and the
   Arabic sentence added to WF-09 on 26 November. Create the shared team privacy contact address (stage I-2).
2. Submit the PDF on Moodle (team action) before midnight on 27 November.
3. Prepare a Hebrew exam-preparation sheet for the PRD (offered, not started).
4. Add Fdl Abo Shaheen as a collaborator on GitHub.
5. Known stale content to fix at the next documentation pass: `CLAUDE.md`, `ARCHITECTURE.md`
   and the course docs still say "show confidence", call ar/he translations Should-have, and
   name only Dr. Agbaria (the PRD assignment is by Khalid Zoabi).

## Notes for the next session

- Follow the workflow in `CLAUDE.md`: plan → test → implement → review → verify → remember → improve.
- `docs/product/DECISION-REGISTER.md` is the source of truth for the PRD; its "Baseline approval" section overrides earlier PROPOSED answers.
- Append to `docs/course/AI-USAGE-LOG.md` and `CHANGELOG.md` when work is done.
- The default `test/widget_test.dart` breaks once `main.dart` is replaced; handle it in the first implementation step.
- Reinstalling ECC for Codex may regenerate `AGENTS.md`; restore the pointer version if so.
- An ECC GateGuard hook requires stating facts before the first Bash command and the first edit of each file.
