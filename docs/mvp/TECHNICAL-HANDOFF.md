# FixMyCity — technical handoff: MVP app and municipal CRM

Date: 3 December 2026, updated 27 December 2026 · merged into `main` · Flutter 3.47.9 / Dart 3.13

This document is for whoever continues the code. It explains what was built, how the parts fit,
where everything lives, how to run and test it, what is simulated, and what is still open.
User-facing guides: [`MVP-DEMO.md`](MVP-DEMO.md) (app, validation against the PRD) and
[`CRM-DEMO.md`](CRM-DEMO.md) (live demo and presentation script).

---

## 1. What exists

| Part | What it is | Entry point |
|---|---|---|
| **Resident / Operator app** | Flutter app (iOS, Android, web): the PRD v1.2 core journey for Guest, Resident and Operator, look of mockups MK-01 to MK-17, English / Arabic / Hebrew with RTL | `lib/main.dart` |
| **Municipal CRM** | Flutter web console for the municipality / 106 service: inbox, live NEW alerts, counters, filters, report detail, status updates, duplicates, hide from City Reports | `lib/main_crm.dart` |
| **Demo server** | Local `dart:io` server (no packages). Single shared in-memory store for the app and the CRM; serves both web builds; reuses the app's own rules | `tool/demo_server.dart` → `lib/server/demo_server.dart` |

Everything uses **synthetic data** (workshop rule). Nothing is deployed; there is no real backend,
AI service, GPS or authentication yet.

Built in two parallel sessions on the same branch: one built the app, CRM, server and security
fixes; the other added duplicate reports, operator priority by duplicate count, the logo and
launcher icons, a floating "Liquid Glass" navigation bar, and moved the language switch to
Settings. Both sets of changes are in the working tree and pass the same test suite.

## 2. Quick start

```bash
cd ~/Developer/FixMyCity
flutter pub get
flutter test                 # 284 tests
flutter analyze              # no issues
tool/demo.sh                 # builds both web apps and starts the server on :8091
```

| URL | What |
|---|---|
| `http://localhost:8091/` | Landing page with two links |
| `http://localhost:8091/app/` | Resident app (narrow window or phone) |
| `http://localhost:8091/crm/` | Municipal CRM (full screen) |
| `http://<laptop-IP>:8091/app/` | Phone on the same Wi-Fi (printed by the server) |

Other ways to run:

- App alone, in memory (no server): `flutter run -d chrome` or a simulator.
- App on the iOS simulator against the server:
  `flutter run --dart-define=DEMO_SERVER=http://localhost:8091`
  (Android emulator: `http://10.0.2.2:8091`).
- Server only, this computer only: `dart run tool/demo_server.dart --local [--port 8091]`.

Demo accounts (synthetic test values, defined in `lib/data/seed_data.dart`, "Fill in" buttons on
both sign-in screens): Resident `dana@example.com` / `resident123`, Operator
`operator@example.com` / `operator123`. Other residents exist only as report owners.

## 3. Architecture

```
┌──────────────────────── Flutter (lib/) ─────────────────────────┐
│  ui/screens/* (app)        crm/* (CRM console)                  │
│        │ read (sync)            │ read (sync)                   │
│        ▼                        ▼                               │
│   state/AppState ── gateway ──► data/ReportGateway              │
│   (session, language,           ├─ LocalGateway  (in memory)    │
│    AI consent, markers)         └─ RemoteGateway (HTTP + poll)  │
│                                        │ cache: ReportRepository│
│   domain/ (models, rules) ◄── used by everything, pure Dart     │
└────────────────────────────────────────┼────────────────────────┘
                                         │ JSON over HTTP
                              ┌──────────▼───────────┐
                              │ server/DemoServer    │  dart:io
                              │  ReportRepository    │  same rules
                              │  photos (in memory)  │  as the app
                              └──────────────────────┘
```

**Principles**

- **Reads are synchronous from a cache; writes go through the gateway.** Screens call
  `state.repository.*` (the cache, a `ReportRepository`) to read, and `state.gateway.*`
  (`Future`s) to change data. With `LocalGateway` the cache *is* the store.
- **One rule set.** `lib/domain/` and `lib/data/report_repository.dart` are pure Dart (no Flutter
  import), so the server runs exactly the same permission and status checks as the app.
- **Permissions are checked where the data lives (FR-60).** Every repository method checks role
  and ownership and throws `RepoException(RepoError.notAllowed)`; screens hide actions too, but
  that is never the only protection.
- **Immutable domain objects.** `Report.copyWith` returns a new object and bumps `version`.
- **State management:** `ChangeNotifier` + `InheritedNotifier` (`AppScope`); no package.

## 4. Code map

| Path | Lines | Responsibility |
|---|---|---|
| `lib/main.dart` | 21 | App entry; picks Local or Remote state (`demoServerAddress()`) |
| `lib/main_crm.dart` | 22 | CRM entry; always Remote (same origin, `DEMO_SERVER`, or `localhost:8091`) |
| `lib/app.dart` | 110 | `createDemoState`, `createRemoteState`, `demoServerAddress`, `FixMyCityApp` (pops to root on sign-out) |
| `lib/domain/models.dart` | 286 | `Report`, `HistoryEntry`, `AiRecord`, `ReportPhoto`, `AppUser`, `PublicReport`, `ReportDraft`, `DuplicateCandidate`, `IssueGroup`, `PriorityLevel` |
| `lib/domain/rules.dart` | 83 | Limits, status transitions (FR-46/49), draft validation (FR-17), account field rules |
| `lib/data/report_repository.dart` | 354 | Store + permission checks: submit (idempotent per user), status change (stale check), hide/show, rename, duplicates, priority groups, sync helpers (`visibleTo`, `replaceAll`, `upsert`) |
| `lib/data/report_gateway.dart` | 386 | `ReportGateway` interface, `LocalGateway`, `RemoteGateway` (polling, writes, uploads, offline errors) |
| `lib/data/report_json.dart` | 179 | JSON codec shared by client and server |
| `lib/data/auth_service.dart` | 78 | Simulated accounts (in memory, per client) |
| `lib/data/ai_service.dart` | 45 | `SimulatedAiService` (fixed answer per sample photo, 10 s limit) |
| `lib/data/seed_data.dart` | 299 | Demo accounts, sample photos, nine seed reports (R-1…R-9; R-6…R-9 are duplicates) |
| `lib/state/app_state.dart` | 172 | Session, language, AI consent (reset per account), "Updated" markers |
| `lib/state/new_report_controller.dart` | 223 | New Report form logic: AI rules FR-24 to FR-30, validation, draft |
| `lib/l10n/strings*.dart` | ~900 | Text maps EN / AR / HE; `Strings.t()`, dates with digits 0–9 |
| `lib/ui/theme.dart`, `widgets.dart` | 98, 628 | Palette, theme, shared widgets (cards, pills, status chips, photo tile, `userText` bidi isolate) |
| `lib/ui/glass_nav_bar.dart`, `priority_widgets.dart` | 163, 177 | Floating navigation bar; priority badges |
| `lib/ui/screens/*.dart` | ~2 900 | App screens (Home, City Reports, My Reports, auth, Settings, New Report + parts, duplicates suggestions, Report Detail, Operator screens, shell) |
| `lib/crm/crm_app.dart` | 180 | CRM app, operator-only sign-in, brand |
| `lib/crm/crm_console.dart` | 802 | Layout, sync badge, counters, filters, table, NEW detection |
| `lib/crm/crm_detail.dart` | 447 | Report panel: photos, reporter, location, AI, actions, duplicate picker, history |
| `lib/server/demo_server.dart` | 486 | HTTP API, static files, photo store, EXIF stripping |
| `tool/demo_server.dart`, `tool/demo.sh` | 33, 12 | Run the server; build both web apps and start it |

## 5. Data model (key fields)

`Report`: `id` (`R-1`…, new ones from `R-100`), `ownerId`, `ownerName` (display name only),
`photos` (1–3 `ReportPhoto`), `category` (6 values, FR-13), `locationText` (typed, shown as text
only) and/or `coordinates`, `streetOrArea` (public, no house number, FR-68), `description`
(≤ 500), `status` (7 values), `submittedAt`, `history` (append-only `HistoryEntry` list),
`ai` (`AiRecord`: suggested category, time, accepted, submitted category — FR-32), `hidden`
(FR-70), `version` (increments on every change, FR-50), `duplicateOf` (id of the original).

`ReportPhoto`: either a **sample** (`scene`, `aiCategory`, drawn by `PhotoTile`) or an
**uploaded** photo (`url` = `/api/photos/<32-hex id>`).

`PublicReport` (City Reports): category, status, date, street, description — **no** photos,
coordinates, typed location, owner, notes or history (FR-67).

JSON dates are UTC ISO-8601 (`2026-12-03T10:05:00.000Z`); enums are sent by name.

## 6. Sync protocol (demo server API)

| Method and path | Body / query | Who | Result |
|---|---|---|---|
| `GET /api/state` | `?uid=&role=&rev=` | anyone | `{rev, reports, public}` or `{rev, unchanged:true}`. Operators get all reports, a Resident only their own, a Guest none; everyone gets the public summaries |
| `POST /api/reports` | `{user, draft}` | Resident | `{report}`; idempotent per `user.id` + `draft.submissionId` (FR-19) |
| `POST /api/duplicates` | `{user, category, street}` | Resident | possible duplicates for the form |
| `POST /api/reports/<id>/status` | `{user, seenVersion, to, note, reason}` | Operator | `{report}`; refuses wrong transitions, final statuses, missing reason, stale `seenVersion` |
| `POST /api/reports/<id>/hidden` | `{user, hidden, reason}` | Operator | `{report}` |
| `POST /api/users/rename` | `{user}` | the user | renames the owner on their reports (2–40 chars) |
| `POST /api/photos` | raw bytes, `image/jpeg│png│webp`, ≤ 8 MB | anyone | `{id, url}`; hidden data removed (JPEG, PNG and WebP) |
| `GET /api/photos/<id>` | — | anyone with the id | the image |
| `POST /api/reset` | `{user}` | Operator | demo data back to the seed |

Errors: JSON `{error: <RepoError name or code>}` with 403 (rule refused), 400 (bad input),
413 (too large), 415 (wrong type / not JSON / unreadable JPEG), 507 (photo store full).

**Client behaviour (`RemoteGateway`)**

- Polls `/api/state` every **1.5 s**; `rev` (starts from the server clock) avoids resending
  unchanged data. Only one request at a time; callers wait for the running one.
- `setViewer(user)` on sign-in/out: clears the cache, bumps a **generation**; answers for an
  older generation are dropped (no data of the previous user can appear).
- Writes return the stored report, which is upserted into the cache immediately, then a refresh.
- Network failure → `GatewayOfflineException`. The New Report form keeps everything and Submit
  retries the **same submission id**, so a report is never created twice (FR-19, FR-20).
- `hasViewerData` is true after the first successful sync for the current viewer; the CRM uses
  it before deciding which reports are "NEW".

## 7. Business rules implemented (PRD v1.2)

| Area | Rule | Where |
|---|---|---|
| Status | Submitted → In Review → In Progress / Resolved / Rejected; In Progress → Resolved / Rejected; final statuses fixed | `rules.dart` |
| Rejection | Reason 1–500 chars, not only spaces (FR-48); notes ≤ 500 (FR-47) | repository |
| Concurrency | Change refused if the report changed since it was opened (FR-50); the opened version is captured per screen | repository, operator screens, `crm_detail.dart` |
| Report form | 1–3 photos, 1 category, location (detected or typed), public street, description ≤ 500; every missing field named (FR-09 to FR-17); length caps on street (100), location (200), coordinates (40) | `rules.dart`, form |
| AI | Explanation before the first analysis, again after switching AI back on (FR-23); first photo only; max two analyses; suggestion never overrides a manual choice; replacing the first photo clears an accepted suggestion (DP-02) and discards late results (FR-24 to FR-30); consent resets per account | `new_report_controller.dart`, `app_state.dart` |
| Privacy | Operators see display name only (FR-44); City Reports get `PublicReport` only (FR-67); a Resident only ever receives their own reports (FR-38) | repository, server |
| Markers | "Updated" marker and count when a status changed since last opened (FR-36) | `app_state.dart` |
| Languages | EN/AR/HE, RTL, digits 0–9, user text kept in its own direction (Unicode isolates, FR-61 to FR-64) | `l10n/`, `userText()` |
| Duplicates | Resident sees "Maybe the same problem?" (same category, same street, open, not their own) and may join it (`duplicateOf`); never blocked or merged automatically. Operator sees one row per problem, most reports first; priority Elevated from 1 duplicate, High from 3. Rejecting with "Duplicate of report #…" still works (FRD v2.0 decision) | repository, `duplicate_suggestions.dart`, `priority_widgets.dart`, CRM |

## 8. Security and privacy measures (after the security review)

Fixed, each with a regression test in `test/demo_server_test.dart`:

1. **Path traversal** (HIGH): decoded segments containing `/`, `\`, `..`, `.` or NUL are refused,
   and the resolved real path must stay inside the build folder.
2. **Cross-site calls**: no CORS headers; JSON POSTs must be `application/json`; a browser
   `Origin` must equal the server's host and port.
3. **Memory limits**: JSON bodies ≤ 64 KB, photos ≤ 8 MB, store ≤ 60 photos / 150 MB.
4. **Photos**: 128-bit random ids, `nosniff`; JPEG APP1 (EXIF/XMP), APP13 (IPTC), comments and
   data after the end marker removed; a JPEG that cannot be parsed is refused.
5. **Stale responses**: generation counter in `RemoteGateway` (see §6).
6. **Dedupe per user**: one resident cannot replay another's submission id.
7. **Reset**: Operator only. Errors return 400/500 without crashing the server.

**Accepted demo limits (not production-safe):**

- The server **trusts the `user` (id and role) sent in each request**; anyone on the same Wi-Fi
  can act as an Operator. Use `--local` outside the classroom. Never expose it to the internet.
- Accounts and passwords are in memory per client (`AuthService`), not on the server.
- Data is lost when the server stops.

## 9. Testing

| File | Covers |
|---|---|
| `rules_test.dart` | Transitions, draft validation, account fields |
| `report_repository_test.dart` | Visibility, submit, idempotency, status rules, stale, hide |
| `new_report_controller_test.dart` | AI rules FR-24 to FR-30, validation, photo limit, dispose |
| `app_state_test.dart` | Accounts, markers, AI consent, rename, languages, key parity EN/AR/HE |
| `demo_server_test.dart` | **Real server + `RemoteGateway`**: app → CRM, CRM → app, per-role visibility, retries, stale, uploads, reset, offline, and the security fixes |
| `crm_test.dart` | CRM sign-in (operators only), status update, live NEW notification, JSON round trip |
| `duplicates_test.dart`, `duplicates_ui_test.dart` | Duplicate suggestions, joining, priority order |
| `photo_metadata_test.dart` | Hidden data removed from JPEG, PNG and WebP photos |
| `location_test.dart` | Real position: refusal, time limit, outside the area, demo switch |
| `joined_report_status_test.dart` | A joined report follows its original |
| `ai_guard_test.dart` | Every AI failure ends in "no suggestion" |
| `widget_test.dart` | App journeys: Guest, Resident submit with AI, missing fields, Operator update, RTL |

Total **284 tests**, line coverage **≈ 84.7 %** on 27 December 2026 (`flutter test --coverage`). CI
(`.github/workflows/flutter-ci.yml`) runs format check, analyze and tests; all pass locally.
Widget tests use a 390 × 844 phone and a 1440 × 1000 desktop.

## 10. Known issues and technical debt

| # | Issue | Suggested action |
|---|---|---|
| 1 | Nothing is committed; two sessions edited the same branch | Review the diff, commit in logical commits, open a PR for Fdl |
| 2 | `HANDOFF.md` says the only dependency is `flutter_localizations` | Correct it: also `http` and `image_picker` |
| 3 | `lib/crm/crm_console.dart` is 802 lines (soft limit 800) | Split table, counters and filters into their own files |
| 4 | Duplicate suggestions show other residents' descriptions; PRD FR-22 lists category, status, street and date only, without the description | Decide with the team; remove the description or record a decision |
| 5 | Duplicates moved from Should (FR-55) into the MVP. *Language switch decided 2026-12-07 (D-141): Sign In and Settings, not Home; built.* | Record D- entries in `DECISION-REGISTER.md`, update feature PRDs and specs |
| 6 | Arabic and Hebrew texts are draft translations | Native-speaker review |
| 7 | Not built: FR-72 (session end), FR-74 (deletion on request), FR-75, map (FR-76), edit/withdraw (FR-39/40), notifications | Plan for the next sprint |
| 8 | AI, GPS and address lookup are simulated; an uploaded real photo always gets "No suggestion" | Choose the AI provider (OQ-05) and call it from a Cloud Function |
| 9 | Polling every 1.5 s is fine for a demo, not for many users | Firestore real-time listeners |
| 10 | App identifier still `com.example.fixmycity` | Change before Firebase setup |

## 11. Path to production (Firebase, ADR-0001)

The gateway is the seam. Replace `RemoteGateway` with a `FirebaseGateway` implementing the same
`ReportGateway` interface; screens and the CRM do not change.

| Demo piece | Firebase replacement |
|---|---|
| `AuthService`, `user` in requests | Firebase Authentication; role in a custom claim set by an admin function |
| `DemoServer` + `ReportRepository` on the server | Cloud Firestore; the checks in `ReportRepository` become **security rules** and Cloud Functions (status transitions, stale check with transactions, history append-only) |
| `/api/state` polling | Firestore snapshot listeners (per role queries) |
| `/api/photos` + EXIF stripping | Cloud Storage + a function that strips metadata and resizes |
| `SimulatedAiService` | Cloud Function calling the chosen AI provider (keys never in the app) |
| `PublicReport` | A separate public collection written by a function (no private fields) |
| CRM web console | Same Flutter code, hosted on Firebase Hosting, operator role only |

## 12. Next steps (in order)

1. Read and commit the work (`feat:` commits), PR to `main`, review by Fdl.
2. Fix the doc drift (#2) and decide #4 and #5 with the team.
3. Native-language review of Arabic and Hebrew.
4. Split `crm_console.dart`; keep coverage ≥ 80 %.
5. Stage 2 of the course plan: Firebase project (team creates it and the billing), then
   `FirebaseGateway`, security rules and functions as in §11.
