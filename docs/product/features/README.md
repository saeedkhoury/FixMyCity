# Feature PRDs and specifications

One readable feature PRD and one spec-kit specification for each feature of PRD v1.2, plus one
cross-cutting document (decisions D-136 to D-139 and later entries in the decision register).

## How the documents relate

1. **PRD v1.2** (`docs/product/PRD.md`, submitted) and the **decision register** are the source of truth.
2. The **specification** (`specs/<ID>-<slug>/spec.md`) governs implementation.
3. The **feature PRD** (`docs/product/features/<ID>-<slug>/PRD.md`) is the readable companion and is
   updated in the same change as its specification.
4. Each functional requirement and acceptance criterion of PRD v1.2 is owned by exactly one
   document (D-137); other documents reference it. FR-07 is owned by C-28 (D-138). Accessibility
   (US-24) and the non-functional requirements belong to X-01 (D-139).
5. Each feature is approved by Saeed, then opened as its own pull request and reviewed by Fdl.

Requirements only: technical plans and tasks start after the technical-plan stage (backend:
Firebase, ADR-0001; AI provider and libraries still open).

## Checking

`tools/prd_check/` checks this index and every feature document against PRD v1.2:

```bash
python3 tools/prd_check/prd_check.py coverage
python3 tools/prd_check/prd_check.py drift docs/product/features/*/PRD.md specs/*/spec.md
python3 tools/prd_check/prd_check.py inventory
python3 tools/prd_check/prd_check.py index        # add --write to regenerate this file
python3 -m unittest discover -s tools/prd_check
```

## Features

| ID | Feature | Priority | Owned FRs | Owned ACs | Folder |
|---|---|---|---|---|---|
| C-01 | Registration, sign-in, sign-out, password reset, simulation notice, end of session, account deletion on request | Must | FR-01 to FR-05, FR-71, FR-72, FR-74 | 16 | `C-01-accounts` |
| C-02 | Profile: display name and language | Must | FR-06 | 2 | `C-02-profile` |
| C-03 | Create a report: category, photo, location, optional description | Must | FR-09, FR-13, FR-16 to FR-20 | 16 | `C-03-create-report` |
| C-04 | Take photos with the camera or choose them from the photo library | Must | FR-10 to FR-12 | 6 | `C-04-photos` |
| C-05 | Automatic location when permission is granted | Must | FR-14 | 2 | `C-05-automatic-location` |
| C-06 | Manual location when location is refused, unavailable or wrong | Must | FR-15 | 4 | `C-06-manual-location` |
| C-08 | My Reports and Report Detail with timestamped history | Must | FR-34, FR-35, FR-37, FR-38 | 5 | `C-08-my-reports` |
| C-10 | In-app indication of status changes | Must | FR-36 | 1 | `C-10-status-indication` |
| C-13 | Guest access and the public City Reports list (limited summary), with Operator hiding | Must | FR-65 to FR-70 | 20 | `C-13-guest-city-reports` |
| C-15 | Operator report list | Must | FR-43 | 3 | `C-15-operator-list` |
| C-17 | Operator report detail | Must | FR-44, FR-45 | 3 | `C-17-operator-detail` |
| C-18 | Operator status updates with optional notes | Must | FR-46, FR-47, FR-49 to FR-51 | 9 | `C-18-status-updates` |
| C-19 | Rejection with a mandatory reason | Must | FR-48 | 2 | `C-19-rejection-reason` |
| C-24 | AI category suggestion from the photo, confirmed by the Resident, with manual fallback | Must | FR-08, FR-23 to FR-32 | 25 | `C-24-ai-category` |
| C-28 | English, Arabic and Hebrew with right-to-left support | Must | FR-07, FR-61 to FR-64 | 8 | `C-28-languages-rtl` |
| C-29 | History of status changes and Operator actions | Must | FR-58 to FR-60 | 10 | `C-29-history-authorisation` |
| C-07 | Adjust the location with a pin on a map | Should | FR-21 | 0 | `C-07-map-pin` |
| C-09 | Edit or withdraw a report while it is Submitted | Should | FR-39, FR-40 | 4 | `C-09-edit-withdraw` |
| C-12 | Possible-duplicate suggestions while creating a report | Should | FR-22 | 3 | `C-12-duplicate-suggestions` |
| C-14 | Self-service account deletion in Settings, with the effects defined in FR-74 | Should | FR-75 | 3 | `C-14-self-service-deletion` |
| C-16 | Operator filtering by status and category | Should | FR-52 | 1 | `C-16-operator-filter` |
| C-20 | Operator correction of the category | Should | FR-53 | 3 | `C-20-category-correction` |
| C-21 | Operator priority | Should | FR-54 | 1 | `C-21-operator-priority` |
| C-22 | Link duplicate reports | Should | FR-55 | 3 | `C-22-link-duplicates` |
| C-25 | AI-suggested description | Should | FR-33 | 4 | `C-25-ai-description` |
| C-27 | AI-suggested priority: the AI proposes Low, Medium or High for a report from its first photo, only when its owner agreed to AI analysis; the Operator decides | Should | FR-73 | 8 | `C-27-ai-priority` |
| C-31 | Map view of City Reports, at street or area level only | Should | FR-76 | 0 | `C-31-city-reports-map` |
| C-32 | "Liquid Glass" visual style: translucent, glass-like surfaces on navigation bars and sheets, as in recent Apple interfaces; a visual direction, never at the cost of accessibility or performance | Should | — | 0 | `C-32-liquid-glass` |
| C-11 | Push notifications on status changes | Could | FR-41 | 0 | `C-11-push-notifications` |
| C-23 | Operator summary counts | Could | FR-56 | 0 | `C-23-summary-counts` |
| C-26 | AI finds reports that show the same problem, even from a different angle, and proposes them to the Operator, who decides *(needs privacy rules, OQ-18)* | Could | FR-57 | 0 | `C-26-ai-duplicate-detection` |
| C-30 | Offline drafts, sent when a connection returns | Could | FR-42 | 0 | `C-30-offline-drafts` |
| X-01 | Cross-cutting: accessibility (US-24) and the non-functional requirements of PRD Section 13 | Must (applies to all) | — | 6 | `X-01-cross-cutting` |

Totals: 76 functional requirements and 168 acceptance criteria, each owned once.

## Features added after PRD v1.2

New scope from D-144 to D-161, which stay PROPOSED until both team members agree. These
features own no requirement of PRD v1.2; their documents have their own numbering.

| ID | Feature | Priority | Folder |
|---|---|---|---|
| C-33 | Served areas and coverage check | Should | `C-33-partner-areas-coverage` |
| C-34 | Operator area scoping | Should | `C-34-operator-area-scoping` |
| C-35 | Admin web app | Should | `C-35-admin-web-app` |

## Acceptance-criterion ownership by user story

| Story | Priority | Criteria and owner |
|---|---|---|
| US-01 Create and manage my account | Must | AC-01.1 to AC-01.4, AC-01.7, AC-01.8 → C-01; AC-01.5, AC-01.6 → C-02 |
| US-02 Sign in and reach my role's home screen | Must | AC-02.1 to AC-02.6 → C-01 |
| US-03 Reset my password | Must | AC-03.1 to AC-03.4 → C-01 |
| US-04 Use the application in my language | Must | AC-04.1 to AC-04.8 → C-28 |
| US-05 Report an issue with a photo, a category and a location | Must | AC-05.1 to AC-05.4, AC-05.6 → C-03; AC-05.5 → C-04 |
| US-06 Be told exactly what is missing | Must | AC-06.1, AC-06.2, AC-06.4, AC-06.5 → C-03; AC-06.3 → C-06 |
| US-07 Give the location when automatic detection is refused or fails | Must | AC-07.1, AC-07.3, AC-07.4 → C-06; AC-07.2, AC-07.5 → C-05 |
| US-08 Add a photo when access is refused or the photo cannot be used | Must | AC-08.1 to AC-08.5 → C-04 |
| US-09 Decide whether AI may analyse my photo | Must | AC-09.1 to AC-09.7 → C-24 |
| US-10 Get a category suggestion and stay in control | Must | AC-10.1 to AC-10.7 → C-24 |
| US-11 Continue when AI cannot help | Must | AC-11.1 to AC-11.6 → C-24 |
| US-12 Replace the first photo | Must | AC-12.1 to AC-12.5 → C-24 |
| US-13 Not lose my report on a bad connection | Must | AC-13.1 to AC-13.7 → C-03 |
| US-14 Follow my reports | Must | AC-14.1, AC-14.2, AC-14.4 to AC-14.6 → C-08; AC-14.3 → C-10 |
| US-15 See every submitted report | Must | AC-15.1, AC-15.5, AC-15.6 → C-15; AC-15.2 to AC-15.4 → C-17 |
| US-16 Move a report through its statuses | Must | AC-16.1 to AC-16.4 → C-18; AC-16.5 → C-29 |
| US-17 Reject a report with a reason | Must | AC-17.1, AC-17.2 → C-19; AC-17.3 → C-18 |
| US-18 Not overwrite another Operator's change | Must | AC-18.1 to AC-18.4 → C-18 |
| US-19 Keep every account within its permissions | Must | AC-19.1 to AC-19.9 → C-29 |
| US-20 Edit or withdraw before review starts | Should | AC-20.1 to AC-20.4 → C-09 |
| US-21 See whether my issue was already reported | Should | AC-21.1 to AC-21.3 → C-12 |
| US-30 Link a duplicate to the original | Should | AC-30.1 to AC-30.3 → C-22 |
| US-22 Correct, prioritise and filter | Should | AC-22.1, AC-22.3, AC-22.5 → C-20; AC-22.2 → C-21; AC-22.4 → C-16 |
| US-23 Get a description suggestion | Should | AC-23.1 to AC-23.4 → C-25 |
| US-28 See an AI-suggested priority | Should | AC-28.1 to AC-28.8 → C-27 |
| US-29 Delete my account myself | Should | AC-29.1 to AC-29.3 → C-14 |
| US-24 Use the application with assistive settings | Must | AC-24.1 to AC-24.6 → X-01 |
| US-25 Look around before creating an account | Must | AC-25.1 to AC-25.7 → C-13 |
| US-26 See what has been reported in the city | Must | AC-26.1 to AC-26.7 → C-13 |
| US-27 Hide an unsuitable report from City Reports | Must | AC-27.1 to AC-27.6 → C-13 |

## Known gaps carried from PRD v1.2

- Features with no acceptance criteria in PRD v1.2: C-07, C-31, C-32, C-11, C-23, C-26, C-30.
  Their specifications need acceptance scenarios written and approved by the team before
  they are planned; none are invented.
- C-32 (Liquid Glass) is defined by NFR-U4 only and owns no functional requirement.
