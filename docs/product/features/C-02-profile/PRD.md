# C-02 Profile — Feature PRD

| Item | Value |
|---|---|
| Feature | C-02 — Profile: display name and language |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-06 |
| Owned acceptance criteria (D-137) | AC-01.5, AC-01.6 (2) |
| Referenced, owned elsewhere | FR-07 language choice (C-28, D-138); FR-08 AI switch (C-24); FR-03 sign out, FR-71 privacy contact (C-01); FR-75 Delete account (C-14, Should) |
| Screens and wireframes | SCR-04 Settings (WF-14) |
| Responsible student | **Fdl Abo Shaheen** — specification and development (Sprint 01, 2026-12-13). |
| Specification | [`specs/C-02-profile/spec.md`](../../../../specs/C-02-profile/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | Implemented with stated gaps in the Sprint 01 MVP — see [Implementation](#implementation-sprint-01) |

## Problem

The display name chosen at registration (FR-01) is the only account detail Operators see on a
report (NFR-V3, permission matrix in PRD Section 4). US-01 asks that a Resident can "correct my name
later". The profile also keeps the user's preferred interface language (PRD Section 11.1), whose
choice is specified by C-28.

## Evidence

- Assumption — needs validation via the usability session at stage I-10 (G-7). No interviews
  were held (OQ-20); the need comes from US-01 and the permission matrix of PRD Section 4.

## Users

- **Resident** — changes their display name in Settings; Operators then see the new name on the
  Resident's reports (AC-01.5).
- **Municipal Operator** — may also change their own display name: FR-06 applies to "Both" and the
  permission matrix allows "Change display name" for Operators. Confirmed by the team (D-140): the
  "(Resident only)" note in the SCR-04 screen list does not restrict FR-06.
- **Not for:** Guests (no profile; the permission matrix says No).

## Hypothesis

We believe **letting a signed-in user correct their display name in Settings** will **keep the
only identity shown to Operators accurate** for **Residents**.
We'll know we're right when **both owned acceptance criteria pass and the changed name appears on
the Resident's reports for Operators (AC-01.5)**.

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 2 of 2 | Acceptance tests | D-137 |
| Feedback after pressing Save | Within 300 ms | Timed runs and screen recording | NFR-P4 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-06 | A user can change their display name (2 to 40 characters, *provisional*). | Both |

**Referenced, owned elsewhere:** FR-07 (C-28) — choosing English, Arabic or Hebrew, including in
Settings; C-02 only holds the signed-in user's preferred language in the profile (PRD Section 11.1,
D-138). FR-08 (C-24) — the AI suggestions switch on the same screen. FR-03 and FR-71 (C-01) — Sign
out and the privacy contact on the same screen. FR-75 (C-14, Should) — Delete account.

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.1.

**US-01 — Create and manage my account** · FR-01, FR-05, FR-06, FR-74 · SCR-02, SCR-04
*As a Resident, I want to create an account with my name, email address and password, and to
correct my name later, so that I can submit reports and follow them.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-01.1 to AC-01.4, AC-01.7, AC-01.8 | — | Registration and deletion | — | (see C-01) | C-01 |
| AC-01.5 | H | A signed-in user is in Settings | They change the display name to another name of 2 to 40 characters and save | The new name is stored; Operators see it on that user's reports | C-02 |
| AC-01.6 | E | A signed-in user is in Settings | They enter a display name of one character, or only spaces | The change is refused with a message next to the field; the previous name stays | C-02 |

**Criteria owned elsewhere that also verify C-02:** AC-04.3 (choosing Hebrew in Settings while
signed in, C-28); AC-15.2 (Operators see the reporter's display name and never the email address,
C-17).

## Screens

| Screen | C-02 content | Wireframe |
|---|---|---|
| SCR-04 Settings | Display name field with its message area and Save, for a signed-in user. On the same screen, owned elsewhere: Language (C-28), AI suggestions (C-24), Sign out and privacy contact (C-01), Delete account (C-14, Should). A Guest sees only the language, the privacy contact and Sign In. Settings is a tab, so it has no back control | WF-14 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **User Profile:** display name (2 to 40 characters, *provisional*) and preferred language. The
  display name is shown as entered and never translated (FR-63, C-28).
- **Report (read by Operators):** shows the owner's current display name (AC-01.5, AC-15.2).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | NFR-P4 (feedback within 300 ms) |
| Reliability | NFR-R4 (no response in 15 s ends with an error and Retry) |
| Security | NFR-S8 (the display name is checked where the data is held, not only in the application), FR-60 (only the account itself changes its name; C-29) |
| Privacy | NFR-V3 (Operators see the display name and no other account detail) |
| Accessibility | NFR-A1 to NFR-A13 on SCR-04, in particular a labelled field and a message that says how to correct (NFR-A8) |
| Languages | FR-61 to FR-64 (C-28): labels and messages in three languages; the typed name shown as entered (FR-63) |

## Edge cases (from the acceptance criteria and the requirements above)

- A name of one character, or only spaces, is refused and the previous name stays (AC-01.6).
- A name longer than 40 characters is outside FR-06 and is refused (FR-06, NFR-S8).
- A save that receives no response for 15 seconds ends with an error and Retry (NFR-R4). What
  happens when there is no connection at all is not stated for this screen in PRD v1.2 (open
  question).
- A name in Arabic or Hebrew is shown as typed in every language (FR-63).

## Scope

**In scope (Must):** changing the display name of a signed-in account (FR-06), with its validation,
and keeping the preferred language in the profile.

**Out of scope**
- Choosing the language and the first-launch default — C-28 (FR-07).
- The AI suggestions switch — C-24 (FR-08); Sign out and the privacy contact — C-01; Delete account
  — C-14 (Should).
- Changing the email address or password inside Settings — not in PRD v1.2 (password reset is
  C-01, FR-04).
- Profile photos or other profile fields — not in PRD v1.2.

## Dependencies

- **C-01** (an account must exist and be signed in); **C-28** (language and right-to-left on
  SCR-04); **C-29** (server-side checks, FR-60); **C-17** (Operators see the name, AC-15.2).

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Change display name | A signed-in user changes the display name in Settings; invalid names are refused; Operators see the new name | partial (Sprint 01) | [Implementation](#implementation-sprint-01) |

## Implementation (Sprint 01)

Built in the FixMyCity Flutter app (`lib/`, pull request #38). The MVP uses synthetic data, a simulated sign-in, a simulated device position and a simulated AI; the resident app and the municipal CRM share data through a local demo server (`tool/demo.sh`), which accepts the account and role that the app sends without checking them (see C-29). **Done** = the requirement as written in PRD v1.2 is met, shown by the tests listed or by the Try-it step; **Partial** = works with the gap stated below. Demo accounts: Resident `dana@example.com` / `resident123`, Operator `operator@example.com` / `operator123`.

| Requirement | Status | What the app does | Code | Tests |
|---|---|---|---|---|
| FR-06 | Partial | Settings → display name, checked for 2 to 40 characters and saved at once on the device; the new name is then sent to the demo server, so Operators see it after their next refresh | `lib/ui/screens/settings_screen.dart`, `lib/state/app_state.dart (rename)`, `lib/domain/rules.dart`, `lib/data/report_gateway.dart (renameOwner)` | `test/app_state_test.dart`, `test/rules_test.dart` (2 to 40 characters) |
| Preferred language (PRD Section 11.1) | Partial | The language is one setting for the whole app (C-28); it is not stored per account | `lib/state/app_state.dart` | Try-it step (language) |

**Try it:** Sign in as the Resident → Settings → change the display name → Save. Sign in as the Operator (in the CRM, or in the app after signing out) and open one of that Resident's reports: the new name is shown. Language: in Settings choose another language → Sign out → sign in as the Operator: the language is unchanged, because it is one setting for the app and not stored per account.

**Known gaps and deviations**

- FR-06: "Saved" is shown before the demo server has the new name. If the server cannot be reached, the failure is only logged and the name is not sent again, so Operators keep seeing the old name; there is no error message and no Retry (NFR-R4).
- FR-06, FR-60: the demo server's rename request does not check who sends it (see C-29), so the rule that only the account itself changes its name is enforced by the app, not by the server.
- The preferred language is not kept in the account's profile: it is held for the running app only and is shared by every account that signs in on the device.
- Accounts live in the demo's simulated account service (in memory), not yet in Firebase (ADR-0001). A save with no connection at all is still unspecified in PRD v1.2 (open question below).

## Open questions

- [x] **Can an Operator change their own display name?** Yes — decided by the team on 2026-12-03
  (D-140): FR-06 ("Both") and the permission matrix apply; the "(Resident only)" note in the SCR-04
  screen list of PRD v1.2 is a slip and does not restrict FR-06. PRD v1.2 itself is not edited.
- [ ] What happens when the display name is saved with no connection at all? (Not stated for
  SCR-04 in PRD v1.2; NFR-R4 covers only a request without a response for 15 seconds.)
- [ ] OQ-12 — Is the display-name length (2 to 40) confirmed against the chosen account service and
  security guidance? (PRD v1.2 lists it to be answered before implementation; still open after
  Sprint 01, where the MVP applies 2 to 40.)

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| The SCR-04 note in PRD v1.2 misleads a developer into hiding the field from Operators | Low | Low | D-140 recorded; this PRD and the spec state the decision |
| A user enters an email address or telephone number as display name, which Operators then see | Low | Medium | Accepted in this version; Operators see only the display name (NFR-V3); no content inspection in PRD v1.2 |

## Traceability

| Item | Links |
|---|---|
| Goals | G-4, G-7 (PRD v1.2 Appendix A) |
| Requirements | FR-06 (owned); FR-07, FR-08, FR-03, FR-71, FR-75 (referenced) |
| Stories | US-01 (shared with C-01) |
| Acceptance criteria | AC-01.5, AC-01.6 |
| Screens / wireframes | SCR-04 / WF-14 |
| Decisions | D-138 (FR-07 owner), D-140 (Operators may change their display name) |
| Open questions | OQ-12; 1 open team question without a PRD number (listed under Open questions) |

---
*Status: Implemented with stated gaps in the Sprint 01 MVP. The requirements are those of PRD v1.2; gaps are listed under Implementation.*
