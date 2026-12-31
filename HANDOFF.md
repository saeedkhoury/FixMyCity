# HANDOFF — FixMyCity

Last updated: 2026-12-27 · **Fixes and preparation after Sprint 01:** seven pull requests, each from `main`: duplicate
bugs, hidden photo data, progress of joined reports, real device position, protection around the AI, the AI provider
comparison (ADR-0003, no provider chosen) and this document. They merge in any order, this one last. 284 tests pass with
all of them together, 84.7% line coverage. **Not done:** GPS on a real phone, real AI, Firebase.

Earlier: **Sprint 01 submitted on Moodle on 15 December 2026** as `FixMyCity-Sprint01-Moodle.zip`:
15 feature PRD PDFs, numbered 01 to 08 for Fdl and 09 to 15 for Saeed, plus a text file with the project name, the team,
the public repository link, run instructions and the responsibility table. The zip is kept outside the repository, on
Saeed's Desktop. Everything is merged into `main`: the MVP (PR #38), Fdl's four gap fixes (#39, #41, #42, #43), the
layout sweep (#40) and the rebuilt PDFs (#44). The repository is **public**. Feature PRDs for C-01 to C-32 and X-01
were merged earlier (PRs #3 to #37). Backend decided: Firebase (ADR-0001). Pro-build state:
[`BUILD-STATE.md`](BUILD-STATE.md).

## Project status (exact)

| Area | Status |
|---|---|
| Course proposal approval (Dr. Adnan Agbaria) | **NOT CONFIRMED** (pending; nothing received as of 2026-12-03) |
| PRD assignment (Khalid Zoabi) | PRD v1.2 PDF submitted on Moodle before the deadline (00:00, 28 November 2026) |
| PRD | `docs/product/PRD.md` **v1.2** (submitted, unchanged): FR-01 to FR-76, US-01 to US-30, 168 acceptance criteria, 59 NFRs, WF-01 to WF-17, DG-01 to DG-05; PDF `docs/product/FixMyCity-PRD-v1.2.pdf` (66 pages) |
| spec-kit | Initialised (`.specify/`, constitution v1.0.0); `/speckit-*` skills are local in git-ignored `.claude/`. Requirements only until the technical-plan stage |
| Feature PRDs | All 33 documents (C-01 to C-32, X-01) with spec-kit specs and checklists, reviewed by Codex and Claude to 100/100, approved by Fdl and merged into `main` (PRs #3 to #36). Index: `docs/product/features/README.md`. Seven features still need acceptance criteria written by the team when scheduled (C-07, C-11, C-23, C-26, C-30, C-31, C-32) |
| Feature PRD PDFs | One `PRD.pdf` next to each `PRD.md` (33 files); [PR #37](https://github.com/saeedkhoury/FixMyCity/pull/37) approved by Fdl and merged 2026-12-12 |
| Mockups | MK-01 to MK-17 in `docs/design/mockups/` ([PR #2](https://github.com/saeedkhoury/FixMyCity/pull/2), approved by Fdl, merged 2026-12-13); illustrative only, not part of the PRD — the wireframes stay the requirement |
| Decision register | Up to D-174. VERIFIED: up to D-143, and D-171 to D-174 (approved with the pull requests, 2026-12-30). PROPOSED: D-144 to D-161 (areas and operator admin; Saeed asked for an explicit yes on D-147 and D-161) and D-162 to D-170 (2026-12-27) |
| Backend | **Firebase** — Authentication, Firestore, Storage, Cloud Functions (ADR-0001, D-135). Blaze plan needed; the team creates the project and billing. Nothing created or configured |
| AI provider / libraries | **Undecided** for the product (PRD OQ-05 to OQ-07, OQ-16; address lookup EXT-10). Comparison and test plan: `docs/architecture/adr/0003-ai-provider.md`, `docs/process/AI-EVALUATION-PLAN.md`. The MVP demo uses a simulated AI and OpenStreetMap tiles in the CRM |
| Sprint 01 (Khalid Zoabi) | **Submitted 2026-12-15** before 23:59, as a zip containing the 15 PDFs and the text sheet. Saeed should check that Moodle shows "Submitted for grading", not "Draft". Content is the same as `docs/course/SPRINT-01-SUBMISSION.md`. Grade: not yet received |
| Application code (MVP demo) | Merged into `main` (PR #38, 2026-12-13), followed by #39 to #43 (2026-12-15). 218 tests, `flutter analyze` and `dart format` clean, CI green. Resident app and municipal CRM synced through a local demo server; see `docs/mvp/MVP-DEMO.md` and `docs/mvp/TECHNICAL-HANDOFF.md`. Demo only: in-memory data, simulated sign-in and AI, the demo server trusts the caller's role, Android allows cleartext HTTP for the local server |
| MVP demo scope (2026-12-07) | Resident app + municipal CRM (8 pages) synced through `tool/demo_server.dart`; duplicate detection and link/unlink; resident can withdraw a Submitted report (FR-40); amber banner when the app is not connected to the server; 127 tests, analyze clean. **Not built (Should/Could):** FR-53 category correction, FR-75 self account deletion, FR-76 residents' city map, FR-33/FR-73 AI description/priority; CRM map is schematic (no tiles); similarity % is a heuristic; dismissal of a duplicate suggestion is not persisted. Run: `dart run tool/demo_server.dart --port 8091`, open `/app/` and `/crm/` from that address |
| Independent review (Codex, 2026-12-07) | Two fresh inspections of the final diff. Round 1 (8 findings) all fixed except the Sign-In language chip (rejected: language is Settings-only by decision). Round 2 (7 findings): fixed account mix-up during duplicate lookup, new-report tracking after a demo reset, button contrast (4.8:1), run-sheet wording. **Open, not fixed:** (a) PNG/WebP uploads keep EXIF (JPEG is stripped) — NFR-V1 gap; (b) a resident who joined another's report gets no "Updated" badge for the original's progress; (c) a display-name change is not retried if the server is unreachable; (d) several resident screens are not pixel-identical to the reference pictures. 129 tests |
| Dependencies (MVP branch) | `flutter_localizations` (SDK), `cupertino_icons`, `http`, `image_picker`, `flutter_map`, `latlong2` |
| Git / GitHub | **Public** repository `saeedkhoury/FixMyCity` (since 2026-12-15, for Sprint 01); collaborators `saeedkhoury` (admin) and `Fdlaboshaheen` (write). No branch protection |
| CI | `.github/workflows/flutter-ci.yml` runs on push and PR to `main`; coverage gate present but disabled |
| ECC | `.claude/` and `.agents/` are local installs, git-ignored |

## Open decisions

0. **Confirm with the team (new, 2026-12-03):** duplicates moved from Should (FR-55) into the MVP. Add a D- entry to the decision register and update the feature PRDs/specs. *Decided 2026-12-07:* language switch on Sign In and Settings, not Home (D-141); a Resident's own Withdraw adds no "Updated" marker (D-142); C-13 leads Saeed FR-65/67/70, Fdl FR-66/68/69 (D-143). All three are built in the MVP and recorded in the feature PRDs. Native speakers must still check the new Arabic and Hebrew strings.

1. Daily AI limit per account: 20 per day is provisional (NFR-S9, OQ-24).
2. Professor's proposal approval; lecturer clarifications (course dates, technology restrictions): PRD OQ-19, OQ-21, OQ-22.
3. AI provider, model and budget; libraries; map and address-lookup service (OQ-05 to OQ-07, OQ-16, EXT-10); Firebase region.
4. Acceptance criteria for the seven features that have none in PRD v1.2 (C-07, C-11, C-23, C-26, C-30, C-31, C-32): to be written and approved by the team in their batch. C-07 was written on 2026-12-29 and approved on 2026-12-30.
5. Deadline for the feature PRDs: not announced (TODO/Unconfirmed).
6. CODEOWNERS template still inactive (usernames now known: `saeedkhoury`, `Fdlaboshaheen`).
7. App identifier: still `com.example.fixmycity`; must change before Firebase setup.

## Second submission (due 2026-12-31, midnight)

Three features, all by Fdl Abo Shaheen: **C-09** edit or withdraw, **C-07** map pin, **C-05** automatic
location. The text for Moodle is in `docs/course/SUBMISSION-2026-12-30.md`. Built and tested on
2026-12-29. Fdl tried C-09, C-07 and the
languages on the Android emulator (2026-12-30), and C-05 with the emulator's GPS set to Tiberias
(2026-12-31). Still to do: a test on a real phone, upload. Saeed approved the three pull
requests on 2026-12-30.

## Next steps

0. Sprint 01 is **done** (submitted 2026-12-15). Confirm that Moodle shows "Submitted for grading", then wait for the grade and feedback.
   The features' remaining stated gaps, listed in each Implementation section, are optional work for later sprints.
1. **Saeed:** review the pull requests of 2026-12-27; approving one also confirms its decisions. Say yes or no to D-147
   (administrators may read every report) and D-161 (closing an area rejects its unfinished reports).
   Issues #45 to #49 are closed: C-33 to C-35 and ADR-0002 were merged on 2026-12-24.
2. **Try the app on a real phone:** position allowed, refused, location switched off, and outside Tiberias; a photo taken
   upright is not turned.
3. **Ask the lecturer** (TODO/Unconfirmed): is the proposal approved, what is the final date, is real AI required and is a
   paid service allowed, and how much AI help is allowed?
4. **AI:** answer the age question in ADR-0003, open an account with a spending limit, collect and label the 120 photos
   (`docs/process/AI-EVALUATION-PLAN.md`), then test and choose.
5. **Firebase:** the team creates the project, with a budget alert (ADR-0001). First change the app identifier.
6. Have a native speaker check the new Arabic and Hebrew texts (position messages, "Automatic", C-33 to C-35).
7. Use Flutter **3.47.9**, also in VS Code. A newer version changes `pubspec.lock` by itself, and CI refuses it.
8. Rebuild the PDFs of C-03, C-04, C-10, C-12, C-21, C-22, C-24 and X-01, and make PDFs for C-33 to C-35.

Older points:

2. Demo scripts: `docs/process/DEMO-SCRIPT.md` (updated for the OpenStreetMap map) and the new
   `docs/process/DEMO-SCRIPT-6MIN.md` are committed. The 6-minute script is for Saeed and Fdl.
3. Present the MVP in the course (run-sheet `docs/process/DEMO-SCRIPT.md`). Update the run-sheet first: the app
   changed after #39 to #43 (leave warning, permission message, Updated bell icon).
3. Team decisions raised in the feature PRDs: the MVP duplicate flow versus FR-22 and FR-55 (C-12, C-22), the MVP
   automatic priority versus FR-54 (C-21), and the smaller open questions listed in each feature PRD.
4. Write acceptance criteria for C-11, C-23, C-26, C-30, C-31 and C-32 when each is scheduled.
5. Open each mockup once before the demo (Fdl's note on PR #2).
6. Create the shared team privacy contact address (stage I-2) before account deletion is built.

## Notes for the next session

- Follow the workflow in `CLAUDE.md`: plan → test → implement → review → verify → remember → improve.
- PRD v1.2 and `docs/product/DECISION-REGISTER.md` are the source of truth; specs govern implementation; feature PRDs are kept aligned.
- Feature PRD workflow: ECC `plan-prd` for the readable PRD, `/speckit-specify` for the spec in `specs/<ID>-<slug>/`; set `.specify/feature.json` to that folder; run `tools/prd_check/prd_check.py` (`coverage`, `drift <files>`, `index`) and its tests (`python3 -m unittest discover -s tools/prd_check`) before asking for approval.
- Append to `docs/course/AI-USAGE-LOG.md` and `CHANGELOG.md` when work is done.
- The default `test/widget_test.dart` breaks once `main.dart` is replaced; handle it in the first implementation step.
- Reinstalling ECC for Codex may regenerate `AGENTS.md`; restore the pointer version if so.
- An ECC GateGuard hook requires stating facts before the first Bash command and the first edit of each file.

## 2026-12-06 UI-reference upgrade (in progress)

Done: palette and glass widgets, Home tiles, My Reports filters and duplicate counts, accurate `duplicateCount`/`linked` data, full-screen duplicate review on Submit, duplicate confirmation, Report Details tabs, navy CRM sidebar, `#FM-n` display ids. 104 tests pass. Demo: `dart run tool/demo_server.dart --port 8091 --local` after `flutter build web` of `lib/main.dart` (/app/) and `lib/main_crm.dart` (/crm/).
Also done: entrance animations, Settings profile card (106 tests). Todo: a manual click-through with screenshots of every screen in EN/AR/HE. 
CRM rebuild (2026-12-07): all eight CRM pages now exist and read the real reports: Dashboard (KPIs, status donut, category bars, city map, duplicate summary, live reports, recent activity), Reports Queue (filters, sort, list/grid, pagination, default order = most duplicates first), City Map, Duplicate Reports (review cards, link/unlink dialogs, management tabs), Analytics, Categories, Users & Operators, Settings, and a full report page with tabs. Operator link/unlink is built end to end (repo, gateway, server routes `/link` and `/unlink`) and syncs to the resident app. 123 tests, `flutter analyze` clean, web targets rebuilt.
Honest limits: (1) the map is drawn in-app (no map tiles; `flutter_map` was not added because the dependency request was refused); a report without valid GPS coordinates is **not** drawn (a note says how many), and demo seed reports now carry coordinates; (2) the similarity % on possible duplicates is a heuristic (category 50 + street 30 + time up to 20, capped at 99); (3) reporter phone/email are not shown (not in the data, privacy); (4) "Open in Maps" copies an OpenStreetMap link; (5) trend percentages from the pictures are not shown (no previous-period data); (6) resident screens still not pixel-identical to the pictures: Create Account, New Report AI row/banner, Set Location "Choose on Map", AI Explanation cards, Report Submitted details card and Settings rows are unchanged apart from the earlier pass. Codex plan review (4 findings: invented map positions, stuck detected position, build paths, 48dp targets) was applied. Nothing committed.
