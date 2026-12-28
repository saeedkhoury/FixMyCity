# FixMyCity — class presentation run-sheet

Written for: the two team members presenting the MVP to the class and Dr. Agbaria.
Target length 8–10 minutes. Everything runs on one laptop.
For a 6-minute slot with two presenters use [DEMO-SCRIPT-6MIN.md](DEMO-SCRIPT-6MIN.md).

## Before you go on (5 minutes)

```bash
cd FixMyCity
flutter build web --release -t lib/main.dart     --base-href /app/ -o build/demo/app
flutter build web --release -t lib/main_crm.dart --base-href /crm/ -o build/demo/crm
dart run tool/demo_server.dart --port 8091       # leave this running
```

Open two browser windows side by side (or one on the projector, one on a phone):

| Window | Address | Sign in |
|---|---|---|
| Resident app | `http://localhost:8091/app/` (phone: `http://<laptop-ip>:8091/app/`) | `dana@example.com` / `resident123` |
| Municipal CRM | `http://localhost:8091/crm/` | `operator@example.com` / `operator123` |
| Second resident (optional) | same app address | `omar@example.com` / `resident456` |

- On an iPad/phone: easiest is Safari at `http://<laptop-ip>:8091/app/`. A native install: `tool/run_device.sh -d <device id>` (finds the laptop address itself).
- Open both **from the server address**. If the app shows an amber
  "not connected to the CRM" banner, it is not synced: reload from `:8091/app/`.
- The server keeps data in memory. Restarting it resets the demo to the seed data.
  Do not restart it during the talk.

- **Before you start: Settings → Demo controls → switch on "Use a demo position in Tiberias"** in the resident
  app. Reports are accepted only inside Tiberias, so a real position in the classroom is refused.

## Story (follow in order)

1. **Problem (30 s).** Citizens report city problems; the city must triage them.
   It is a *simulated* municipality: nothing goes to a real authority.
2. **Guest and language (30 s).** Open the app signed out: Home and City Reports
   (public limited summary, FR-65 to FR-70). Settings: switch to Hebrew or Arabic to
   show right-to-left, then back. Language lives in Settings only.
3. **Create a report (2 min).** Sign in as Dana, New, pick a sample photo. The AI
   suggests a category (no confidence number is shown, PRD FR-25); she confirms or changes it ("No
   Suggestion" fallback exists). Location (detected or typed; a detected position
   can be removed), description, Submit.
4. **Duplicate detection (1 min).** Submit a second report of the same problem
   (for example sidewalks, Ha-Yarden Street). The full-screen "Possible duplicate
   reports" review appears. Choose "Yes, it's the same issue". It warns; it never
   blocks or merges by itself.
5. **CRM sees it live (1 min).** Switch to the CRM, Reports Queue: the new report
   is pinned on top with a **NEW** badge and a notification. The queue is sorted by
   **most duplicates first** (that report is treated first). Priority is Elevated
   at 1 duplicate and High at 3.
6. **Operator acts (1.5 min).** Open the report: details, map position, history,
   Duplicates tab. Update status to In Review with a note. Switch to the app: the
   status and note appear within seconds with an "updated" badge (FR-36), no
   refresh. Try Reject without a reason: it is refused (FR-48).
7. **Duplicate management (1 min).** CRM, Duplicate Reports: link and unlink a
   report; counts and priority change in the CRM and in the resident's app.
8. **Other CRM pages (1 min).** Dashboard, City Map (OpenStreetMap; it plots the coordinates the reports carry; "Use current location" is a real GPS reading unless the demo position is switched on),
   Analytics, Categories, Users & Operators, Settings.
9. **Withdraw (30 s).** In the app open a report that is still Submitted, then
   Withdraw report and confirm. It stays in My Reports as Withdrawn and the CRM
   shows it. Once review has started the button is gone.
10. **Close (30 s).** Responsible AI, privacy, accessibility, three languages.

## What to say about limits (honesty earns trust)

- Backend is a demo server with in-memory data. Firebase is chosen (D-135) but not set up.
- The AI is simulated (deterministic). Real AI keys must never ship inside the app.
- The CRM map uses OpenStreetMap tiles (internet needed; public tile servers are for demo use only) and is limited to the operator's settlement (Tiberias for the MVP). The similarity % is a documented heuristic.
- Not built (Should/Could in the PRD): pin-drag location (FR-21), operator category
  correction (FR-53), self-service account deletion (FR-75), residents' City Reports
  map (FR-76), AI description and priority (FR-33, FR-73).
- Photos: the server removes hidden data, such as the place, from every photo (NFR-V1). It does not yet
  check the photo's size in pixels (NFR-P7).
- A resident who joined someone else's report is not notified of the original's later progress (the Duplicates tab shows it).
- A display-name change is sent to the server once; if the server is unreachable at that moment the CRM keeps the old name.
- Arabic and Hebrew strings still need a native-speaker check.

- One area only (Tiberias), set in code. More areas, Operators limited to their area, and an admin
  web app are planned (C-33 to C-35), not built. Do not present them as working.

## Setting up areas and Operators

**Today:** nothing to set up. The area is in `lib/domain/service_area.dart` and the demo Operator in
`lib/data/seed_data.dart`.

**Once C-33 to C-35 are built:** follow the demonstration notes in
`docs/product/features/C-35-admin-web-app/PRD.md` (add an area, add an Operator, open the area). The
fallback is the script that loads the four areas and one Operator for each.

## If something goes wrong

| Symptom | Fix |
|---|---|
| Amber "not connected" banner | Open the app from `http://<host>:8091/app/` |
| Report missing in CRM | Check the banner; reload the CRM; look at the top of Reports Queue |
| Data looks messy | CRM Settings, reset the demo (operator only) |
| Port busy | `lsof -nP -iTCP:8091`, kill the process, or use `--port 8092` |

## Check the morning before

```bash
dart format --set-exit-if-changed lib test && flutter analyze && flutter test
```

Expect: no format changes, "No issues found", all tests passing.
