# FixMyCity

- Project type(s): App (Flutter, iOS and Android) + System (Firebase backend)
- Track: Existing project (joined at stage 1)
- Stage: 1 Product: feature PRDs and spec-kit specifications
- Next step: Fdl reviews the groundwork PR and the C-01 PR; draft the next Must features (C-02 onwards) and X-01
- Last updated: 2026-12-03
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
| 5 | Engineering | not started | | |
| 6 | QA & Security | not started | | |
| 7 | Release | not started | | |
| 8 | Go-to-Market | skipped (course project) | | |
| 9 | Operate & Grow | not started | | |

## Decisions
- 2026-12-03: Feature PRDs for all 32 features, Must first; ECC feature PRD plus spec-kit spec per feature; the spec governs implementation; requirements only for now; English; Codex + Claude review to 100/100 and a combined PDF.
- 2026-12-03: Backend is Firebase (Authentication, Cloud Firestore, Cloud Storage, Cloud Functions); Blaze plan required, set up later by the team (ADR-0001, D-135).

## Backlog
### Now
- [ ] Feature PRDs and specs for the 16 Must features
### Next
- [ ] Feature PRDs and specs for the 12 Should and 4 Could features
- [ ] Codex + Claude review to 100/100; combined PDF
### Later
- Stage 2: AI provider, libraries, technical plans (`/speckit-plan`), tasks
### Done
- [x] PRD v1.2 submitted on Moodle (PR #1 merged 2026-11-27)

## Services
| Service | Status | Environments |
|---|---|---|
| GitHub repo (private) | active | main + feature branches |
| Firebase (Auth, Firestore, Storage, Functions) | chosen, not created (team creates it with Blaze and a budget alert) | none yet |
| AI provider | not chosen (OQ-05, OQ-06) | |
| Maps / address lookup | not chosen (EXT-10 part of OQ-04, OQ-16) | |
| Payments | N/A (Won't, PRD 7.5) | |

## Approvals log
| Date | Action | Scope | User's words |
|---|---|---|---|
| 2026-12-03 | Kickoff brief, track and model policy | docs/company/00-brief.md | "approved" |
| 2026-12-03 | Firebase as backend (Auth, Firestore, Storage, Functions; Blaze later by the team) | ADR-0001, D-135 | "the database we will use firebase add it also" |
| 2026-12-03 | C-01 pilot approved; commit, push and PR with Fdl as reviewer; groundwork as its own PR first; PR #2 retargeted to main | C-01 folders; groundwork files; PR #2 base | "Approved — open the PR" · "Own PR first, features stacked" · "Yes, retarget to main" |

## Model log
| Stage | Main work done by | Notes |
|---|---|---|
| K | Opus 5.5 (main session) | Kickoff questions in three rounds |

## Risks and blockers
- Course proposal approval still pending (Dr. Adnan Agbaria).
- Feature PRD deadline not announced.
