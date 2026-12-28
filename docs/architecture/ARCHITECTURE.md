# Architecture — FixMyCity

**Status: DRAFT, partly built.** The MVP in `main` follows the principles below with a simpler layout
(section 2). The Firebase part is decided but not built. Decisions marked *Open* must be recorded here
(and in `CHANGELOG.md`) when made.

## 1. Principles
- Keep it simple enough for two students in ~13 weeks (KISS, YAGNI).
- UI and tests must be able to progress **without** a chosen backend (repository interfaces + fakes).
- Immutable state, small files (<800 lines), feature-first organization.
- AI is behind an interface; the app works without it.

## 2. Layout

**What exists today (MVP):**

```
lib/
  main.dart, app.dart   # resident app
  main_crm.dart, crm/   # municipal CRM
  server/               # local demo server
  domain/               # models and rules
  data/                 # repository, gateways, AI, location, photo metadata
  state/                # AppState and the New Report controller
  l10n/                 # English, Arabic and Hebrew texts
  ui/                   # theme, widgets, screens
```

**Proposed for the product (feature-first):**

```
lib/
  main.dart
  app/                  # app widget, routing, theme, locale wiring
  core/                 # shared: errors, result types, utils, constants, permissions
  l10n/                 # ARB files (en, ar, he) -> generated localizations
  design/               # Liquid Glass tokens + reusable glass widgets
  features/
    reports/            # create / list / detail / status timeline
      data/             # repository impls, DTOs, data sources
      domain/           # entities, repository interfaces, use cases
      presentation/     # screens, widgets, state
    ai_assist/          # classification, description, duplicate suggestions
    operator/           # simulated operator interface
test/
  unit/  widget/        # mirrors lib/
integration_test/       # end-to-end flows (planned)
```

The exact folder names may change during Phase 1; the dependency rule should not:
`presentation → domain ← data`. Domain depends on nothing Flutter-specific.

## 3. State management — *Open for the product*
The MVP uses Flutter's own `ChangeNotifier` with an inherited `AppScope`; no package is needed.
Candidates if it no longer fits: Riverpod (testable, compile-safe), BLoC/Cubit, Provider. Choose one
and use it everywhere.

## 4. Data and backend — *Decided: Firebase (2026-12-03)*

**Decision:** Firebase — Authentication (email and password), Cloud Firestore, Cloud Storage and
Cloud Functions — recorded in [ADR-0001](adr/0001-backend-firebase.md) and the decision register
(D-135). The Blaze plan is required; the team creates the project and billing account at setup.
Nothing is created or configured yet, and no Firebase package is installed. PRD v1.2 stays
technology-neutral.

The options that were compared before the decision:

| Option | Pros | Cons / questions |
|---|---|---|
| Firebase (Auth, Firestore, Storage, Cloud Functions) | Mature Flutter SDK, quick start, offline cache | Vendor lock-in; Firestore security rules learning curve; billing for functions; config files contain project IDs (not secrets, but keep out of docs) |
| Supabase (Auth, Postgres, Storage, Edge Functions) | SQL + row-level security, open source | Fewer Flutter conveniences; offline support is DIY; RLS must be designed carefully |
| Other / local-only mock for demo | Zero setup | Not realistic; no multi-user |

**Decision criteria:** course constraints (TODO/Unconfirmed), team familiarity, free-tier fit,
auth + image storage + geo-query needs, ability to host an AI proxy function.

Keep `ReportRepository`, `ImageStorage`, and `AuthService` interfaces with in-memory fakes, so UI
and domain tests run without Firebase; Firebase adapters are tested against the Firebase Local
Emulator Suite.

### Areas and roles — *Proposed (2026-12-23)*

Recorded in [ADR-0002](adr/0002-admin-app-and-area-scoping.md) and D-144 to D-161. Nothing here is
built. It becomes a decision when both team members agree.

| Data | New fields | Written by |
|---|---|---|
| Area | names in three languages, border, open or closed | Cloud Function, for a Platform Admin |
| Operator account | assigned areas, on or off | Cloud Function, for a Platform Admin |
| Report | its area (never changes), and whether it came from the position or the Resident's choice | Cloud Function, at submission |
| Admin record | who, what, previous and new values, when | Cloud Function, together with the change |

| Role | Reports: read | Reports: change | Operators and areas |
|---|---|---|---|
| Guest | City Reports fields only | No | No |
| Resident | Own reports; City Reports fields of others | Own, as FR-39 and FR-40 allow | No |
| Operator | Reports of the assigned areas | Reports of the assigned areas, as FR-46 to FR-55 allow | No |
| Platform Admin | All reports | No (closing an area makes the service reject its unfinished reports, D-161) | Yes |

**How the rule is enforced**

- Security rules read the Operator's own account on each request, so removing an area or turning the
  account off applies at once.
- Rules refuse a query that could return a report of another area. Each query asks for the assigned
  areas itself.
- Clients cannot create reports directly: a Cloud Function checks the place and sets the area.
- History and photos follow the rule of their report.
- Emulator tests with two Operators of different areas prove that lists, counts, photos, links and
  updates do not cross areas ([C-34](../../specs/C-34-operator-area-scoping/spec.md)).

The admin web app is a third entry point in this repository and is built separately from the
resident app and the Operator console ([C-35](../../specs/C-35-admin-web-app/spec.md)).

## 5. AI boundary

```
UI → AiAssistService (interface) → [provider adapter] → backend/proxy → AI provider
```

- The app never holds AI provider keys. Calls go through a backend/proxy (so key + rate limits live server-side).
- Interface methods (draft): `classify(image) → Suggestion{category | noSuggestion}`, `describe(image, category) → Suggestion{text}`, `findDuplicates(report) → List<Candidate>`.
- All results are *suggestions* without any confidence value shown (PRD FR-25); the UI requires user confirmation.
- Timeouts, retries, and a manual fallback are mandatory. Failures never block report creation.
- Model/service choice: *Open*. How it is chosen: [ADR-0003](adr/0003-ai-provider.md) and the
  [evaluation plan](../process/AI-EVALUATION-PLAN.md).
- In the MVP: `AiGuard` in `lib/data/ai_service.dart` stands in front of any provider. No connection, an
  error or no answer within 10 seconds becomes "No Suggestion".
- Duplicate detection start simple: same category + distance threshold + time window, optionally text/image similarity later.

## 6. Cross-cutting concerns

**Localization / RTL:** Flutter `gen-l10n` with ARB files for `en`, `ar`, `he`; `flutter_localizations`
and `intl` (to be added in Phase 1). Use `EdgeInsetsDirectional`, `AlignmentDirectional`,
`TextDirection`-aware icons. Test layouts in both directions.

**Security & privacy:** secrets via build-time config / backend only; input validation at boundaries;
EXIF/GPS stripped from stored images unless consented; least-privilege backend rules; no sensitive data in logs.

**Error handling:** typed failures (no silent catches); user-friendly messages in UI; detailed logs only on the server side.

**Testing strategy**

| Level | Scope | Tooling |
|---|---|---|
| Unit | domain logic, repositories (with fakes), AI adapters | `flutter_test`, `mocktail` (to add) |
| Widget | screens/components, LTR + RTL, text scale, semantics | `flutter_test` |
| Integration | create report → track status; operator update | `integration_test` (to add) |
| Golden (optional) | design-system components | `flutter_test` goldens |

Coverage target: 80% for domain/data logic.

## 7. Dependencies
Installed: `flutter_localizations`, `cupertino_icons`, `http`, `image_picker`, `flutter_map`, `latlong2`,
`geolocator` (D-169). Planned: Firebase packages, `integration_test`. Add one at a time with
justification.

## 8. Decision log

| Date | Decision | Status |
|---|---|---|
| 2026-11-01 | Backend undecided; Firebase and Supabase documented as options | Superseded |
| 2026-12-03 | Backend: Firebase (Auth, Firestore, Storage, Cloud Functions), Blaze plan set up later by the team ([ADR-0001](adr/0001-backend-firebase.md)) | Accepted |
| 2026-11-01 | Feature-first layout, repository interfaces | Proposed |
| — | State management | Open (the MVP uses `ChangeNotifier`) |
| 2026-12-27 | How the AI provider is chosen ([ADR-0003](adr/0003-ai-provider.md)); the provider itself is open | Proposed |
| 2026-12-27 | Device position with `geolocator` 14.2.0 (D-169) | Proposed |
| 2026-12-07 | CRM map: `flutter_map` + `latlong2` with OpenStreetMap tiles (free, no key or billing). Operator areas are defined in code only (`service_area.dart`). MVP serves Tiberias only. Public OSM tile servers are for demo/small use; a roll-out needs a paid or self-hosted tile source (`MAP_TILES` define). Google Maps not used (needs billing and a key). | Decided (Saeed) |
| 2026-12-23 | Areas with borders, Operators limited to their areas, Platform Admin role, admin web app in this repository ([ADR-0002](adr/0002-admin-app-and-area-scoping.md)). It would replace the code-only areas of 2026-12-07 when built | Proposed |
