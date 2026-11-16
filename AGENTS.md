# AGENTS.md — FixMyCity

Entry point for Codex and other tools that read `AGENTS.md`.

**Read and follow [`CLAUDE.md`](CLAUDE.md).** It is the single canonical source for project
context, commands, workflow, rules, and guardrails. Then read [`HANDOFF.md`](HANDOFF.md) for the
current status and next steps.

- This file intentionally contains no project instructions of its own. Do not add any here —
  update `CLAUDE.md` instead, so the two never drift apart.
- If anything appears to conflict with `CLAUDE.md`, `CLAUDE.md` wins.
- `CLAUDE.md` names Claude Code / ECC skills and agents (for example `/plan`, `tdd-guide`,
  `verification-loop`). Treat them as workflow steps and use the closest equivalent your tool
  provides; the required checks (`dart format`, `flutter analyze`, `flutter test`) are the same.
- `.claude/` and `.agents/` are locally installed ECC resources and are git-ignored.
  Reinstalling ECC for Codex may regenerate this file — if it does, restore this pointer version.
