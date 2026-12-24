# ADR-0002: Admin web app and area-scoped Operators

- **Status:** Proposed (drafted 2026-12-23; becomes Accepted when both team members agree)
- **Decided by:** Fdl Abo Shaheen answered the open questions on 2026-12-23; Saeed Khoury's agreement
  is pending.
- **Register entries:** D-144 to D-161 in `docs/product/DECISION-REGISTER.md`
- **Builds on:** [ADR-0001](0001-backend-firebase.md) (Firebase)
- **Features:** C-33 (served areas and coverage check), C-34 (Operator area scoping), C-35 (admin
  web app)

## Context

PRD v1.2 describes one simulated municipality whose Operators see all reports, and creates Operator
accounts outside the application. The team wants several areas, each handled by its own Operators,
and a simple way to manage those Operators. The first areas are Tiberias, Kefar Kanna, Nazareth and
Haifa, all simulated (D-153).

What the MVP demo does today:

- `lib/domain/service_area.dart` defines one area, Tiberias, as a box. An unknown or missing area
  falls back to Tiberias.
- An Operator account has one `areaId`. It limits the CRM map only: the demo server does not filter
  reports by area.
- A detected position outside Tiberias is refused. A typed location has no position and is accepted
  without an area check.

## Decision

### Data model (sketch; the final schema belongs to the technical plan)

| Document | Fields added by this decision | Who writes it |
|---|---|---|
| `areas/{areaId}` | name in English, Arabic and Hebrew; border; open or closed | Cloud Function, for a Platform Admin |
| `operators/{uid}` | `areaIds` (list); active or not | Cloud Function, for a Platform Admin |
| `reports/{id}` | `areaId`; whether it came from the position or from the Resident's choice | Cloud Function, at submission |
| `adminActions/{id}` | who, what, previous and new values, when; append-only | Cloud Function, with the change itself |

- A border is a list of latitude and longitude points. Firestore (Standard edition) does not store a
  list directly inside another list [1], so each point is stored as a geographic point or a small map.
- Borders are simplified outlines and must not overlap.
- An area is closed, not deleted, so its existing reports keep a valid `areaId` (D-161). It can be
  opened only while an active Operator is assigned to it (D-154).
- A report keeps its `areaId` for its whole life: an edit into another area is refused (D-157).
- Closing an area rejects its unfinished reports (D-161). A Cloud Function first marks the area as
  closed, so no new report can enter, and then rejects each unfinished report together with its
  history entry. If it is interrupted, it runs again until no unfinished report is left. The history
  names the service as the actor.

### Roles

- **Role** (Operator or Platform Admin) is a Firebase custom claim. The team sets the Platform
  Admin claim with a script run by hand. A Cloud Function sets the Operator claim.
- **Areas** are kept in `operators/{uid}`, not in the claim. A claim changes only when the sign-in
  token is refreshed, which can take up to an hour [2]; a document read by the rules applies at once.
  This matters when an area is removed from an Operator who is signed in.
- Disabling an Operator marks the document inactive, which the rules check on each request, and
  disables the sign-in account. Past status changes and notes stay in the history.
- An administrator never sees or chooses an Operator's password: the new Operator sets it through
  the password-reset email.

### Coverage check

1. The app reads the active areas and tests the position against the borders (point in polygon), so
   the Resident gets an answer at location entry.
2. With a typed location only, the Resident chooses the area from the list (D-150).
3. Submission goes through a Cloud Function that repeats the check and writes `areaId`. The value
   sent by the app is never trusted. Security rules cannot reasonably do a polygon test, so clients
   may not create report documents directly.

The report identifier still comes from the client, so a retry does not create a second report
(FR-19, D-101).

### Enforcement for Operators

- Firestore rules allow an Operator to read a report only when its `areaId` is in their own active
  `operators/{uid}` document. Rules do not filter results: each query must itself ask for permitted
  areas, or the whole query is refused [3].
- History entries and photos follow the same rule as their report.
- Every Cloud Function that changes a report checks the area again.
- Duplicate links and Operator duplicate suggestions stay inside one area. Counts use only
  permitted reports. Notifications to Operators, if ever built, follow the same rule.
- A Platform Admin may read reports, history and photos of every area, and may write none of them
  (D-147). Closing an area changes reports only through the Cloud Function above.
- The check on `areaIds` in a query across several areas must be proven to work with the rules, or the
  app sends one query for each area.
- These rules are proven with Firebase Local Emulator Suite tests in which Operator A tries to read,
  count, link and update a report of Operator B's area, and is refused.

### Admin web app

A third entry point in this repository, next to `lib/main.dart` and `lib/main_crm.dart`, built and
hosted separately. It is not included in the phone app. Hiding it is not the protection: every
admin action is checked on the server. It contains only sign-in, the Operator list, add, edit and
disable Operator, the list of areas with a border file upload (D-159), and a read-only view of
reports. If time runs short, the same data is entered with a script
and the web app is left out of the demonstration.

## Consequences

- **Positive:** each area's reports stay private to its Operators; adding an area needs no new app
  release; the admin app reuses existing code.
- **Negative:** three features of extra work, on top of Must features not yet built on Firebase;
  one extra document read when rules check an Operator; someone must draw the borders; an area
  chosen by hand can be wrong; closing an area by mistake rejects reports that cannot be reopened.
- **To change when built:** the fallback to Tiberias must go (D-151), the box becomes a border, and
  one `areaId` per Operator becomes a list.
- **Not changed:** PRD v1.2; the register lists the deviations. No package, Firebase project or
  application code is added by this record.

## Still open

- The source of the four border files. OpenStreetMap is a candidate; its licence requires a credit.
  To be settled when C-35 is built.
- The final schema, rules and queries (technical plan).

## Alternatives considered

- **Municipality name from the address:** simpler, but weaker near borders and dependent on the
  address lookup (EXT-10), which is not chosen.
- **A box for each area (as in the MVP):** simplest, but boxes of neighbouring towns overlap.
- **Areas inside the custom claim:** saves a document read, but a removed area could stay visible
  until the token is refreshed.
- **Marking a typed location on a map:** more accurate than choosing from a list, but needs the map
  pin (C-07) first and is harder for some people to use.
- **Separate project for the admin app:** stronger separation, but duplicated models, translations
  and setup for two people.
- **A margin around each border:** kinder to a wrong position, but two neighbours could claim one place.
- **Moving a report to another area:** kinder to the Resident, but a new feature; the Operator rejects
  it with a reason instead (D-156).
- **Operators finish the reports of a closed area:** kinder to Residents, but the area is not really
  closed until the last report is finished (D-161).
- **Drawing borders in the admin app:** easier for the administrator, more to build than a file upload.
- **Accept reports outside every area:** rejected; nobody would handle them.
- **No admin app, only scripts:** the least work; kept as the fallback for the demonstration.

## References

Read as search summaries on 2026-12-23; check the full pages again before building.

1. [Firestore supported data types](https://firebase.google.com/docs/firestore/manage-data/data-types)
2. [Manage user sessions](https://firebase.google.com/docs/auth/admin/manage-sessions)
3. [Securely query data](https://firebase.google.com/docs/firestore/security/rules-query)
