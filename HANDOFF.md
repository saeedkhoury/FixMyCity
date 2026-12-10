# HANDOFF — FixMyCity

Last updated: 2026-12-07 (MVP demo ready; presentation run-sheet: `docs/process/DEMO-SCRIPT.md`) · earlier: 2026-11-26 · PRD version 1.2 written and the submission PDF produced
(`docs/product/FixMyCity-PRD-v1.2.pdf`, 66 pages). Final review: Codex 100/100 and a separate Claude
reviewer 100/100, both APPROVED (reviewer-defined weights, not a lecturer grade). Committed on branch
`docs/prd-v1.2`, open as [PR #1](https://github.com/saeedkhoury/FixMyCity/pull/1) (Flutter CI passed).
Submit on Moodle before 00:00 on 28 November (midnight between 27 and 28 November).

## Project status (exact)

| Area | Status |
|---|---|
| Course proposal approval (Dr. Adnan Agbaria) | **NOT CONFIRMED** (pending) |
| PRD assignment (Khalid Zoabi) | Submission closes at **00:00 on 28 November 2026** (midnight between 27 and 28 November) |
| PRD | `docs/product/PRD.md` **v1.2**: 15 sections + Appendices A–C, FR-01 to FR-76, US-01 to US-30 (168 acceptance criteria, each story with happy-path, error and edge cases), 59 NFRs, WF-01 to WF-17, DG-01 to DG-05. DP-14, DP-15 and NFR-C3 confirmed on 26 November. PDF: 66 pages, contents with page numbers and bookmarks, checked page by page |
| Diagrams | `docs/product/diagrams/`: all five diagrams as SVG (DG-01, DG-02 parts a and b, DG-03, DG-04 parts a to c, DG-05) |
| Wireframes | Seventeen greyscale SVGs in `docs/product/wireframes/` (WF-01 to WF-17) |
| Decision register | `docs/product/DECISION-REGISTER.md`: up to "PRD version 1.2 (2026-11-26)" |
| Application code | MVP on branch `feat/mvp-demo` (2026-12-03, not committed): core journey plus duplicate reports and operator priority by duplicate count, logo and launcher icons, floating Liquid Glass bar, language on Sign In and Settings (D-141); 95 tests; see `docs/mvp/MVP-DEMO.md` |
| MVP demo (2026-12-07, uncommitted on `feat/mvp-demo`) | Resident app + municipal CRM (8 pages) synced through `tool/demo_server.dart`; duplicate detection and link/unlink; resident can withdraw a Submitted report (FR-40); amber banner when the app is not connected to the server; 127 tests, analyze clean. **Not built (Should/Could):** FR-21 map pin, FR-53 category correction, FR-75 self account deletion, FR-76 residents' city map, FR-33/FR-73 AI description/priority; CRM map is schematic (no tiles); similarity % is a heuristic; dismissal of a duplicate suggestion is not persisted. Run: `dart run tool/demo_server.dart --port 8091`, open `/app/` and `/crm/` from that address |
| Independent review (Codex, 2026-12-07) | Two fresh inspections of the final diff. Round 1 (8 findings) all fixed except the Sign-In language chip (rejected: language is Settings-only by decision). Round 2 (7 findings): fixed account mix-up during duplicate lookup, new-report tracking after a demo reset, button contrast (4.8:1), run-sheet wording. **Open, not fixed:** (a) PNG/WebP uploads keep EXIF (JPEG is stripped) — NFR-V1 gap; (b) a resident who joined another's report gets no "Updated" badge for the original's progress; (c) a display-name change is not retried if the server is unreachable; (d) several resident screens are not pixel-identical to the reference pictures. 129 tests |
| Dependencies | `flutter_localizations` (Flutter SDK) only |
| Backend / AI provider / state management | **Undecided** (PRD OQ-04 to OQ-07); nothing configured |
| Git / GitHub | Private repository `saeedkhoury/FixMyCity`, branch `main`, remote `origin`. No branch protection |
| CI | `.github/workflows/flutter-ci.yml` runs on push and PR to `main`; coverage gate present but disabled |
| ECC | `.claude/` and `.agents/` are local installs, git-ignored |

## Open decisions

0. **Confirm with the team (new, 2026-12-03):** duplicates moved from Should (FR-55) into the MVP. Add a D- entry to the decision register and update the feature PRDs/specs. *Decided 2026-12-07:* language switch on Sign In and Settings, not Home (D-141); a Resident's own Withdraw adds no "Updated" marker (D-142); C-13 leads Saeed FR-65/67/70, Fdl FR-66/68/69 (D-143). All three are built in the MVP and recorded in the feature PRDs. Native speakers must still check the new Arabic and Hebrew strings.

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

## 2026-12-06 UI-reference upgrade (in progress)

Done: palette and glass widgets, Home tiles, My Reports filters and duplicate counts, accurate `duplicateCount`/`linked` data, full-screen duplicate review on Submit, duplicate confirmation, Report Details tabs, navy CRM sidebar, `#FM-n` display ids. 104 tests pass. Demo: `dart run tool/demo_server.dart --port 8091 --local` after `flutter build web` of `lib/main.dart` (/app/) and `lib/main_crm.dart` (/crm/).
Also done: entrance animations, Settings profile card (106 tests). Todo: a manual click-through with screenshots of every screen in EN/AR/HE. 
CRM rebuild (2026-12-07): all eight CRM pages now exist and read the real reports: Dashboard (KPIs, status donut, category bars, city map, duplicate summary, live reports, recent activity), Reports Queue (filters, sort, list/grid, pagination, default order = most duplicates first), City Map, Duplicate Reports (review cards, link/unlink dialogs, management tabs), Analytics, Categories, Users & Operators, Settings, and a full report page with tabs. Operator link/unlink is built end to end (repo, gateway, server routes `/link` and `/unlink`) and syncs to the resident app. 123 tests, `flutter analyze` clean, web targets rebuilt.
Honest limits: (1) the map is drawn in-app (no map tiles; `flutter_map` was not added because the dependency request was refused); a report without valid GPS coordinates is **not** drawn (a note says how many), and demo seed reports now carry coordinates; (2) the similarity % on possible duplicates is a heuristic (category 50 + street 30 + time up to 20, capped at 99); (3) reporter phone/email are not shown (not in the data, privacy); (4) "Open in Maps" copies an OpenStreetMap link; (5) trend percentages from the pictures are not shown (no previous-period data); (6) resident screens still not pixel-identical to the pictures: Create Account, New Report AI row/banner, Set Location "Choose on Map", AI Explanation cards, Report Submitted details card and Settings rows are unchanged apart from the earlier pass. Codex plan review (4 findings: invented map positions, stuck detected position, build paths, 48dp targets) was applied. Nothing committed.
