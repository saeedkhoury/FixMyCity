# Sprint 01 submission — FixMyCity

Course: Developing Smart Mobile Apps with AI (Sprint 01 brief by Khalid Zoabi).
Deadline: Tuesday 15 December 2026, 23:59, on Moodle (team submission).

## Project and team

| | |
|---|---|
| **Project** | FixMyCity — report a problem in public space with a photo, a location and an AI-suggested category, and follow its status |
| **Team** | Saeed Khoury · Fdl Abo Shaheen |
| **GitHub repository** | https://github.com/saeedkhoury/FixMyCity (must be **public** before submitting; check the link in an Incognito window) |
| **Run instructions** | [README → Getting started](../../README.md#getting-started) |

## Features and responsibilities

Each feature has its own PRD (Markdown and PDF) with an **Implementation (Sprint 01)** section
that lists what the app does, where the code is, which tests cover it, and the known gaps.
"Implemented with stated gaps" means the feature works in the app and each requirement it does
not yet fully meet is named in that section.

| # | ID | Feature | Responsible student | Status | PRD (PDF) |
|---|---|---|---|---|---|
| 1 | C-02 | Profile: display name and language | Fdl Abo Shaheen | Implemented with stated gaps | `docs/product/features/C-02-profile/PRD.pdf` |
| 2 | C-03 | Create a report | Fdl Abo Shaheen | Implemented with stated gaps | `docs/product/features/C-03-create-report/PRD.pdf` |
| 3 | C-04 | Photos: camera or photo library | Fdl Abo Shaheen | Implemented with stated gaps | `docs/product/features/C-04-photos/PRD.pdf` |
| 4 | C-06 | Manual location | Fdl Abo Shaheen | Implemented | `docs/product/features/C-06-manual-location/PRD.pdf` |
| 5 | C-08 | My Reports and Report Detail with history | Fdl Abo Shaheen | Implemented with stated gaps | `docs/product/features/C-08-my-reports/PRD.pdf` |
| 6 | C-10 | "Updated" status markers | Fdl Abo Shaheen | Implemented with stated gaps | `docs/product/features/C-10-status-indication/PRD.pdf` |
| 7 | C-24 | AI category suggestion (simulated AI) | Fdl Abo Shaheen | Implemented with stated gaps | `docs/product/features/C-24-ai-category/PRD.pdf` |
| 8 | C-32 | Liquid Glass visual style | Fdl Abo Shaheen | Implemented with stated gaps | `docs/product/features/C-32-liquid-glass/PRD.pdf` |
| 9 | C-13 | Guest access and public City Reports | Saeed Khoury | Implemented with stated gaps | `docs/product/features/C-13-guest-city-reports/PRD.pdf` |
| 10 | C-15 | Operator report list | Saeed Khoury | Implemented with stated gaps | `docs/product/features/C-15-operator-list/PRD.pdf` |
| 11 | C-17 | Operator report detail | Saeed Khoury | Implemented with stated gaps | `docs/product/features/C-17-operator-detail/PRD.pdf` |
| 12 | C-18 | Status updates with notes | Saeed Khoury | Implemented with stated gaps | `docs/product/features/C-18-status-updates/PRD.pdf` |
| 13 | C-19 | Rejection with a mandatory reason | Saeed Khoury | Implemented | `docs/product/features/C-19-rejection-reason/PRD.pdf` |
| 14 | C-28 | English, Arabic, Hebrew and right-to-left | Saeed Khoury | Implemented with stated gaps | `docs/product/features/C-28-languages-rtl/PRD.pdf` |
| 15 | C-29 | History and authorisation | Saeed Khoury | Implemented with stated gaps | `docs/product/features/C-29-history-authorisation/PRD.pdf` |

Fdl Abo Shaheen: 8 features. Saeed Khoury: 7 features. The brief requires at least three per
student.

The other 18 feature PRDs (C-01, C-05, C-07, C-09, C-11, C-12, C-14, C-16, C-20 to C-23, C-25 to
C-27, C-30, C-31 and X-01) describe features planned for later sprints and are not part of this
submission; some of them (withdrawing a report, possible duplicates and linking them) already
have demo functionality in the MVP.

## Before submitting (checklist)

- [ ] Repository set to **Public**; the link opens in an Incognito window.
- [ ] The MVP pull request (#38) is approved by Fdl and merged into `main`.
- [ ] Each student's own commits are visible for their features in the GitHub history.
- [ ] `flutter pub get`, `flutter analyze` and `flutter test` pass on `main`; the app runs.
- [ ] The 15 PDFs above are uploaded to Moodle with this table, the project name, the team and the repository link.
- [ ] No passwords, API keys or other secrets in the repository (the demo accounts are synthetic).

## Notes

- The municipality is simulated: reports go to no real authority. Data is synthetic; sign-in,
  the device position, the AI and the address lookup are simulated for this sprint, and the
  local demo server accepts the account and role that the app sends (see C-29).
- AI assistance is disclosed in [`AI-USAGE-LOG.md`](AI-USAGE-LOG.md).
