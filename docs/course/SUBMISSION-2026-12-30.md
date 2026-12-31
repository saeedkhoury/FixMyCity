# Second submission — FixMyCity

Course: Developing Smart Mobile Apps with AI. Due 31 December 2026 at midnight, on Moodle (team submission).

## Project and team

| | |
|---|---|
| **Project** | FixMyCity — report a problem in public space with a photo, a location and an AI-suggested category, and follow its status |
| **Team** | Saeed Khoury · Fdl Abo Shaheen |
| **GitHub repository** | https://github.com/saeedkhoury/FixMyCity |
| **Run instructions** | [README → Getting started](../../README.md#getting-started) |

## New features and responsibilities

None of these three was part of the first submission. Each has its own PRD, with an **Implementation**
section that lists what the app does, where the code is, which tests cover it and the known gaps.

| # | ID | Feature | Responsible student | Status | PRD (PDF) |
|---|---|---|---|---|---|
| 1 | C-09 | Edit or withdraw a report while it is Submitted | Fdl Abo Shaheen | Implemented | `docs/product/features/C-09-edit-withdraw/PRD.pdf` |
| 2 | C-07 | Choose the location with a pin on a map | Fdl Abo Shaheen | Implemented | `docs/product/features/C-07-map-pin/PRD.pdf` |
| 3 | C-05 | Automatic location from the device | Fdl Abo Shaheen | Implemented with stated gaps | `docs/product/features/C-05-automatic-location/PRD.pdf` |

## Before submitting (checklist)

- [ ] The pull requests are reviewed by Saeed and merged into `main`.
- [ ] `flutter pub get`, `flutter analyze` and `flutter test` pass on `main`; the app runs.
- [x] The three features are tried on the Android emulator (2026-12-30 and 2026-12-31); the results are written in the PRDs.
- [ ] Optional: the three features are tried on a real phone.
- [ ] The repository link opens in an Incognito window.
- [ ] The three PDFs, the project name, the team, the repository link and the table above are on Moodle.

## Notes

- The municipality is simulated: reports go to no real authority. Data is synthetic, and sign-in and the
  AI are simulated. The device position and the street map are real.
- AI assistance is disclosed in [`AI-USAGE-LOG.md`](AI-USAGE-LOG.md).
