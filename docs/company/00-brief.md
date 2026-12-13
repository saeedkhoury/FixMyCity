# Project Brief: FixMyCity Feature PRDs

Approved by Saeed Khoury for the team on 2026-12-03 (Kickoff, pro-build, Existing project track).

- **One-liner:** for each of the 32 FixMyCity features (C-01 to C-32), one readable feature PRD
  (ECC PRD workflow) and one matching spec-kit specification, fully consistent with the submitted
  PRD v1.2 (`docs/product/PRD.md`) and the decision register.
- **Project type:** App (Flutter, iOS and Android) with a Firebase backend (decided 2026-12-03,
  ADR-0001). This deliverable is documentation only.
- **Problem:** PRD v1.2 describes the whole product. The next course step needs a real, buildable
  requirements document for every feature, ready for spec-driven implementation.
- **Goal:** 32 approved feature PRDs, each with a spec-kit spec; every FR, US and AC of PRD v1.2
  mapped to exactly one owning feature; no contradiction with PRD v1.2 or the decision register;
  100/100 from both an independent Codex reviewer and an independent Claude reviewer; one combined PDF.
- **Failure looks like:** a requirement missing or duplicated, invented content, or wording that
  drifts from PRD v1.2.
- **Scope and order:** the 16 Must features (C-01 to C-06, C-08, C-10, C-13, C-15, C-17, C-18,
  C-19, C-24, C-28, C-29), then the 12 Should features, then the 4 Could features.
- **Out of scope now:** technical plans (`/speckit-plan`), task lists (`/speckit-tasks`), code,
  packages, Firebase project setup or billing; changes to PRD v1.2; submission on Moodle.
- **Source-of-truth order:** PRD v1.2 and the decision register, then the spec-kit spec (governs
  implementation), then the feature PRD (kept aligned with the spec). A gap or conflict found in
  PRD v1.2 is raised with the team, never fixed silently.
- **Feature PRD contents:** problem and users; user stories and acceptance criteria quoted from
  PRD v1.2; functional and non-functional requirements by ID; screens and wireframes; data touched;
  edge cases; privacy, accessibility and right-to-left rules; dependencies; open questions;
  traceability.
- **Spec contents:** spec-kit template: prioritised user scenarios, testable requirements, success
  criteria; `/speckit-clarify`; a checklist for features with personal data, authentication or AI;
  `/speckit-analyze`.
- **Layout:** `docs/product/features/C-NN-<slug>/PRD.md`, `specs/C-NN-<slug>/spec.md`, and
  `docs/product/features/README.md` (index and traceability matrix). `.specify/` is committed;
  the `/speckit-*` skills stay in the git-ignored `.claude/` folder.
- **Language:** English, with the wording and IDs of PRD v1.2.
- **Constraints:** no deadline announced (TODO/Unconfirmed); two students; no paid APIs, no cloud
  setup, no billing; nothing is committed or pushed without the team's approval.
- **Model policy:** automatic routing; Fable off; Codex is the independent reviewer.
- **Must never happen:** invented requirements, approvals, interviews or results; secrets or
  Firebase configuration files committed; PRD v1.2 silently changed.
- **Top risks:** (1) drift across 32 documents, mitigated by a script that checks FR, US and AC
  coverage; (2) cost and length, mitigated by Must-first batches with a review gate; (3) spec-kit
  templates asking for technical detail, mitigated by marking those parts as deferred to the
  technical plan.
- **Assumptions (accepted):** the main PRD's structure guides the feature PRD template because the
  lecturer gave no template.
- **Open questions:** course proposal approval (pending, Dr. Adnan Agbaria); feature PRD deadline
  (not announced).
- **Track:** Existing project, joining at stage 1 (Product). Stage 2 onwards waits for the remaining
  technical decisions (AI provider, libraries); stages 0 and 8 are skipped (course project, no market
  or launch).
- **Coverage:** all critical items answered by the team (PRD v1.2 and the Kickoff answers of 2026-12-03).
