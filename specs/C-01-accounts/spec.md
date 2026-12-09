# Feature Specification: C-01 Accounts

**Feature Branch**: `docs/feature-C-01-accounts` (requirements only; implementation branch created at build time)

**Created**: 2026-12-03

**Status**: Draft

**Input**: User description: "C-01 Accounts for FixMyCity — registration, sign-in, sign-out, password reset, simulation notice, end of session, account deletion on request. Source of truth: PRD v1.2 FR-01 to FR-05, FR-71, FR-72, FR-74 and the owned acceptance criteria of D-137."

**Sources**: [PRD v1.2](../../docs/product/PRD.md) (authoritative) · [Feature PRD](../../docs/product/features/C-01-accounts/PRD.md) (readable companion, kept aligned with this spec) · [Constitution](../../.specify/memory/constitution.md)

**Identifiers**: requirement and acceptance-criterion IDs are those of PRD v1.2 (no renumbering). The wording of PRD v1.2 is authoritative; this spec does not add requirements.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Create a Resident account (Priority: P1)

*PRD US-01 (C-01 part).* A visitor creates a Resident account with a display name, an email address
and a password, after seeing that FixMyCity is a course project with a simulated municipality and
what personal data is collected.

**Why this priority**: Without an account no report can be submitted or followed; it is the entry
to the core reporting flow (PRD 7.2).

**Independent Test**: On Create Account, register with valid values and confirm that a Resident
account exists and the expected next screen opens; repeat with invalid and already-registered
addresses.

**Acceptance Scenarios**:

1. **AC-01.1** — **Given** A visitor is on Create Account, **When** They enter a display name of 2 to 40 characters, a valid email address that has no account, and a password of at least 8 characters, and confirm, **Then** A Resident account is created; New Report opens if the visitor came from New Report, otherwise My Reports opens and shows that there are no reports yet
2. **AC-01.2** — **Given** A visitor is on Create Account, **When** The email address is not in a valid format, or the password has fewer than 8 characters, **Then** No account is created; a message next to each affected field says what to correct; the other fields keep their values
3. **AC-01.3** — **Given** An account already exists for the email address, **When** The visitor submits the form with that address, **Then** No second account is created; the visitor is told an account cannot be created with this address and is offered Sign In and Reset Password
4. **AC-01.4** — **Given** An account was just created, **When** The new user looks at the available screens, **Then** The role is Resident; no Operator screen or action is available

---

### User Story 2 - Sign in and reach my role's screens (Priority: P1)

*PRD US-02.* A registered Resident or a Municipal Operator (account provided by the team) signs in
and sees only the screens and actions of their role.

**Why this priority**: Every Resident and Operator task starts here; role separation protects the
shared queue (FR-05, NFR-S2).

**Independent Test**: Sign in with a Resident account and with an Operator account and check the
first screen and the offered actions; try a wrong password and no connection.

**Acceptance Scenarios**:

1. **AC-02.1** — **Given** A Resident account exists, **When** The user signs in with the correct email address and password, **Then** New Report (SCR-06) opens if they came from New Report, otherwise My Reports (SCR-05)
2. **AC-02.2** — **Given** A Municipal Operator account exists, **When** The user signs in correctly, **Then** Operator Reports (SCR-12) opens; New Report and My Reports are not offered
3. **AC-02.3** — **Given** Any account, **When** The password is wrong, **Then** The user stays on Sign In and sees that the email address or password is incorrect
4. **AC-02.4** — **Given** The device has no connection, **When** The user tries to sign in, **Then** A message says sign-in needs a connection and offers Retry

---

### User Story 3 - Sign out and handle an ended session (Priority: P1)

*PRD US-02 (FR-03, FR-72).* A signed-in user signs out and returns to Home as a Guest; if the session
ends while the application is open, the next action that needs an account leads to Sign In.

**Why this priority**: Signing out and the end of a session decide what the device still shows and
what the user is told when a session ends (FR-03, FR-72, DP-07).

**Independent Test**: Sign out and use the back action; end a session while a New Report form has
content and perform an action that needs an account.

**Acceptance Scenarios**:

1. **AC-02.5** — **Given** A user is signed in, **When** They sign out and then use the device's back action, **Then** Home (SCR-17) is shown as for a Guest; none of the account's reports or private data is visible
2. **AC-02.6** — **Given** A user is signed in and their session ends while the application is open, **When** They perform an action that needs an account, **Then** Sign In opens with a message that they must sign in again; if a New Report form with content was open, the message also says that its content was lost (FR-72)

---

### User Story 4 - Reset a forgotten password (Priority: P2)

*PRD US-03.* A registered user requests a password reset and sets a new password through a message
sent to their email address, without the screen revealing which addresses are registered (DP-04).

**Why this priority**: Needed to recover access, but a user can still create an account and report
without it.

**Independent Test**: Request a reset for a registered address, follow the message, set a new
password and sign in; request one for an unregistered address and compare the confirmation.

**Acceptance Scenarios**:

1. **AC-03.1** — **Given** A user with an account is on Reset Password, **When** They enter their email address and confirm, then follow the message they receive and set a new password, **Then** They can sign in with the new password and not with the old one
2. **AC-03.2** — **Given** A user is on Reset Password, **When** The email address is not in a valid format, **Then** The request is refused with a message next to the field
3. **AC-03.3** — **Given** A user is on Reset Password, **When** They enter a valid address that has no account, **Then** The screen shows the same confirmation as for a registered address (DP-04) and no message is sent
4. **AC-03.4** — **Given** The device has no connection, **When** They confirm, **Then** A message says the request was not sent and offers Retry

---

### User Story 5 - Delete an account on request or after inactivity (Priority: P2)

*PRD US-01 (FR-74, DP-14).* When a Resident asks for deletion through the privacy contact address,
or after 24 months without sign-in, the account's sign-in, email address and display name are
removed, while its reports, photos and history stay, shown as "Deleted account", until their own
retention period ends.

**Why this priority**: Required for privacy (NFR-V7, NFR-V9) and must not break the records
Operators are handling; it does not block the first reporting flow.

**Independent Test**: Delete a Resident account that has a report In Review; open the report as an
Operator; try to sign in with the old credentials; register again with the same address.

**Acceptance Scenarios**:

1. **AC-01.7** — **Given** A Resident's account with a report In Review is deleted on the owner's request (FR-74), **When** An Operator opens that report, **Then** The report, its photos and its history are shown unchanged, with the owner as "Deleted account" and no name or email address; the report is still listed in City Reports
2. **AC-01.8** — **Given** A Resident's account was deleted, **When** Someone signs in with its former email address and password, **Then** Sign-in fails as for an incorrect password (FR-02); creating a new account with that address works and shows no earlier report

---

### User Story 6 - See the simulation and privacy notice (Priority: P1)

*PRD FR-71 (acceptance criteria owned by C-13).* Home and Create Account state that FixMyCity is a
course project with a simulated municipality; Create Account also states what personal data is
collected, why, for how long, and the privacy contact address; Settings shows the same address.

**Why this priority**: People must know, before giving any data, that reports reach no real
authority (FR-71, NFR-V9).

**Independent Test**: Open Home, Create Account and Settings and check each required statement.

**Acceptance Scenarios** (owned by C-13, referenced here):

1. **AC-25.1** — Home, for a Guest, shows the simulation notice among its content.
2. **AC-25.6** — Settings, for a Guest, offers the privacy contact among its options.
3. Create Account shows the content listed in FR-71 — verified by review of SCR-02 against FR-71 (no separate acceptance criterion exists in PRD v1.2).

---

### Edge Cases

- An already-registered address on Create Account is reported as such, with Sign In and Reset Password offered (AC-01.3, DP-10).
- An unregistered address on Reset Password gets the same confirmation and no message (AC-03.3, DP-04).
- A wrong password and a deleted account give the same "email address or password is incorrect" message (AC-02.3, AC-01.8).
- No connection on sign-in or reset ends with a message and Retry (AC-02.4, AC-03.4); a request with no response for 15 seconds ends with an error and Retry (NFR-R4).
- The back action after sign-out never reveals private data (AC-02.5).
- A session that ends during a New Report loses the unsubmitted form and says so (AC-02.6, DP-07).
- A deleted account's open reports stay with Operators and in City Reports (AC-01.7).
- No path in the application creates or grants an Operator account (FR-05, AC-01.4; AC-19.3 owned by C-29).

## Requirements *(mandatory)*

### Functional Requirements

Quoted from PRD v1.2 Section 8 (owned by C-01).

- **FR-01**: A person can create a Resident account by entering a display name, an email address and a password. The display name has 2 to 40 characters and the password at least 8 characters (*provisional*, OQ-12). An email address that is not in a valid format, or that already has an account, is refused with a message next to the field to correct.
- **FR-02**: A registered user can sign in with their email address and password. A failed sign-in keeps the user on Sign In and shows a message that the email address or password is incorrect.
- **FR-03**: A signed-in user can sign out. After signing out, the application returns to Home as a Guest, and none of the account's own reports or private data is shown until the next sign-in.
- **FR-04**: A user can request a password reset for their email address and set a new password through a message sent to that address.
- **FR-05**: After sign-in the application shows only the screens and actions of the account's role; a Guest sees only what FR-65 and FR-67 allow. Registration always creates a Resident account; a Municipal Operator account cannot be created or obtained through the application.
- **FR-71**: Home and Create Account state that FixMyCity is a course project with a simulated municipality: reports are not sent to any real authority, and team members acting as Operators see the reports. Create Account also states which personal data is collected (email address, display name, report photos and locations) and why, how long it is kept (DP-12), and the team's contact address for privacy and deletion requests (Section 1, FR-74); Settings shows the same contact address.
- **FR-72**: If the sign-in session ends while the application is open, the next action that needs an account opens Sign In with a message that the user must sign in again (DP-07). A report form that was not submitted is lost (DP-07), and the message says so.
- **FR-74**: When a Resident account is deleted, on its owner's request sent to the contact address shown on Create Account and in Settings (FR-71), or after 24 months without sign-in (DP-12, NFR-V7): (1) Its sign-in, email address and display name are deleted, and it can no longer sign in. (2) Its reports, photos and history are kept until their own retention period ends: Operators see the owner as "Deleted account", history entries keep their action, values and time with the actor shown as "Resident (deleted account)", and City Reports is unchanged. (3) The email address can then be used for a new account, which does not see the earlier reports (DP-14).

**Referenced, owned by other features**: FR-06 (C-02), FR-07 (C-28, D-138), FR-08 (C-24), FR-60 (C-29), FR-65 and FR-66 (C-13), FR-75 (C-14, Should).

**Non-functional requirements that apply** (owned by X-01, D-139): NFR-P1, NFR-P4, NFR-R4, NFR-S2, NFR-S7, NFR-S8, NFR-V3, NFR-V6, NFR-V7, NFR-V9, NFR-A1 to NFR-A13; languages FR-61 to FR-64 (C-28).

### Key Entities

- **User Profile**: role (Resident or Municipal Operator), display name, preferred language, last sign-in time (for the 24-month rule), when the account was deleted. Credentials are held by the account service and never stored in the profile (D-091). Operators see a reporter's display name only (NFR-V3).
- **Account (in the account service, EXT-1)**: email address, password credential, session. Removed on deletion (FR-74).
- **Report / Report History Entry** (owned by other features): after deletion, shown with the owner as "Deleted account" and history actors as "Resident (deleted account)".

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All 16 owned acceptance criteria (AC-01.1 to AC-01.4, AC-01.7, AC-01.8, AC-02.1 to AC-02.6, AC-03.1 to AC-03.4) pass.
- **SC-002**: At least 4 of 5 test users submit a report without help from the team, account creation included (G-7, NFR-U6; usability session at stage I-10).
- **SC-003**: 100% of attempts to create, obtain or self-assign an Operator role through the application are refused (FR-05, NFR-S2; AC-01.4, AC-19.3).
- **SC-004**: After sign-in, My Reports shows an account's reports within 3 seconds for an account with 20 reports (NFR-P1, *provisional*).
- **SC-005**: After a deletion, the account's sign-in, email address and display name are removed from its profile and from every place that shows the report owner or history actor, which show "Deleted account" and "Resident (deleted account)" instead; 100% of that account's reports and history entries remain available to Operators until their own retention period ends (FR-74, DP-14). Text the Resident typed into a report is kept as written (FR-74 (2)), and the email address may be used again for a new account (FR-74 (3)).

## Assumptions

- Operator accounts are created by the team outside the application (D-088); this feature only signs them in.
- Deletion requests arrive at the shared team privacy contact address, which is created at stage I-2 (PRD Section 1); how the team carries out and checks a request is defined in the technical plan. The effects are fixed by FR-74.
- Email verification, other sign-in methods and an Administrator role are out of scope (PRD 7.5); self-service deletion is C-14 (Should).
- The password length (8) and display-name length (2 to 40) are provisional until OQ-12 is answered; tests use these values.
- The device keeps only the sign-in session and the selected language (NFR-V6).
