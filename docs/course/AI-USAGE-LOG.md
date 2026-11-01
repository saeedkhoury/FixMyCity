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
