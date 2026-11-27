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
