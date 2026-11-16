# FixMyCity

A Flutter mobile app that lets citizens report municipal problems (potholes, broken
streetlights, illegal dumping, …) with a photo and GPS location, get AI-assisted
classification and descriptions, see possible duplicate reports, and track report status.
A simulated municipal operator interface lets reports be reviewed and updated.

Built by two Software Engineering students for Dr. Adnan Agbaria's
*Developing Smart Mobile Apps with AI* course.

> **Status: Phase 0 — documentation only.** No application features are implemented yet,
> and the course proposal approval is **not yet confirmed**. The code is still the default
> Flutter scaffold.

## Planned features

| Priority | Feature |
|---|---|
| Must | Report a problem with photo, GPS location, and category; track report status; simulated operator view to review and update reports |
| Should | AI-assisted classification and description (user confirms); possible-duplicate suggestions; full Arabic and Hebrew translations with RTL (the app is built localization-ready for English, Arabic, and Hebrew from the start); Liquid Glass UI with accessibility fallbacks |
| Stretch | Map view and clustering; status-change notifications; report upvotes; operator analytics |

Scope is intentionally limited to what two students can deliver in a 13-week course.
See [`docs/product/PRD.md`](docs/product/PRD.md).

## Design principles

- **Apple-inspired Liquid Glass** visual direction with smooth, interruptible animations
  and accessible fallbacks ([`docs/design/DESIGN-SYSTEM.md`](docs/design/DESIGN-SYSTEM.md)).
- **Multilingual and RTL** — English, Arabic, Hebrew.
- **Privacy and security by default** — minimal data, in-context permissions, no secrets in the app.
- **Responsible AI** — AI suggests, the user decides; confidence shown; manual fallback always available.

## Tech

- Flutter 3.47 / Dart `^3.13`
- Backend: **undecided** (Firebase and Supabase are under consideration; see
  [`docs/architecture/ARCHITECTURE.md`](docs/architecture/ARCHITECTURE.md))
- Testing: Flutter unit, widget, and integration tests (planned)
- CI: GitHub Actions — format, analyze, test; no deployment (`.github/workflows/flutter-ci.yml`)

## Getting started

Prerequisites: [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable).

```bash
flutter pub get
flutter run
```

Quality checks:

```bash
dart format .
flutter analyze
flutter test
```

## Documentation

| Document | Description |
|---|---|
| [`CLAUDE.md`](CLAUDE.md) | Working agreements and ECC workflow for AI-assisted development |
| [`HANDOFF.md`](HANDOFF.md) | Current status and next steps |
| [`CHANGELOG.md`](CHANGELOG.md) | Change history |
| [`docs/course/COURSE-REQUIREMENTS.md`](docs/course/COURSE-REQUIREMENTS.md) | Verified course info and open items |
| [`docs/course/AI-USAGE-LOG.md`](docs/course/AI-USAGE-LOG.md) | Log of AI assistance |
| [`docs/product/PRD.md`](docs/product/PRD.md) | Draft product requirements |
| [`docs/architecture/ARCHITECTURE.md`](docs/architecture/ARCHITECTURE.md) | Architecture and open decisions |
| [`docs/design/DESIGN-SYSTEM.md`](docs/design/DESIGN-SYSTEM.md) | Design system |
| [`docs/process/GIT-WORKFLOW.md`](docs/process/GIT-WORKFLOW.md) | Two-person Git workflow and CI |

## Security note

Never commit API keys, `.env` files, `google-services.json`, `GoogleService-Info.plist`,
or keystores.

## License

TODO — to be decided by the team (and course policy, if any).
