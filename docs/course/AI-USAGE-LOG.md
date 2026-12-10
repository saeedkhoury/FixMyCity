# AI Usage Log

Transparent record of AI assistance used while building FixMyCity (course project).
Course policy on AI-assisted development: **TODO/Unconfirmed** — logging is kept regardless.

## How to use

Add one row per significant AI-assisted contribution (code, tests, docs, design, research).
Be honest and specific. "Human verification" must describe what a team member actually
checked (read the code, ran tests, compared against docs), not just "reviewed".

## Log

| # | Date | Author | Tool / model | Purpose | Prompt summary | Output used (files / how) | Human verification | Notes |
|---|---|---|---|---|---|---|---|---|
| 1 | 2026-11-01 | Team | Claude Code (ECC workflow) | Phase 0 documentation scaffold | Create CLAUDE.md, HANDOFF.md, CHANGELOG.md, README.md, course/product/architecture/design docs from the project brief; no invented course requirements | The nine Phase 0 documents (drafts) | Pending — team to read all nine files, correct inaccuracies, confirm TODO/Unconfirmed items | Drafts only; no code or dependencies changed |
| 2 | 2026-11-12 | Team | Claude Code (ECC workflow) | Repository preparation | Ignore generated `.agents/`; make `AGENTS.md` a pointer to `CLAUDE.md`; draft CI workflow, PR template, CODEOWNERS template, Git workflow doc | `.gitignore`, `AGENTS.md`, `.github/*`, `docs/process/GIT-WORKFLOW.md`, doc cross-links | Pending — team to review; CI not yet run on GitHub (no remote) | No app code or dependencies changed |
| 3 | 2026-11-12 | Team | Claude Code (ECC workflow; ECC architect, security-reviewer and a11y-architect agents as read-only reviewers) | PRD assignment | Requirements interview in rounds A–G; record decisions; research public sources; draft the 15-section PRD, diagrams and wireframes; independent reviews | `DECISION-REGISTER.md`, `PRD.md` (draft v0.9), `docs/product/wireframes/` | Team answered and approved every decision and the baseline; draft and review findings still to be reviewed by both students | No interview findings, statistics or approvals were invented; sources were read directly |
| 4 | 2026-11-23 | Team | Claude Code (ECC workflow) | PRD version 1.0 and PDF | Apply the team's decisions (responsibility split, guest access, public City Reports), confirm drafting proposals, apply review fixes, render diagrams and produce the submission PDF | `PRD.md` v1.0, `DECISION-REGISTER.md`, wireframes, `FixMyCity-PRD-v1.0.pdf` | Pending: both students to read the PDF before submitting | Every requirement change traces to a recorded team decision |
| 5 | 2026-11-26 | Team | Claude Code (Opus 5.5, claudex-loop workflow) with OpenAI Codex CLI (GPT-6 Astra) as independent reviewer; an independent Claude reviewer agent for grading | PRD version 1.2 and PDF | Grade v1.1 against the assignment brief; restore the lost v1.1 Markdown from the team's PDF; fix the review findings (AI priority consent, account-deletion outcome, unconfirmed submission, access criteria, data model, wireframes, cross-references); regenerate the PDF | `PRD.md` v1.2, `wireframes/WF-01` to `WF-17`, `diagrams/`, `FixMyCity-PRD-v1.2.pdf` | Saeed chose the name spelling and the review path; both students to read the PDF before submitting | Codex reviewed v1.1 and the fix plan (round 2 blocked by its usage limit); v1.2 then graded in six rounds by Codex and a separate Claude reviewer until both gave 100/100 APPROVED on the same build (reviewer-defined weights); no results, interviews or approvals invented |
| 8 | 2026-12-03 | Team | Claude Code (Opus 5.5) with the pro-build skill, ECC `plan-prd` and GitHub spec-kit 1.4.2 (`/speckit-specify`) | Feature PRDs: kickoff, groundwork and pilot C-01 | Plan a feature PRD and a spec-kit specification for each of the 32 features, consistent with PRD v1.2; record the backend decision (Firebase) | Brief, `BUILD-STATE.md`, ADR-0001, D-135 to D-139, constitution, features index; pilot `docs/product/features/C-01-accounts/PRD.md` and `specs/C-01-accounts/spec.md` | Saeed answered every kickoff question, chose Firebase and its services, decided ownership (D-137 to D-139) and approved the C-01 pilot; a script checked that every quoted FR and acceptance criterion matches PRD v1.2 word for word (0 mismatches; a negative test was detected) | Requirements only; nothing created in Firebase; no requirements, criteria or approvals invented; Fdl reviews each PR |
| 9 | 2026-12-03 to 2026-12-09 | Saeed | Claude Code (Opus 5.5, ECC and spec-kit; claudex-loop) with OpenAI Codex CLI (gpt-6-astra) and a separate Claude Code CLI session as independent reviewers | Feature PRDs and specifications for C-01 to C-32 and X-01 | Draft one feature PRD, one spec-kit spec and one checklist per feature from PRD v1.2 without inventing requirements; review every document with Codex and Claude until both score 100/100 | `docs/product/features/*/PRD.md`, `specs/*/spec.md`, `specs/*/checklists/requirements.md`, `tools/prd_check/`, decision register D-140 to D-143, `BUILD-STATE.md` | Saeed decided D-140 to D-143; every quote checked mechanically against PRD v1.2 (490 items, 0 mismatches; inventory and coverage checks; 13 tests, of which 2 skip on a branch without feature documents); reviewed by both in repeated rounds until each gave every document 100/100, with the review summary recorded in each pull request | Seven features have no acceptance criteria in PRD v1.2 and none were invented; open team decisions are listed in each PR; Fdl still reviews every PR |

## Entry template

```
| N | YYYY-MM-DD | <name> | <tool/model> | <purpose> | <what was asked> | <what was kept/changed> | <what you checked> | <notes> |
```

## AI features inside the app (separate from development assistance)

Track models/services used by the *product* here once chosen.

| Feature | Model / service | Data sent | Retention | Fallback | Status |
|---|---|---|---|---|---|
| Photo classification | TODO | Photo (EXIF/GPS stripped unless consented) | TODO | Manual category selection | Undecided |
| Description generation | TODO | Photo and/or category | TODO | User-written description | Undecided |
| Duplicate detection | TODO | Category, location, text/image features | TODO | No suggestion shown | Undecided |

## Reflection prompts (fill weekly)

- What did AI help with this week? What did it get wrong?
- What did we have to fix or rewrite, and why?
- What did we learn that we could not have gotten from the AI alone?
