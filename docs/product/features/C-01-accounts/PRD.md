# C-01 Accounts — Feature PRD

| Item | Value |
|---|---|
| Feature | C-01 — Registration, sign-in, sign-out, password reset, simulation notice, end of session, account deletion on request |
| Priority | Must (MVP feature, PRD v1.2 Section 7.2) |
| Owned requirements | FR-01, FR-02, FR-03, FR-04, FR-05, FR-71, FR-72, FR-74 |
| Owned acceptance criteria (D-137) | AC-01.1 to AC-01.4, AC-01.7, AC-01.8, AC-02.1 to AC-02.6, AC-03.1 to AC-03.4 (16) |
| Screens and wireframes | SCR-01 Sign In (WF-01), SCR-02 Create Account (WF-12), SCR-03 Reset Password (WF-13), SCR-04 Settings (WF-14), SCR-17 Home (WF-10) |
| Lead | Fdl Abo Shaheen (sign-up and sign-in; account deletion proposed, confirmed at stage I-1) — PRD Section 1 |
| Specification | [`specs/C-01-accounts/spec.md`](../../../../specs/C-01-accounts/spec.md) — governs implementation |
| Source of truth | [PRD v1.2](../../PRD.md) and the [decision register](../../DECISION-REGISTER.md); this document restates them for one feature and adds nothing new |
| Status | DRAFT — requirements only; technical plan pending |

## Problem

Residents need a personal account so that their reports belong to them and they can follow
what happens to them (US-01, US-14). Operators need an account that only the team can provide, so
that only authorised people can change a report's status (FR-05, NFR-S2). A person's request to
remove their data must also be honoured (FR-74, NFR-V9).

Because FixMyCity is a course project with a simulated municipality, every person who registers
must be told that reports go to no real authority, what is collected, for how long, and whom to
contact (FR-71).

## Evidence

- Assumption — needs validation via the usability session at stage I-10 (G-7). The PRD's user
  profiles are design assumptions, not interview results (PRD Section 4; interviews were not held,
  OQ-20).
- Approaches seen in existing reporting services are summarised in PRD Section 5; no measurement
  of account-related drop-off exists.

## Users

- **Guest** — anyone who opens the application without signing in; meets C-01 when pressing
  New Report, Sign In or Create Account (FR-65, FR-66, owned by C-13).
- **Resident** — creates their own account, signs in and out, resets a forgotten password, asks
  for deletion through the privacy contact address. Reads Arabic, Hebrew or English; may use large
  text or a screen reader (PRD Section 4).
- **Municipal Operator** — a team member signed in to an Operator account that the team created
  outside the application (D-088); uses Sign In, Sign Out and session end only.
- **Not for:** administrators (no Administrator role in this version, PRD Section 7.5); sign-in with
  Google, Apple or a telephone number (Won't); email-address verification (Won't).

## Hypothesis

We believe that **registration with a display name, an email address and a password, with the
simulation and privacy notice shown first,** will **let residents start reporting quickly while
keeping Operator access closed** for **new Residents and team Operators**.
We'll know we're right when **at least 4 of 5 test users submit a report without help, account
creation included (G-7)**, and **100% of attempts to obtain Operator rights through the application
are refused (NFR-S2, AC-01.4, AC-19.3).**

## Success metrics

| Metric | Target | How measured | Source |
|---|---|---|---|
| Owned acceptance criteria passing | 16 of 16 | Automated and manual acceptance tests | D-137 |
| Test users who submit a report without help (account creation included) | At least 4 of 5 | Usability session, stage I-10 | G-7, NFR-U6 |
| Requests to change one's own role that are refused | 100% | AC-19.3 (owned by C-29) | NFR-S2 |
| Sign-in to My Reports ready, account with 20 reports | Within 3 seconds (*provisional*) | Timed runs on the reference network | NFR-P1 |

## Functional requirements (owned)

Quoted from PRD v1.2 Section 8. The wording of the PRD is authoritative.

| ID | Requirement | Users |
|---|---|---|
| FR-01 | A person can create a Resident account by entering a display name, an email address and a password. The display name has 2 to 40 characters and the password at least 8 characters (*provisional*, OQ-12). An email address that is not in a valid format, or that already has an account, is refused with a message next to the field to correct. | Resident |
| FR-02 | A registered user can sign in with their email address and password. A failed sign-in keeps the user on Sign In and shows a message that the email address or password is incorrect. | Both |
| FR-03 | A signed-in user can sign out. After signing out, the application returns to Home as a Guest, and none of the account's own reports or private data is shown until the next sign-in. | Both |
| FR-04 | A user can request a password reset for their email address and set a new password through a message sent to that address. | Both |
| FR-05 | After sign-in the application shows only the screens and actions of the account's role; a Guest sees only what FR-65 and FR-67 allow. Registration always creates a Resident account; a Municipal Operator account cannot be created or obtained through the application. | Both |
| FR-71 | Home and Create Account state that FixMyCity is a course project with a simulated municipality: reports are not sent to any real authority, and team members acting as Operators see the reports. Create Account also states which personal data is collected (email address, display name, report photos and locations) and why, how long it is kept (DP-12), and the team's contact address for privacy and deletion requests (Section 1, FR-74); Settings shows the same contact address. | All |
| FR-72 | If the sign-in session ends while the application is open, the next action that needs an account opens Sign In with a message that the user must sign in again (DP-07). A report form that was not submitted is lost (DP-07), and the message says so. | Both |
| FR-74 | When a Resident account is deleted, on its owner's request sent to the contact address shown on Create Account and in Settings (FR-71), or after 24 months without sign-in (DP-12, NFR-V7): (1) Its sign-in, email address and display name are deleted, and it can no longer sign in. (2) Its reports, photos and history are kept until their own retention period ends: Operators see the owner as "Deleted account", history entries keep their action, values and time with the actor shown as "Resident (deleted account)", and City Reports is unchanged. (3) The email address can then be used for a new account, which does not see the earlier reports (DP-14). | Resident |

**Referenced, owned elsewhere:** FR-06 display name (C-02); FR-07 language on Sign In and in
Settings (C-28, D-138); FR-08 AI switch in Settings (C-24); FR-60 server-side authorisation (C-29);
FR-65 and FR-66 Guest access and New Report for a Guest (C-13); FR-75 self-service deletion (C-14,
Should).

## User stories and acceptance criteria

Type: H = happy path, E = error, X = edge case. Criteria are quoted from PRD v1.2 Section 9.1.

**US-01 — Create and manage my account** · FR-01, FR-05, FR-06, FR-74 · SCR-02, SCR-04
*As a Resident, I want to create an account with my name, email address and password, and to
correct my name later, so that I can submit reports and follow them.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-01.1 | H | A visitor is on Create Account | They enter a display name of 2 to 40 characters, a valid email address that has no account, and a password of at least 8 characters, and confirm | A Resident account is created; New Report opens if the visitor came from New Report, otherwise My Reports opens and shows that there are no reports yet | C-01 |
| AC-01.2 | E | A visitor is on Create Account | The email address is not in a valid format, or the password has fewer than 8 characters | No account is created; a message next to each affected field says what to correct; the other fields keep their values | C-01 |
| AC-01.3 | X | An account already exists for the email address | The visitor submits the form with that address | No second account is created; the visitor is told an account cannot be created with this address and is offered Sign In and Reset Password | C-01 |
| AC-01.4 | X | An account was just created | The new user looks at the available screens | The role is Resident; no Operator screen or action is available | C-01 |
| AC-01.5 | H | A signed-in user is in Settings | They change the display name to another name of 2 to 40 characters and save | The new name is stored; Operators see it on that user's reports | C-02 |
| AC-01.6 | E | A signed-in user is in Settings | They enter a display name of one character, or only spaces | The change is refused with a message next to the field; the previous name stays | C-02 |
| AC-01.7 | X | A Resident's account with a report In Review is deleted on the owner's request (FR-74) | An Operator opens that report | The report, its photos and its history are shown unchanged, with the owner as "Deleted account" and no name or email address; the report is still listed in City Reports | C-01 |
| AC-01.8 | E | A Resident's account was deleted | Someone signs in with its former email address and password | Sign-in fails as for an incorrect password (FR-02); creating a new account with that address works and shows no earlier report | C-01 |

**US-02 — Sign in and reach my role's home screen** · FR-02, FR-03, FR-05, FR-72 · SCR-01, SCR-17
*As a registered user, I want to sign in and see the screens for my role, so that I can do my own
tasks and nothing else.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-02.1 | H | A Resident account exists | The user signs in with the correct email address and password | New Report (SCR-06) opens if they came from New Report, otherwise My Reports (SCR-05) | C-01 |
| AC-02.2 | H | A Municipal Operator account exists | The user signs in correctly | Operator Reports (SCR-12) opens; New Report and My Reports are not offered | C-01 |
| AC-02.3 | E | Any account | The password is wrong | The user stays on Sign In and sees that the email address or password is incorrect | C-01 |
| AC-02.4 | E | The device has no connection | The user tries to sign in | A message says sign-in needs a connection and offers Retry | C-01 |
| AC-02.5 | X | A user is signed in | They sign out and then use the device's back action | Home (SCR-17) is shown as for a Guest; none of the account's reports or private data is visible | C-01 |
| AC-02.6 | X | A user is signed in and their session ends while the application is open | They perform an action that needs an account | Sign In opens with a message that they must sign in again; if a New Report form with content was open, the message also says that its content was lost (FR-72) | C-01 |

**US-03 — Reset my password** · FR-04 · SCR-03
*As a registered user, I want to reset a forgotten password, so that I can get back into my account.*

| AC | Type | Given | When | Then | Owner |
|---|:---:|---|---|---|---|
| AC-03.1 | H | A user with an account is on Reset Password | They enter their email address and confirm, then follow the message they receive and set a new password | They can sign in with the new password and not with the old one | C-01 |
| AC-03.2 | E | A user is on Reset Password | The email address is not in a valid format | The request is refused with a message next to the field | C-01 |
| AC-03.3 | X | A user is on Reset Password | They enter a valid address that has no account | The screen shows the same confirmation as for a registered address (DP-04) and no message is sent | C-01 |
| AC-03.4 | E | The device has no connection | They confirm | A message says the request was not sent and offers Retry | C-01 |

**Criteria owned elsewhere that also verify C-01:** AC-19.3 (no user can change their own role,
C-29); AC-25.1 and AC-25.6 (the simulation notice on Home and the privacy contact in Settings for
a Guest, C-13); AC-25.3 and AC-25.4 (signing in or registering after pressing New Report as a
Guest, C-13); AC-29.1 to AC-29.3 (self-service deletion with the effects of FR-74, C-14, Should).

## Design decisions that apply

| ID | Decision | Effect on C-01 |
|---|---|---|
| DP-04 | Reset Password shows the same confirmation whether or not the address has an account | AC-03.3 |
| DP-07 | When the session ends, Sign In opens with a message; an unsubmitted form is lost | FR-72, AC-02.6 |
| DP-10 | Create Account says that an address is already registered and offers Sign In and Reset Password (accepted because email verification is not in this version) | AC-01.3 |
| DP-12 | Accounts are deleted after 24 months without sign-in or on request | FR-74, NFR-V7 |
| DP-14 | Deletion removes sign-in, email address and display name at once; reports, photos and history stay as "Deleted account" until their own retention ends | FR-74, AC-01.7, AC-01.8 |
| D-088 | Operator accounts are provided by the team outside the registration flow; roles are enforced server-side | FR-05, AC-01.4, AC-02.2 |

## Screens

| Screen | C-01 content | Wireframe |
|---|---|---|
| SCR-01 Sign In | Email address, password, Sign in; Create Account; Reset Password; language switch (C-28); back | WF-01 |
| SCR-02 Create Account | Display name, email address, password with field messages; the simulation and privacy notice (FR-71) | WF-12 |
| SCR-03 Reset Password | Email address; the same confirmation for every valid address (DP-04) | WF-13 |
| SCR-04 Settings | Sign out; privacy contact address (FR-71); Sign In for a Guest. Display name (C-02), language (C-28), AI switch (C-24) and Delete account (C-14, Should) are other features | WF-14 |
| SCR-17 Home | The simulation notice (FR-71); Sign In. The rest of Home is C-13 | WF-10 |

## Data touched

From PRD Section 11.1 and DG-05 (logical entities; no schema):

- **User Profile:** role, display name, preferred language, last sign-in time (for the 24-month
  rule), when the account was deleted (FR-74). Credentials are held by the account service, never
  in the profile (D-091).
- **Report** and **Report History Entry:** not created by C-01; on deletion the owner is shown as
  "Deleted account" and history actors as "Resident (deleted account)" (FR-74).
- **On the device:** only the sign-in session and the selected language (NFR-V6).

External interface: **EXT-1 Account service** — registration, sign-in, sessions, password reset,
account deletion; when unavailable, sign-in fails with a message and Retry (AC-02.4).

## Non-functional requirements that apply

Owned by the cross-cutting document X-01 (D-139); listed here by reference.

| Area | Requirements |
|---|---|
| Performance | NFR-P1 (My Reports ready within 3 s of sign-in, *provisional*), NFR-P4 (feedback within 300 ms) |
| Reliability | NFR-R4 (no response in 15 s ends with an error and Retry) |
| Security | NFR-S2 (no self-promotion; Operator accounts only from the team), NFR-S7 (protected in transit), NFR-S8 (values checked where the data is held) |
| Privacy | NFR-V3 (Operators never see a Resident's email address), NFR-V6 (device keeps only session and language), NFR-V7 (retention and deletion), NFR-V9 (Israeli Protection of Privacy Law, Amendment 13) |
| Accessibility | NFR-A1 to NFR-A13 on SCR-01, SCR-02, SCR-03, SCR-04, SCR-17 — in particular field-level error messages that say how to correct (NFR-A8) and labelled fields |
| Languages | FR-61 to FR-64 (C-28): every message of C-01 in English, Arabic and Hebrew, right-to-left in Arabic and Hebrew; the user's typed display name shown as entered |

## Edge cases (from the acceptance criteria and the decisions above)

- Already-registered address on Create Account → told, offered Sign In and Reset Password (AC-01.3).
- Unregistered address on Reset Password → same confirmation, no message sent (AC-03.3).
- Wrong password → generic "email address or password is incorrect" (AC-02.3); a deleted account
  behaves the same (AC-01.8).
- No connection on sign-in or reset → message and Retry (AC-02.4, AC-03.4).
- Back after sign-out → Home as a Guest, no private data (AC-02.5).
- Session ends mid-task → Sign In with a message; unsubmitted form lost and said so (AC-02.6).
- Deleted account with an open report → report stays with Operators as "Deleted account" and in
  City Reports (AC-01.7).

## Scope

**In scope (Must):** everything in FR-01 to FR-05, FR-71, FR-72 and FR-74, including deletion on
request through the privacy contact address and after 24 months without sign-in.

**Out of scope**
- Self-service deletion in Settings — C-14 (Should, FR-75).
- Changing the display name — C-02; choosing the language — C-28.
- Email verification; sign-in with Google, Apple or a telephone number; an Administrator role —
  Won't in this version (PRD Section 7.5).
- Creating Operator accounts in the application — never (FR-05); the team provides them.

## Dependencies

- **C-28** for every text in three languages; **C-29** for server-side enforcement of roles
  (FR-60); **C-13** for Home and the Guest flow that leads to Sign In; **C-02** shares SCR-04.
- **EXT-1** account service — the provider is a technical decision (D-135, ADR-0001), not part of these requirements.
- The shared team privacy contact address, created at stage I-2 (PRD Section 1) — needed before
  FR-71 and FR-74 can be completed.

## Delivery milestones

| # | Milestone | Outcome | Status | Plan |
|---|---|---|---|---|
| 1 | Register and sign in | A Resident can create an account and sign in; an Operator account created by the team signs in to Operator Reports | pending | — |
| 2 | Recover and leave | Password reset, sign-out and session end behave as specified | pending | — |
| 3 | Notice and deletion | The simulation and privacy notice is shown; deletion on request and after 24 months has the effects of FR-74 | pending | — |

## Open questions

- [ ] OQ-12 — Are the password length (8) and display-name length (2 to 40) confirmed against the
  chosen account service and security guidance? (Before implementation.)
- [ ] The shared team privacy contact address does not exist yet (stage I-2, PRD Section 1).
- [ ] How the team carries out a deletion request received at the contact address (who acts, and
  how completion is checked) — TBD — needs validation via the technical plan; the effects are fixed
  by FR-74.

## Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Create Account reveals that an address is registered (DP-10) | Certain (accepted) | Low | Accepted for this version; Reset Password does not reveal it (DP-04) |
| Operator rights obtained through the client | Low | High | Roles set only server-side (D-088, NFR-S2); tested by AC-01.4 and AC-19.3 |
| Deletion breaks history or leaves personal data behind | Medium | High | Effects fixed by FR-74 and DP-14; AC-01.7 and AC-01.8 |
| Privacy contact address missing at demonstration | Medium | Medium | Create it at stage I-2, before deletion is built |

## Traceability

| Item | Links |
|---|---|
| Goals | G-4, G-7 (PRD v1.2 Appendix A) |
| Requirements | FR-01 to FR-05, FR-71, FR-72, FR-74 |
| Stories | US-01, US-02, US-03 (US-01 shared with C-02) |
| Acceptance criteria | AC-01.1 to AC-01.4, AC-01.7, AC-01.8, AC-02.1 to AC-02.6, AC-03.1 to AC-03.4 |
| Screens / wireframes | SCR-01/WF-01, SCR-02/WF-12, SCR-03/WF-13, SCR-04/WF-14, SCR-17/WF-10 |
| Decisions | DP-04, DP-07, DP-10, DP-12, DP-14, D-088, D-091 |
| External | EXT-1 |
| Open questions | OQ-12; 2 open team questions without a PRD number (listed under Open questions) |

---
*Status: DRAFT — requirements only. Technical plan pending (`/speckit-plan` after stage 2).*
