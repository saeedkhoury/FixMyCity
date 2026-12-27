# Municipal CRM and live demo (resident app ⇄ municipality / 106)

Merged into `main` (pull request #38) · updated 27 December 2026 · synthetic data only

## What happens after a resident sends a report

```
 Resident app (phone)            Demo server (laptop)              Municipal CRM (browser)
 ─────────────────────           ────────────────────              ───────────────────────
 1. Photo, category,   ──POST──▶ 2. Checks the rules (same code     3. Within ~2 s the report
    location, Submit              as the app), stores the report     appears in the inbox,
                                  with status Submitted and a        marked NEW, with a
                                  first history entry                notification
                                                                   4. The operator opens it:
                                                                      photos, reporter (display
                                                                      name only), location,
                                                                      description, AI suggestion
 6. "Updated" marker,  ◀──sync── 5. Stores the change and a  ◀──── 5. Chooses the next status,
    note in the history           history entry                      adds a note or a reason
```

Statuses follow PRD FR-46: Submitted → In Review → In Progress → Resolved, or Rejected with a
mandatory reason. A duplicate is **rejected with "Duplicate of report #…"** (FRD v2.0 team
decision); the CRM has a "Reject as a duplicate of…" picker that fills this reason.

## What the CRM shows (the 106 / municipality screen)

| Area | Content | Requirement |
|---|---|---|
| Inbox | All reports, newest first: number, category, street or area, reporter, submitted, status; NEW badge and notification for reports that arrive live | FR-43 |
| Counters | All, Submitted, In Review, In Progress, Resolved, Rejected (click to filter) | FR-52 (Should, shown as a demo aid) |
| Filters | Category chips and a search box (number, street, reporter, text) | FR-52 |
| Report | Photos (click to enlarge), "AI Suggested" tag and what the AI suggested, reporter's display name and how many reports they sent, typed location and/or detected coordinates, public street, description | FR-44 |
| Privacy | The reporter's email address and phone number are never shown; photos from the phone are stored without EXIF (no hidden GPS or device data) | FR-44, CLAUDE.md privacy rule |
| Actions | Next status (only allowed ones), note to the resident, rejection reason, hide from / show in City Reports with a reason | FR-46 to FR-48, FR-70 |
| Safety | If someone else changed the report since it was opened, the change is refused and the current state is shown | FR-50 |
| History | Every change with date, time, who (Resident or Operator), note and reason | FR-58 |
| Sync badge | "Live · synced 2 s ago" or "Offline · retrying" | demo aid |
| Reset demo data | Puts the five sample reports back before a presentation | demo aid |

## Run the demo

```bash
cd ~/Developer/FixMyCity
tool/demo.sh            # builds both web apps and starts the server
```

It prints the addresses:

- Resident app: `http://localhost:8091/app/` (open in a narrow window, or on a phone)
- Municipal CRM: `http://localhost:8091/crm/` (open full screen on the projector)
- On a phone on the same Wi-Fi: `http://<laptop IP>:8091/app/` (printed by the server)

`tool/demo.sh --local` keeps the server on this computer only. The iOS simulator can also run
the real app against it: `flutter run --dart-define=DEMO_SERVER=http://localhost:8091`.

Demo accounts (synthetic, with a "Fill in" button on both sign-in screens):
Resident `dana@example.com` / `resident123`, Operator `operator@example.com` / `operator123`.

## Presentation script (about 3 minutes, two screens side by side)

1. **CRM on the projector, signed in as the Operator.** Point at the counters, the inbox and
   "Live · synced".
2. **Phone (or narrow window): the resident reports.** + New → Sign in (Fill in) → Take a photo
   or choose one (a real photo works) → AI suggestion, Accept, or choose the category → Use
   current location → Submit. Outside Tiberias, first switch on Settings → Demo controls → "Use a demo
   position in Tiberias".
3. **Back to the CRM.** The notification "New report R-100 from Dana Levi…" and the NEW row
   appear by themselves. Open it: photo, reporter, location, description.
4. **Update the status.** In Review, note "A team is checking it" → Save. Then In Progress.
5. **On the phone.** My Reports shows "Updated"; the report shows the note in its history.
6. **Duplicate (teacher's note).** On another report: Rejected → "Reject as a duplicate of…" →
   the reason "Duplicate of report #R-1" is filled in → Save. The resident sees the reason.

## Limits (say them honestly in class)

- **Demo server, not production.** Data lives in memory and is lost when the server stops. The
  apps say who they are in each request; there is no real sign-in or authorisation check of
  identity. Firebase Authentication, Firestore and security rules replace it (ADR-0001).
  Never run the server on a public network.
- **AI is simulated.** Sample photos get a fixed suggestion; a real photo gets "No suggestion"
  and the resident picks the category.
- **Location is real** on a phone; reports are accepted only inside Tiberias. A demo control in Settings
  uses a fixed position on HaGalil Street instead. The street of a real position is typed by hand.
- **No real 106 integration.** The CRM plays the 106 / municipality role (FR-71: simulated
  municipality); a real partnership is a later step.

Technical details for developers: [`TECHNICAL-HANDOFF.md`](TECHNICAL-HANDOFF.md).

## How it is built

- `lib/server/demo_server.dart`: `dart:io` server, no packages; reuses the app's own rules
  (`lib/domain`, `lib/data/report_repository.dart`); sends each viewer only what it may see
  (Operators all reports, a Resident only their own, everyone the public summary).
- `lib/data/report_gateway.dart`: `LocalGateway` (in memory, tests) and `RemoteGateway`
  (polls the server every 1.5 s, writes through it, same submission id on retry so a report is
  never created twice).
- `lib/crm/`: the CRM console (`main_crm.dart` entry point).
- New packages: `http` (talk to the server) and `image_picker` (camera and photo library), both
  maintained by the Dart and Flutter teams.
- Tests: `test/demo_server_test.dart` starts the real server and checks app → CRM and CRM → app
  sync, visibility per role, retries, stale updates, photo upload without EXIF, reset and
  offline; `test/crm_test.dart` checks the console.
