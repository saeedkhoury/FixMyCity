<div align="center">

<img src="docs/fixmycity-logo.jpg" alt="FixMyCity logo: a city skyline inside a gear with a wrench, a location pin and a check mark. Tagline: Report, Fix, Track" width="260">

# FixMyCity

**Report a problem in your city in one short form, and see exactly what happens next.**

A multilingual mobile app for reporting public-space issues such as potholes, broken
streetlights and illegal dumping, with a photo, a location and an AI-suggested category,
and a timestamped status history for every report.

[![Flutter CI](https://github.com/saeedkhoury/FixMyCity/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/saeedkhoury/FixMyCity/actions/workflows/flutter-ci.yml)
![Flutter](https://img.shields.io/badge/Flutter-3.47-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.13-0175C2?logo=dart&logoColor=white)
![Platforms](https://img.shields.io/badge/platforms-Android%20%7C%20iOS-lightgrey)
![Languages](https://img.shields.io/badge/languages-English%20%7C%20Arabic%20%7C%20Hebrew-blueviolet)
![PRD](https://img.shields.io/badge/PRD-v1.2-success)
![Status](https://img.shields.io/badge/status-second%20submission-blue)

[**Product Requirements (PDF)**](docs/product/FixMyCity-PRD-v1.2.pdf) ·
[PRD source](docs/product/PRD.md) ·
[Wireframes](docs/product/wireframes) ·
[Decision register](docs/product/DECISION-REGISTER.md) ·
[Architecture](docs/architecture/ARCHITECTURE.md)

</div>

---

> [!NOTE]
> **Project status: second submission.** A working Flutter app (resident app and municipal CRM)
> implements 18 features, three of them new since Sprint 01, each with its own feature PRD. It is a course demonstration: the
> municipality is simulated, the data is synthetic, and sign-in and the AI are simulated.
> See [What works now](#what-works-now) and [Getting started](#getting-started).

## At a glance

| | |
|---|---|
| **Users** | Guest (no account) · Resident · Municipal Operator |
| **MVP** | 16 Must-have features |
| **Requirements** | 76 functional requirements · 30 user stories with 168 Given / When / Then acceptance criteria · 59 non-functional requirements |
| **Design** | 18 screens · 17 greyscale wireframes (every Must-have screen) · 5 diagrams (use case, flowchart, status, user flow, ERD) |
| **Languages** | English, Arabic and Hebrew, with full right-to-left layout |
| **AI** | Category suggestion from the first photo; the resident always decides |

## Table of contents

- [What works now](#what-works-now)
- [Why FixMyCity](#why-fixmycity)
- [How it works](#how-it-works)
- [Who can do what](#who-can-do-what)
- [What is public and what is private](#what-is-public-and-what-is-private)
- [How the AI works](#how-the-ai-works)
- [Report lifecycle](#report-lifecycle)
- [Screens](#screens)
- [Scope](#scope)
- [Principles](#principles)
- [Roadmap](#roadmap)
- [Getting started](#getting-started)
- [Repository structure](#repository-structure)
- [Documentation](#documentation)
- [Team](#team)

## What works now

Each feature has its own PRD with an **Implementation** section: what the app does, where the
code is, which tests cover it, and the known gaps.

### New in the second submission

| ID | Feature | Responsible student | Status | Documents |
|---|---|---|---|---|
| C-09 | Edit or withdraw a report while it is Submitted | Fdl Abo Shaheen | Implemented | [PRD](docs/product/features/C-09-edit-withdraw/PRD.md) · [PDF](docs/product/features/C-09-edit-withdraw/PRD.pdf) |
| C-07 | Choose the location with a pin on a map | Fdl Abo Shaheen | Implemented | [PRD](docs/product/features/C-07-map-pin/PRD.md) · [PDF](docs/product/features/C-07-map-pin/PRD.pdf) |
| C-05 | Automatic location from the device | Fdl Abo Shaheen | Implemented with stated gaps | [PRD](docs/product/features/C-05-automatic-location/PRD.md) · [PDF](docs/product/features/C-05-automatic-location/PRD.pdf) |

### Sprint 01

| ID | Feature | Responsible student | Status | Documents |
|---|---|---|---|---|
| C-02 | Profile: display name and language | Fdl Abo Shaheen | Implemented with stated gaps | [PRD](docs/product/features/C-02-profile/PRD.md) · [PDF](docs/product/features/C-02-profile/PRD.pdf) |
| C-03 | Create a report | Fdl Abo Shaheen | Implemented with stated gaps | [PRD](docs/product/features/C-03-create-report/PRD.md) · [PDF](docs/product/features/C-03-create-report/PRD.pdf) |
| C-04 | Photos: camera or library | Fdl Abo Shaheen | Implemented with stated gaps | [PRD](docs/product/features/C-04-photos/PRD.md) · [PDF](docs/product/features/C-04-photos/PRD.pdf) |
| C-06 | Manual location | Fdl Abo Shaheen | Implemented | [PRD](docs/product/features/C-06-manual-location/PRD.md) · [PDF](docs/product/features/C-06-manual-location/PRD.pdf) |
| C-08 | My Reports and Report Detail | Fdl Abo Shaheen | Implemented with stated gaps | [PRD](docs/product/features/C-08-my-reports/PRD.md) · [PDF](docs/product/features/C-08-my-reports/PRD.pdf) |
| C-10 | "Updated" status markers | Fdl Abo Shaheen | Implemented with stated gaps | [PRD](docs/product/features/C-10-status-indication/PRD.md) · [PDF](docs/product/features/C-10-status-indication/PRD.pdf) |
| C-24 | AI category suggestion (simulated AI) | Fdl Abo Shaheen | Implemented with stated gaps | [PRD](docs/product/features/C-24-ai-category/PRD.md) · [PDF](docs/product/features/C-24-ai-category/PRD.pdf) |
| C-32 | Liquid Glass style | Fdl Abo Shaheen | Implemented with stated gaps | [PRD](docs/product/features/C-32-liquid-glass/PRD.md) · [PDF](docs/product/features/C-32-liquid-glass/PRD.pdf) |
| C-13 | Guest access and public City Reports | Saeed Khoury | Implemented with stated gaps | [PRD](docs/product/features/C-13-guest-city-reports/PRD.md) · [PDF](docs/product/features/C-13-guest-city-reports/PRD.pdf) |
| C-15 | Operator report list | Saeed Khoury | Implemented with stated gaps | [PRD](docs/product/features/C-15-operator-list/PRD.md) · [PDF](docs/product/features/C-15-operator-list/PRD.pdf) |
| C-17 | Operator report detail | Saeed Khoury | Implemented with stated gaps | [PRD](docs/product/features/C-17-operator-detail/PRD.md) · [PDF](docs/product/features/C-17-operator-detail/PRD.pdf) |
| C-18 | Status updates with notes | Saeed Khoury | Implemented with stated gaps | [PRD](docs/product/features/C-18-status-updates/PRD.md) · [PDF](docs/product/features/C-18-status-updates/PRD.pdf) |
| C-19 | Rejection with a reason | Saeed Khoury | Implemented | [PRD](docs/product/features/C-19-rejection-reason/PRD.md) · [PDF](docs/product/features/C-19-rejection-reason/PRD.pdf) |
| C-28 | English, Arabic, Hebrew and right-to-left | Saeed Khoury | Implemented with stated gaps | [PRD](docs/product/features/C-28-languages-rtl/PRD.md) · [PDF](docs/product/features/C-28-languages-rtl/PRD.pdf) |
| C-29 | History and authorisation | Saeed Khoury | Implemented with stated gaps | [PRD](docs/product/features/C-29-history-authorisation/PRD.md) · [PDF](docs/product/features/C-29-history-authorisation/PRD.pdf) |

Demo-only parts: sign-in, the AI and the address lookup are simulated (the device position is real);
data is synthetic and kept in memory or by the local demo server, which accepts the account and
role that the app sends without checking them (see C-29). The other features in
[the feature index](docs/product/features/README.md) are not part of these submissions; some of
them (possible duplicates and linking them) already have demo functionality in the MVP. Details:
[MVP demo guide](docs/mvp/MVP-DEMO.md) · [CRM demo](docs/mvp/CRM-DEMO.md) ·
[technical handoff](docs/mvp/TECHNICAL-HANDOFF.md).

## Why FixMyCity

In Israel, residents usually report street problems by calling the municipal 106 call
centre. Public data shows this channel is widely used but uneven:

- **53%** of Israeli residents have contacted their local authority's call centre
  (Israel Democracy Institute, 2024).
- About **23%** of the local authorities examined had **no call centre** in 2023, rising to
  about **58.5%** in Arab society (State Comptroller of Israel, 2025).
- Three of the four authorities the State Comptroller audited in depth did not ask residents
  for feedback when handling ended.

FixMyCity explores a simple idea: a report should be **complete the first time** (photo,
location, category), and its progress should be **visible without a follow-up call**, in
Arabic, Hebrew or English. Full sources are in
[Appendix B of the PRD](docs/product/PRD.md#appendix-b--references).

> This version is a course project with a **simulated municipality**: team members act as
> municipal operators, and reports are not sent to any real authority. The app says so on
> its first screen.

## How it works

```mermaid
flowchart LR
    A(["Open the app<br/>no account needed"]) --> B["Home<br/>how it works, categories"]
    B --> C["City Reports<br/>what others reported"]
    B --> D{"New Report:<br/>signed in?"}
    D -- "No" --> E["Sign in or<br/>create an account"]
    E --> F
    D -- "Yes" --> F["Photo, category,<br/>location, description"]
    F --> G["Submit"]
    G --> H["Follow the status<br/>with date and time"]
```

1. **Look around without an account.** Home explains reporting; City Reports shows what has
   already been reported.
2. **Report.** Pressing New Report asks a guest to sign in or create an account, then opens
   one short form: 1 to 3 photos, a category (AI-suggested), the location and an optional
   description.
3. **Follow.** Every status change appears with its date and time, and an **Updated** marker
   shows what changed.
4. **Handle (operators).** Operators see every report, move it through the allowed statuses,
   and add notes the resident can read.

## Who can do what

Each account is offered only its own actions, and the app's report repository checks every
read and write against the account's role and ownership. In the Sprint 01 demo the server
believes the account and role that the app sends; real server-side identity comes with
Firebase Authentication ([C-29](docs/product/features/C-29-history-authorisation/PRD.md)).

| Guest | Resident | Municipal Operator |
|---|---|---|
| Open Home and City Reports | Everything a guest can do | See every report in one queue |
| Choose the language | Report an issue with 1 to 3 photos, a category and a location | Open a report: photos, location, description, reporter's display name only |
| Sign in or create an account | Accept or change the AI category suggestion | Move it through the allowed statuses |
| | Type the location if location access is refused | Add a note; give a reason when rejecting |
| | Follow each report's status and full history | Hide an unsuitable report from City Reports, with a reason |

## What is public and what is private

| Shown to everyone in City Reports | Never public |
|---|---|
| Category · current status · submission date | Photos |
| Street or area (no house number) | Exact location and coordinates |
| Description | Reporter's name, email or contact details |
| | Operator notes, rejection reasons, history |

Before submitting, the resident is told exactly which parts will be public. In the Sprint 01
demo, a stored photo is fetched by an unguessable address without a sign-in check (see C-29).

## How the AI works

The AI **suggests**; the resident **decides**. Reporting never depends on it.

This is the design in PRD v1.2. In the Sprint 01 MVP the AI is **simulated on the device** for
the sample photos: no photo is sent, and there is no relay and no daily limit yet
(see [C-24](docs/product/features/C-24-ai-category/PRD.md)).

```mermaid
flowchart LR
    A["Resident adds<br/>first photo"] --> B{"AI suggestions<br/>switched on?"}
    B -- "No" --> M["Choose category<br/>manually"]
    B -- "Yes" --> C["Photo sent through a server-side relay<br/>(metadata removed, no personal data)"]
    C --> D{"One of 6 categories<br/>within 10 seconds?"}
    D -- "Yes" --> E["Shown as 'AI Suggestion'<br/>Accept or choose another"]
    D -- "No / unavailable" --> M
    E --> F["Resident submits"]
    M --> F
```

- **Only the first photo** is analysed, with its embedded metadata removed. No name, email,
  location or description is sent.
- The output is one of six categories or *No Suggestion*. No confidence percentage is shown.
- At most **two analyses per report**, each limited to **10 seconds**, plus a daily limit per
  account enforced on the server.
- A one-time explanation comes before first use, and AI suggestions can be switched off in
  Settings.
- Planned evaluation: **120 labelled photographs**, with a provisional target of at least
  **80 of 100** correct in the five named categories.

## Report lifecycle

```mermaid
stateDiagram-v2
    state "In Review" as InReview
    state "In Progress" as InProgress
    [*] --> Submitted
    Submitted --> InReview : operator starts review
    InReview --> InProgress
    InReview --> Resolved
    InReview --> Rejected : reason required
    InProgress --> Resolved
    InProgress --> Rejected : reason required
    Submitted --> Withdrawn : resident (Should)
    InReview --> Duplicate : linked report (Should)
```

Opening a report never changes its status. Final statuses cannot be reopened, and every
change is recorded with who made it and when, in a history that cannot be edited.

## Screens

Low-fidelity wireframes from the PRD. All seventeen are in
[`docs/product/wireframes`](docs/product/wireframes).

<p align="center">
  <img src="docs/product/wireframes/WF-10-home-guest.svg" alt="Home for a guest" width="24%">
  <img src="docs/product/wireframes/WF-11-city-reports.svg" alt="City Reports" width="24%">
  <img src="docs/product/wireframes/WF-03-new-report-ai-suggestion.svg" alt="New Report with an AI suggestion" width="24%">
  <img src="docs/product/wireframes/WF-02-my-reports.svg" alt="My Reports" width="24%">
</p>
<p align="center"><sub>Home (guest) · City Reports · New Report with an AI suggestion · My Reports</sub></p>

<p align="center">
  <img src="docs/product/wireframes/WF-09-new-report-arabic-rtl.svg" alt="New Report in Arabic, right-to-left" width="24%">
  <img src="docs/product/wireframes/WF-06-operator-reports.svg" alt="Operator Reports" width="24%">
  <img src="docs/product/wireframes/WF-07-operator-report-detail.svg" alt="Operator Report Detail" width="24%">
  <img src="docs/product/wireframes/WF-08-update-status.svg" alt="Update Status" width="24%">
</p>
<p align="center"><sub>Arabic right-to-left · Operator Reports · Operator Report Detail · Update Status</sub></p>

## Scope

Prioritised with MoSCoW. See [PRD Section 7](docs/product/PRD.md#7-product-scope-and-prioritisation).

| Priority | Features |
|---|---|
| **Must (MVP)** | Accounts and sign-in · guest access and City Reports · report with photos, category, location · camera or photo library · automatic or typed location · My Reports with timestamped history · Updated markers · operator queue, detail and status updates · rejection with a reason · AI category suggestion with manual fallback · English, Arabic, Hebrew with right-to-left · full change history |
| **Should** | Map pin · edit or withdraw before review · duplicate suggestions · operator filters, category correction, priority and duplicate linking · AI description suggestion · account deletion · map view of City Reports |
| **Could** | Push notifications · operator summary counts · AI comparison of reports for duplicates · offline drafts |
| **Won't (this version)** | Real municipal integration · web dashboard · Google or Apple sign-in · AI priority recommendations · email verification |

## Principles

| | |
|---|---|
| **Human in control** | AI output is always a suggestion; manual reporting always works. |
| **Privacy by default** | Only a limited summary is public; photos are private and stripped of metadata (Sprint 01 demo: JPEG only, see C-04); operators never see contact details; minimal data is sent to AI. |
| **Accessible** | 13 testable requirements: 4.5:1 contrast, 48×48 touch targets, 200% text size, screen-reader labels, reduced motion and transparency. |
| **Truly multilingual** | English, Arabic and Hebrew from the first version, with full right-to-left mirroring. |
| **Honest data** | Requirements trace to recorded decisions; no invented research, metrics or claims. |
| **Technology-neutral requirements** | The PRD says *what*; backend, AI provider and libraries are chosen separately and recorded. |

## Roadmap

- [x] Project foundation and documentation
- [x] Requirements discovery and approved requirements baseline
- [x] PRD v1.2: 15 sections, 76 functional requirements, 30 user stories, 17 wireframes, PDF
- [x] PRD submission on Moodle
- [x] Feature PRDs and specifications for all 32 features and X-01
- [x] Sprint 01 MVP: accounts (simulated), guest access, report creation, operator workflow, status history, City Reports, simulated AI category suggestion, three languages with right-to-left
- [x] Second submission: edit or withdraw a report, map pin, real device position
- [ ] Choose the AI provider and libraries; connect Firebase (ADR-0001)
- [ ] Real AI evaluation, accessibility verification, native-speaker translation review
- [ ] End-to-end testing on Android and iOS: **MVP complete**
- [ ] Should-have features, as time allows

## Getting started

**Prerequisites:** the [Flutter SDK](https://docs.flutter.dev/get-started/install)
(stable, 3.47 or later), plus an Android emulator or the iOS simulator.

```bash
git clone https://github.com/saeedkhoury/FixMyCity.git
cd FixMyCity
flutter pub get
flutter run                      # the resident app (choose a simulator, a device or Chrome)
```

**Live demo with the app and the CRM in sync** (recommended for the presentation):

```bash
tool/demo.sh            # builds both for the web and starts the demo server on port 8091
tool/demo.sh --local    # the same, reachable from this computer only
```

It opens `http://localhost:8091/app/` (resident app) and `http://localhost:8091/crm/` (CRM).
The municipal CRM runs in the browser from the demo server (`/crm/`), so use `tool/demo.sh` to
try it. `flutter run -d chrome` runs the resident app on its own, with data in memory. On a
simulator, an emulator or a desktop build the resident app connects to the demo server, so
start `tool/demo.sh` first; on a real phone add `--dart-define=DEMO_SERVER=http://<this computer's address>:8091`.
The demo server has no real sign-in check: use `--local` unless phones on the same Wi-Fi need
it, and never expose it to the internet.

**Demo accounts** (synthetic; the Sign In screen has a "Fill in" button):

| Role | Email | Password |
|---|---|---|
| Resident | dana@example.com | resident123 |
| Operator | operator@example.com | operator123 |

Quality checks (the same ones CI runs on every push and pull request):

```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```

## Repository structure

```text
FixMyCity/
├── lib/                      # Flutter app: ui/, state/, domain/, data/, l10n/, crm/, server/
├── tool/                     # demo.sh and the local demo server
├── test/                     # Unit and widget tests
├── docs/
│   ├── product/              # PRD (Markdown and PDF), decision register, wireframes
│   ├── architecture/         # Architecture and open technical decisions
│   ├── design/               # Design system: visual direction, motion, RTL, accessibility
│   ├── course/               # Course requirements and AI usage log
│   └── process/              # Two-person Git workflow
├── .github/                  # CI workflow, pull request template, CODEOWNERS template
├── CLAUDE.md                 # Working agreements for AI-assisted development
├── HANDOFF.md                # Current status and next steps
└── CHANGELOG.md
```

## Documentation

| Document | What it contains |
|---|---|
| [PRD, PDF](docs/product/FixMyCity-PRD-v1.2.pdf) · [PRD, Markdown](docs/product/PRD.md) | Problem, users, scope, requirements, user stories, screens, data, NFRs, risks, milestones |
| [Decision register](docs/product/DECISION-REGISTER.md) | Every product decision with its status |
| [Wireframes](docs/product/wireframes) · [Diagrams](docs/product/diagrams) | Seventeen greyscale sketches, one for every Must-have screen; all five diagrams DG-01 to DG-05 as SVG |
| [Architecture](docs/architecture/ARCHITECTURE.md) | Layering, AI boundary, backend options (undecided) |
| [Design system](docs/design/DESIGN-SYSTEM.md) | Visual direction, motion, accessibility, RTL |
| [Git workflow](docs/process/GIT-WORKFLOW.md) | Branching, reviews and CI for a two-person team |
| [Sprint 01 submission](docs/course/SPRINT-01-SUBMISSION.md) | Features, responsible students and PDFs for the Sprint 01 submission |
| [Second submission](docs/course/SUBMISSION-2026-12-30.md) | The three new features and their PDFs |
| [AI usage log](docs/course/AI-USAGE-LOG.md) | Transparent record of AI assistance in this project |
| [Handoff](HANDOFF.md) · [Changelog](CHANGELOG.md) | Current status and history |

## Team

| Member | Responsibility |
|---|---|
| **Fdl Abo Shaheen** | Resident side: profile (C-02), creating a report (C-03), photos (C-04), automatic location (C-05), manual location (C-06), map pin (C-07), My Reports (C-08), editing and withdrawing (C-09), "Updated" markers (C-10), AI category suggestion (C-24), Liquid Glass style (C-32) |
| **Saeed Khoury** | Guest access and City Reports (C-13), Operator list (C-15), Operator detail (C-17), status updates (C-18), rejection reasons (C-19), languages and right-to-left (C-28), history and authorisation (C-29) |
| **Both** | Testing and reviewing each other's pull requests |

Built for the course **Developing Smart Mobile Apps with AI**, Kinneret College
(5787, Semester A). Lecturer: Dr. Adnan Agbaria. PRD assignment by Khalid Zoabi.

AI-assisted development is used and disclosed in the [AI usage log](docs/course/AI-USAGE-LOG.md).

## Security

Never commit API keys, `.env` files, `google-services.json`, `GoogleService-Info.plist`,
keystores or signing files. AI provider keys live only on the server side, never in the app.

## License

Not yet chosen. All rights reserved by the authors until a license is added.
