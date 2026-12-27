# FixMyCity MVP demo (workshop "From Product Documentation to MVP")

Branch `main` · built 3 December 2026 · Flutter (iOS, Android, web) · merged into `main` (pull request #38)

This is the first runnable version of FixMyCity. It follows the core user journey of PRD v1.2
(section 7.2) and the look of mockups MK-01 to MK-17 (branch `docs/mockups`). It uses
**synthetic data only**, as the workshop asks: no backend and no real AI service. Camera and GPS work
on a phone connected to the demo server; alone, the app uses sample photos and a demo position.

Technical details for developers: [`TECHNICAL-HANDOFF.md`](TECHNICAL-HANDOFF.md).

## How to run it

**For the class presentation use the live demo with the municipal CRM:**
`tool/demo.sh`, then see [`CRM-DEMO.md`](CRM-DEMO.md). The app and the CRM stay in sync
through a local demo server. Without the server (below) the app runs alone, in memory.

```bash
flutter pub get
flutter run -d chrome          # or an iOS/Android simulator
flutter test                   # 284 tests (27 December 2026)
```

Demo accounts (synthetic, shown on the Sign In screen with a "Fill in" button):

| Role | Email | Password |
|---|---|---|
| Resident | dana@example.com | resident123 |
| Operator | operator@example.com | operator123 |

The first launch uses the device language when it is English, Arabic or Hebrew (FR-07).

## Five-minute demo script

1. **Guest** — Home shows the simulation notice, how it works and the six categories. Switch
   English / العربية / עברית: the whole app mirrors right to left. Open City Reports: only the
   public summary (no photos, exact location or names).
2. **New report as a Guest** — "+ New" opens Sign In first (FR-66). Fill in the Resident.
3. **Report** — Add photo → choose the pothole sample → the AI explanation appears before the
   first analysis → Accept → "AI Suggestion: Road and potholes" with Accept / Choose another
   (no percentage) → Accept → Use current location (street filled in) → Submit → "Your report
   was submitted".
4. **AI unavailable** — Settings → Demo controls → switch the simulated AI off, or pick the
   "Unclear photo": "No AI suggestion is available", Try again, manual category.
5. **Operator** — Sign out, sign in as Operator: all reports in one list → open the new report
   ("AI Suggested", display name only, coordinates) → Update status → only allowed next
   statuses → In Review with a note → history entry with date and time. Hide from City Reports
   needs a reason.
6. **Back to the Resident** — My Reports shows the "Updated" marker and the count on the tab;
   opening the report clears it and shows the note in the history.

## Validation against the MVP requirements (workshop phase 5)

Working = implemented and checked by tests or in the browser. Partial = works in the demo but
with a simulated part. Missing = not built.

| Feature (PRD 7.2) | Status | Evidence / note |
|---|---|---|
| C-13 Guest access, City Reports, hide with reason (FR-65 to FR-70) | Working | `report_repository_test`, widget test, browser |
| C-01 Sign in, create account, sign out, reset password, notice (FR-01 to FR-05, FR-71) | Partial | Accounts in memory; reset shows the same confirmation but sends no email; session expiry (FR-72) and deletion on request (FR-74) not built |
| C-02 Display name and language (FR-06, FR-07) | Working | `app_state_test`, browser |
| C-03 Create a report, validation, one report per submission (FR-09, FR-13, FR-16 to FR-19) | Working | `rules_test`, `report_repository_test`, widget test |
| C-03 Unconfirmed submission and Retry (FR-20) | Partial | With the demo server: if it cannot be reached, the form keeps everything and Submit retries the same submission (`demo_server_test`) |
| C-04 Camera or photo library (FR-10 to FR-12) | Working with the demo server | Take a photo or choose from the library (uploaded, EXIF removed), or a sample photo; add, replace, remove, max 3 |
| C-05 Automatic location (FR-14) | Partial | Simulated position and street; no permission prompt |
| C-06 Manual location, empty text refused (FR-15) | Working | Set Location screen |
| C-08 My Reports and Report Detail with history (FR-34, FR-35, FR-37, FR-38) | Working | Tests, browser |
| C-10 "Updated" marker and count (FR-36) | Working | `app_state_test`, browser |
| C-15, C-17 Operator list and detail, display name only (FR-43 to FR-45) | Working | Tests, browser |
| C-18, C-19 Status changes, notes, mandatory rejection reason, stale-update refusal (FR-46 to FR-51) | Working | `report_repository_test`, browser |
| C-24 AI category suggestion with consent and manual fallback (FR-08, FR-23 to FR-32) | Partial | All rules work (`new_report_controller_test`); the AI itself is simulated per sample photo |
| C-28 English, Arabic, Hebrew, right to left, digits 0–9 (FR-61 to FR-64) | Working | Key-parity test, RTL widget test, browser. Arabic and Hebrew are draft translations: a native speaker should check them |
| C-29 History of every change, cannot be edited (FR-58 to FR-60) | Working | Immutable entries; every read and write is checked in the repository by role and ownership |

Should and Could features (map, edit, withdraw, notifications) are **not** built. Duplicate
reports were Should-have but are built on the teacher's instruction that the MVP must show
them; see the section below.

## Duplicate reports and operator priority (teacher's note)

The teacher's note says the MVP must show duplicate reports. They work like this:

1. **Resident:** on New Report, once the category and the public street are set, open reports
   of the same category on the same street (written by other residents) appear as "Maybe the
   same problem?" with their status and how many residents reported them. The Resident can
   **add their report to it** or send **a different problem**. It is a warning; nothing is
   blocked or merged automatically (CLAUDE.md, responsible AI rule).
2. **Data:** a joined report stores `duplicateOf` = the original (a duplicate of a duplicate
   joins the original). The original's report count is 1 plus its duplicates.
3. **Operator (CRM and mobile):** one row per problem, **most reports first**. Equal counts: the
   older problem first. Finished problems (resolved, rejected, withdrawn) go last. Badge:
   Elevated from 1 duplicate, High from 3 (`elevatedDuplicates`, `highDuplicates` in
   `lib/domain/models.dart`). A switch shows "Newest first" instead. Opening the original lists
   its duplicates; opening a duplicate links back to the original.
4. **Existing path kept:** an Operator can still reject a report as "Duplicate of #…".

Demo data: R-4 (sidewalk, Ha-Yarden Street) has three duplicates and shows as High priority;
R-2 (streetlight, Herzl Street) has one. Tests: `test/duplicates_test.dart`,
`test/duplicates_ui_test.dart`.

**Language switch (decided 2026-12-07, D-141):** the language can be chosen on Sign In and in
Settings, and both use the same app-wide setting. Home has no switch; this deviates from PRD v1.2
FR-07 (Home, Sign In and Settings) by team decision. **"Updated" marker (D-142):** only an
Operator's status change adds the marker; a Resident's own Withdraw does not.

**Deviation from PRD v1.2 to confirm with the team:** FR-55 (duplicates) moves from Should to the
MVP. Record it in the decision register before the next PRD revision.

## Which KPIs can be measured now

- **Now, with synthetic data:** time to submit a report in the demo, AI suggestion accepted or
  changed (recorded per report, FR-32), share of reports with every status change visible to
  the owner.
- **Only in a real pilot:** real AI accuracy on real photos, Operator response time, resident
  satisfaction, the 106 service as an operating partner.

## Technical decisions

- **Few packages.** `flutter_localizations` (Flutter SDK) for right-to-left Material widgets;
  `http` and `image_picker` (Dart and Flutter teams) for the demo server and real photos. State
  uses `ChangeNotifier`; text uses three Dart maps.
- **The repository plays the backend.** `lib/data/report_repository.dart` checks every request
  by role and ownership (FR-60), so Firebase (ADR-0001) can replace it later behind the same
  methods.
- **City Reports receives `PublicReport` objects**, which have no private fields at all.
- **User-typed text is wrapped in a Unicode direction isolate** so English text keeps its order
  inside Arabic or Hebrew screens (FR-63); found while testing in the browser.

## Remaining risks and next steps

1. A native Arabic speaker and a native Hebrew speaker review the translations.
2. Replace the in-memory services with Firebase (Authentication, Firestore, Storage) behind
   the same repository methods.
3. Choose the AI provider (OQ-05) and call it through a Cloud Function, never from the app.
4. Real camera, photo library and location with permission prompts (FR-10 to FR-14).
5. FR-20 (unconfirmed submission), FR-72 (session end) and FR-74 (deletion on request).
