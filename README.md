<div align="center">

<img src="docs/fixmycity-logo.jpg" alt="FixMyCity logo: a city skyline inside a gear with a wrench, a location pin and a check mark. Tagline: Report, Fix, Track" width="280">

# FixMyCity

**Report a problem in your city in one short form, and see exactly what happens next.**

A multilingual mobile app for reporting public-space issues (potholes, broken streetlights,
illegal dumping) with a photo, a location and an AI-suggested category, plus a transparent,
timestamped status history for every report.

[![Flutter CI](https://github.com/saeedkhoury/FixMyCity/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/saeedkhoury/FixMyCity/actions/workflows/flutter-ci.yml)
![Flutter](https://img.shields.io/badge/Flutter-3.47-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.13-0175C2?logo=dart&logoColor=white)
![Platforms](https://img.shields.io/badge/platforms-Android%20%7C%20iOS-lightgrey)
![Languages](https://img.shields.io/badge/languages-English%20%7C%20Arabic%20%7C%20Hebrew-blueviolet)
![Status](https://img.shields.io/badge/status-requirements%20phase-orange)

[Product requirements](docs/product/PRD.md) ·
[Wireframes](docs/product/wireframes) ·
[Decision register](docs/product/DECISION-REGISTER.md) ·
[Architecture](docs/architecture/ARCHITECTURE.md)

</div>

---

> [!NOTE]
> **Project status: requirements phase.** The Product Requirements Document is final
> (v1.0, [PDF](docs/product/FixMyCity-PRD-v1.0.pdf)) and the course proposal is awaiting approval. The application code is still the
> default Flutter scaffold; no features are implemented yet. Everything below describes the
> approved product design, not working software.

## Table of contents

- [Why FixMyCity](#why-fixmycity)
- [What it does](#what-it-does)
- [How the AI works](#how-the-ai-works)
- [Report lifecycle](#report-lifecycle)
- [Screens](#screens)
- [Principles](#principles)
- [Roadmap](#roadmap)
- [Getting started](#getting-started)
- [Repository structure](#repository-structure)
- [Documentation](#documentation)
- [Team](#team)

## Why FixMyCity

In Israel, residents usually report street problems by calling the municipal 106 call
centre. Public data shows this channel is widely used but uneven:

- **53%** of Israeli residents have contacted their local authority's call centre
  (Israel Democracy Institute, 2024).
- About **23%** of local authorities examined had **no call centre** in 2023, rising to about
  **58.5%** in Arab society (State Comptroller of Israel, 2025).
- In the authorities the State Comptroller audited in depth, handling times were often
  unmeasured or missed, and residents were rarely asked how their inquiry was handled.

FixMyCity explores a simple idea: a report should be **complete the first time** (photo,
location, category) and its progress should be **visible without a follow-up call**, in
Arabic, Hebrew or English. Full sources are listed in the
[PRD](docs/product/PRD.md#appendix-b--references).

> This version is a course project with a **simulated municipality**: team members act as
> municipal operators, and reports are not sent to any real authority.

## What it does

Anyone can open the app without an account: **Home** explains how reporting works and
**City Reports** shows what has been reported, as a limited public summary (category, status,
date, street or area, description; never photos, exact locations or names). An account is
needed only to report. Two signed-in roles share the app, and what each account can do is
enforced where the data is stored, not only hidden in the interface.

| Resident | Municipal Operator |
|---|---|
| Report an issue with 1 to 3 photos, a category and a location | See every report in one queue |
| Get an AI category suggestion from the first photo, then accept or change it | Open a report: photos, location, description, reporter's display name only |
| Give the location automatically, or type it if location access is refused | Move it through the allowed statuses |
| Follow each report's status, with a date and time on every change | Add a note for the resident; give a reason when rejecting |
| See an **Updated** marker when something changed | Changes are recorded in a history that cannot be edited |

**Must-have scope (MVP):** 16 features covering guest access and City Reports, accounts, reporting, photos, location,
tracking, the operator workflow, the AI category suggestion, the full history, and English,
Arabic and Hebrew with right-to-left layout.
**Should-have** (after the MVP works end to end): map pin, edit or withdraw before review,
duplicate suggestions, operator filters, category correction, priority, duplicate linking,
AI description suggestion, account deletion.
See [PRD Section 7](docs/product/PRD.md#7-product-scope-and-prioritisation) for the full
MoSCoW breakdown.

## How the AI works

The AI **suggests**; the resident **decides**. Reporting never depends on it.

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

- **Only the first photo** is analysed, with embedded metadata removed. No name, email,
  location or description is sent.
- The output is one of six categories or *No Suggestion*. No confidence percentage is shown.
- At most **two analyses per report**, each limited to **10 seconds**.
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
change is recorded with who made it and when.

## Screens

Low-fidelity wireframes from the PRD (all nine are in [`docs/product/wireframes`](docs/product/wireframes)):

<p align="center">
  <img src="docs/product/wireframes/WF-02-my-reports.svg" alt="My Reports" width="24%">
  <img src="docs/product/wireframes/WF-03-new-report-ai-suggestion.svg" alt="New Report with an AI suggestion" width="24%">
  <img src="docs/product/wireframes/WF-09-new-report-arabic-rtl.svg" alt="New Report in Arabic, right-to-left" width="24%">
  <img src="docs/product/wireframes/WF-08-update-status.svg" alt="Operator: Update Status" width="24%">
</p>

<p align="center"><sub>My Reports · New Report with an AI suggestion · Arabic right-to-left · Operator status update</sub></p>

## Principles

| | |
|---|---|
| **Human in control** | AI output is always a suggestion; manual reporting always works. |
| **Privacy by default** | Public list shows a summary only, private photos, metadata removed, operators never see contact details, minimal data sent to AI. |
| **Accessible** | 13 testable requirements: 4.5:1 contrast, 48×48 touch targets, 200% text size, screen-reader labels, reduced motion and transparency. |
| **Truly multilingual** | English, Arabic and Hebrew from the first version, with full right-to-left mirroring. |
| **Honest data** | Requirements are traceable to recorded decisions; no invented research, metrics or claims. |
| **Technology-neutral requirements** | The PRD says *what*; backend, AI provider and libraries are chosen separately and recorded. |

## Roadmap

- [x] Project foundation and documentation
- [x] Requirements discovery (7 rounds) and approved requirements baseline
- [x] PRD v1.0: 15 sections, 72 functional requirements, 27 user stories, 11 wireframes, PDF
- [ ] PRD submission on Moodle (team)
- [ ] Choose backend, AI provider and libraries (recorded as decisions)
- [ ] Accounts and role-based access
- [ ] Report creation: photos, location, category
- [ ] Operator workflow and status history
- [ ] AI category suggestion with manual fallback, plus evaluation
- [ ] Localisation (en / ar / he) and accessibility verification
- [ ] End-to-end testing on Android and iOS: **MVP complete**
- [ ] Should-have features, as time allows

## Getting started

**Prerequisites:** the [Flutter SDK](https://docs.flutter.dev/get-started/install)
(stable, 3.47 or later), plus an Android emulator or the iOS simulator.

```bash
git clone https://github.com/saeedkhoury/FixMyCity.git
cd FixMyCity
flutter pub get
flutter run
```

Quality checks (the same ones CI runs on every push and pull request):

```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```

## Repository structure

```text
FixMyCity/
├── lib/                      # Application source (currently the Flutter scaffold)
├── test/                     # Unit and widget tests
├── docs/
│   ├── product/              # PRD, decision register, wireframes
│   ├── architecture/         # Architecture and open technical decisions
│   ├── design/               # Design system: Liquid Glass direction, motion, RTL, accessibility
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
| [Product Requirements Document](docs/product/PRD.md) | Problem, users, scope, requirements, user stories, screens, data, NFRs, risks |
| [Decision register](docs/product/DECISION-REGISTER.md) | Every product decision with its status (verified, proposed, unconfirmed) |
| [Wireframes](docs/product/wireframes) | Nine greyscale sketches of the main screens |
| [Architecture](docs/architecture/ARCHITECTURE.md) | Layering, AI boundary, backend options (undecided) |
| [Design system](docs/design/DESIGN-SYSTEM.md) | Visual direction, motion, accessibility, RTL |
| [Git workflow](docs/process/GIT-WORKFLOW.md) | Branching, reviews and CI for a two-person team |
| [AI usage log](docs/course/AI-USAGE-LOG.md) | Transparent record of AI assistance in this project |
| [Handoff](HANDOFF.md) · [Changelog](CHANGELOG.md) | Current status and history |

## Team

| | |
|---|---|
| **Saeed Khoury** | Software Engineering student · Municipal Operator side |
| **Fadel Abu Shaen** | Software Engineering student · Resident side |

Built for the course **Developing Smart Mobile Apps with AI**, Kinneret College
(5787, Semester A), lecturer Dr. Adnan Agbaria.

AI-assisted development is used and disclosed in the [AI usage log](docs/course/AI-USAGE-LOG.md).

## Security

Never commit API keys, `.env` files, `google-services.json`, `GoogleService-Info.plist`,
keystores or signing files. AI provider keys live only on the server side, never in the app.

## License

Not yet chosen. All rights reserved by the authors until a license is added.
