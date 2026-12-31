# FixMyCity

- Project type(s): App (Flutter, iOS and Android) + System (Firebase backend)
- Track: Existing project (joined at stage 1)
- Stage: 1 Product, with an MVP demo already built and submitted for Sprint 01 (2026-12-15)
- Next step: Saeed reviews the pull requests of 2026-12-27 (D-162 to D-170, ADR-0003) and confirms D-147 and D-161; then the AI test and stage 2 (technical plans)
- Last updated: 2026-12-27
- Brief: [docs/company/00-brief.md](docs/company/00-brief.md)
- Model policy: auto routing (haiku / sonnet / opus) · Fable: off
- Main-session model: sonnet recommended for drafting
- Spec mode: spec-kit (requirements only until the technical plan is approved)
- Dual review: every PR (Claude + Codex)
- Readiness: NOT READY (stage 2 not started)

## Gates
| # | Department | Status | Date | Artifact |
|---|---|---|---|---|
| K | Kickoff | approved | 2026-12-03 | docs/company/00-brief.md |
| 0 | Founder Office | skipped (course project, no market test) | | |
| 1 | Product | in progress | | docs/product/PRD.md (v1.2, submitted), docs/product/features/, specs/ |
| 2 | Engineering Leadership | pending (waits for AI provider and libraries) | | docs/architecture/ARCHITECTURE.md, docs/architecture/adr/ |
| 3 | Design | partly done (wireframes WF-01 to WF-17, mockups MK-01 to MK-17) | | docs/product/wireframes/, docs/design/mockups/ |
| 4 | Platform / DevOps | partly done (GitHub CI) | | .github/workflows/flutter-ci.yml |
| 5 | Engineering | MVP demo built (demo server, simulated AI); the Firebase product is not started | 2026-12-13 | lib/, docs/mvp/ |
| 6 | QA & Security | not started | | |
| 7 | Release | not started | | |
| 8 | Go-to-Market | skipped (course project) | | |
| 9 | Operate & Grow | not started | | |

## Decisions
- 2026-12-03: Feature PRDs for all 32 features, Must first; ECC feature PRD plus spec-kit spec per feature; the spec governs implementation; requirements only for now; English; Codex + Claude review to 100/100 and a combined PDF.
- 2026-12-03: Operators may change their own display name (D-140).
- 2026-12-03: Backend is Firebase (Authentication, Cloud Firestore, Cloud Storage, Cloud Functions); Blaze plan required, set up later by the team (ADR-0001, D-135).
- 2026-12-07: Language switch on Sign In and Settings only, not Home (D-141); a Resident's own Withdraw adds no "Updated" marker (D-142); C-13 leads Saeed FR-65/67/70, Fdl FR-66/68/69 (D-143). D-141 and D-142 are built in the MVP demo (feat/mvp-demo, not committed).
- 2026-12-23: PROPOSED, awaiting Saeed: served areas with borders, Operators limited to their areas, a Platform Admin role that reads but does not change reports, and an admin web app (D-144 to D-161, ADR-0002).

## Backlog
### Now
- [ ] Second submission, due 2026-12-31: C-09, C-07 and C-05 are built (2026-12-29) and C-09 and C-07 tried on the Android emulator; Saeed approved the pull requests on 2026-12-30 (D-171 to D-174); location test, Moodle
- [ ] D-144 to D-161 and ADR-0002 were merged on 2026-12-24 as proposals; Saeed asked for an explicit yes on D-147 and D-161. Then set the statuses to VERIFIED and Accepted
- [ ] Saeed reviews the pull requests of 2026-12-27 (D-162 to D-170, ADR-0003)
- [ ] After approval: update the existing documents listed in C-33, C-34 and C-35 under "Existing documents that must change"
- [ ] A native speaker checks the Arabic and Hebrew texts of C-33 and C-34
- [ ] Team decisions raised by the PRs: MVP duplicate flow vs FR-22/FR-55 (C-12 #24, C-22 #29); MVP automatic priority vs FR-54 (C-21 #28); combined filters (C-16 #26); priority history entry (C-21); description-suggestion details (C-25 #30); NFR-U4 verification (C-32 #32)
- [ ] Blocking team decisions: privacy rules for AI comparison of reports (OQ-18) before C-26; revising NFR-C4, NFR-V6, FR-72/DP-07, DP-06 and the Section 12 local-storage row before C-30
- [ ] Acceptance criteria to write when scheduled: C-31, C-32 (Should); C-11, C-23, C-26 (needs OQ-18), C-30 (needs the no-drafts rules revised, see the blocking decision above)
### Next
- [ ] Combined PDF of all feature PRDs
### Later
- C-33 to C-35: built after the Must features work on Firebase (D-160)
- Stage 2: AI provider, libraries, technical plans (`/speckit-plan`), tasks
### Done
- [x] MVP demo merged (PR #38) and Sprint 01 submitted on Moodle (2026-12-15)
- [x] Feature PRDs C-01 to C-32 and X-01 approved by Fdl and merged (PRs #3 to #36)
- [x] Codex and Claude review of every feature document and the groundwork, repeated until both gave every item 100/100 (claudex-loop, 2026-12-09; summary in each pull request)
- [x] PRD v1.2 submitted on Moodle (PR #1 merged 2026-11-27)
- [x] Feature PRDs and specs for all 32 features and X-01, one PR each (#4 to #36), quotes checked against PRD v1.2 with tools/prd_check (2026-12-07)

## Services
| Service | Status | Environments |
|---|---|---|
| GitHub repo (public since 2026-12-15) | active | main + feature branches |
| Firebase (Auth, Firestore, Storage, Functions) | chosen, not created (team creates it with Blaze and a budget alert) | none yet |
| AI provider | not chosen (OQ-05, OQ-06); comparison in ADR-0003, no account or key exists | |
| Maps / address lookup | not chosen (EXT-10 part of OQ-04, OQ-16) | |
| Payments | N/A (Won't, PRD 7.5) | |

## Approvals log
| Date | Action | Scope | User's words |
|---|---|---|---|
| 2026-12-03 | Kickoff brief, track and model policy | docs/company/00-brief.md | "approved" |
| 2026-12-03 | Firebase as backend (Auth, Firestore, Storage, Functions; Blaze later by the team) | ADR-0001, D-135 | "the database we will use firebase add it also" |
| 2026-12-03 | C-01 pilot approved; commit, push and PR with Fdl as reviewer; groundwork as its own PR first; PR #2 retargeted to main | C-01 folders; groundwork files; PR #2 base | "Approved — open the PR" · "Own PR first, features stacked" · "Yes, retarget to main" |
| 2026-12-03 | C-02 approved; D-140 (Operators may change their display name); v1.0 PDF restored | C-02 folders; register | "Approved — open the PR" · "Operators can too" · "Restore it" |
| 2026-12-06 | Remaining features drafted, committed and opened as PRs without waiting for approval; review at the end | all feature PRs | "commit and open PR for my partner and then continue to the next feature without waiting for my approval" |
| 2026-12-07 | D-141, D-142, D-143; update the MVP where necessary | register, C-10, C-13, C-28; MVP code (not committed) | "Confirm the following decisions" · "Sign In and Settings only" |
| 2026-12-09 | Review every feature PRD with Codex and Claude (claudex-loop) until 100/100 from both, then commit everything except the MVP | all feature PRDs and specs; groundwork | "start review every one by codex and claude code using /claudex-loop:claudex-loop until every prd got 100/100 from both agets . then commit everything without the MVP" |

## Model log
| Stage | Main work done by | Notes |
|---|---|---|
| K | Opus 5.5 (main session) | Kickoff questions in three rounds |

## Risks and blockers
- Course proposal approval still pending (Dr. Adnan Agbaria).
- Feature PRD deadline not announced.
