# FixMyCity — 6-minute presentation script (Saeed and Fdl)

Written for: the two team members presenting the MVP to Dr. Agbaria and the class.
Everything runs on one laptop. The longer run-sheet with setup details and a
troubleshooting table is [DEMO-SCRIPT.md](DEMO-SCRIPT.md).

**Roles.** Fdl drives the resident app (phone or left window). Saeed drives
the CRM (right window). Whoever is not clicking is talking.

## Before you go on (2 minutes)

- Server running: `dart run tool/demo_server.dart --port 8091`. Do not restart it
  during the talk (it resets the data).
- Resident app at `http://localhost:8091/app/`, signed out, language English.
- CRM at `http://localhost:8091/crm/`, signed in as `operator@example.com` /
  `operator123`, on the Reports Queue.
- Dana ready to sign in: `dana@example.com` / `resident123`.
- In the app: Settings → Demo controls → **"Use a demo position in Tiberias" on**, otherwise the
  classroom's real position is refused.
- No amber "not connected to the CRM" banner in the app. If it shows, reload from
  `:8091/app/`.

## Script

### 0:00–0:40 · Saeed — the problem
**Show:** the app Home, signed out.

> "Residents see a pothole or a broken streetlight, but there is no easy way to
> tell the city, and the city has no way to sort what comes in. FixMyCity fixes
> both sides. Residents report with a photo and a location. The municipality gets
> a live console that ranks problems. The city is simulated for the course, so
> nothing goes to a real authority. For the MVP we scoped it to Tiberias."

### 0:40–2:10 · Fdl — a resident reports
**Do:** sign in as Dana → **New** → pick a sample photo → accept the AI
explanation → the AI suggests a category → add the location → **Submit**.

> "I report a problem as a resident. I pick a photo, and the AI suggests a
> category. It is only a suggestion: I can accept it or change it. If the AI is
> down there is a manual fallback. I add the location and submit. Three taps, and
> the app works in Hebrew, Arabic and English, including right-to-left."

### 2:10–3:00 · Fdl — duplicates
**Do:** submit a second report of the same problem (same category, same street)
→ the "Possible duplicate reports" screen → **Yes, it's the same issue**.

> "Now a neighbour reports the same pothole. The app warns us and shows the
> existing report. It never blocks us and never merges on its own. The resident
> decides. Joining makes that problem more urgent for the city."

### 3:00–4:30 · Saeed — the municipality sees it live
**Do:** switch to the CRM. Point at the new report pinned at the top with the
**NEW** badge and the priority. Open it, show the map position, then set the
status to **In Review** with a note.

> "This is the municipal console. The report arrived with no refresh and is
> pinned on top. The queue ranks problems by how many residents reported them:
> one duplicate makes the priority Elevated, three make it High. Inside a report
> I see the photo, the history and the position on an OpenStreetMap map limited
> to this operator's settlement. Now I move it to In Review with a note."

**Fdl, on the app:** show the status and note arriving.

> "On the resident's side it shows up within seconds with an Updated badge. Same
> data, two apps, live sync."

### 4:30–5:20 · Fdl — the polish
**Do:** open Settings. Drag the language lens from English to Hebrew (the layout
flips). Drag the bottom-bar lens to another tab.

> "We also spent time on the interface: an Apple-style Liquid Glass design. The
> controls respond to touch and can be dragged. It respects Reduce Motion and
> Reduce Transparency, keeps 48-pixel touch targets, and mirrors for
> right-to-left."

### 5:20–6:00 · Saeed — close, with honesty
> "To be clear about what this is: the backend is a local demo server and the AI
> is simulated. Real keys will never ship inside the app. Next steps are a real
> backend, a real AI service, and more settlements, where each mayor's account is
> tied to its own area. What we built is the whole journey: a resident reports,
> duplicates are handled, and the city triages and updates. Thank you. Questions?"

**Timing.** About 550 spoken words, so a little under 6 minutes if the clicks are
quick. If you run long, cut the 4:30 polish section first.

## Likely questions

- **"Is the AI real?"** No. It is simulated and deterministic. It is a suggestion
  the user confirms, with a manual fallback.
- **"Why only Tiberias?"** MVP scope. The area is set by the developer per
  operator account; government staff cannot edit it.
- **"Can you add another city?"** Not yet. Areas with their own Operators and an admin web app are
  planned for after the main app (C-33 to C-35).
- **"What is not built?"** Pin-drag location, operator category correction,
  account self-deletion, a resident-facing map (see DEMO-SCRIPT.md for the full
  list).
- **"Does it work offline?"** The CRM map needs internet for the map tiles.

## If something breaks

| Symptom | Fix |
|---|---|
| Amber "not connected" banner | Open the app from `http://<host>:8091/app/` |
| Report missing in the CRM | Reload the CRM; look at the top of Reports Queue |
| Data looks messy | CRM profile menu, reset the demo (operator only) |
