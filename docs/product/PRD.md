# FixMyCity — Product Requirements Document (PRD)

| | |
|---|---|
| **Document status** | **Final version for submission** |
| **Version / date** | 1.0 · 23 November 2026 |
| **Course** | Developing Smart Mobile Apps with AI · Kinneret College · academic year 5787 (תשפ״ז), Semester A |
| **Assignment** | "Product Requirements Document (PRD)", set by Khalid Zoabi [S1] |
| **Course lecturer** | Dr. Adnan Agbaria |
| **Team** | Saeed Khoury · Fadel Abu Shaen |
| **Source of decisions** | `docs/product/DECISION-REGISTER.md` (requirements baseline approved by the team on 12 November 2026) |

**Version history**

| Version | Date | Change |
|---|---|---|
| 0.1 | 1 November 2026 | First outline (9 sections). Superseded. |
| 0.9 | 12 November 2026 | Complete rewrite in the lecturer's 15-section structure, from the approved requirements baseline. |
| 1.0 | 23 November 2026 | Team decisions of 17 November: responsibility split, guest access and the public City Reports list. Drafting proposals confirmed; findings of the independent reviews applied. Details in Section 15.4. |

**How to read this document**

- The 15 numbered sections follow the order required by the assignment [S1]. Appendices A
  (traceability) and B (references) are unnumbered additions.
- **Identifiers.** `G` goals · `C` features · `FR` functional requirements · `US` user stories ·
  `AC` acceptance criteria · `SCR` screens · `WF` wireframes · `DG` diagrams · `NFR`
  non-functional requirements · `RISK` risks · `OQ` open questions · `DP` drafting proposals ·
  `[S n]` sources. A name or identifier means the same thing everywhere in the document.
- **Confidence labels.** *Approved* = decided by the team. *Provisional* = a target or value the
  team accepted for now and will confirm by testing. *TBD* = not decided; listed in Section 15.
- **Terms.** *Resident*: a person who reports an issue. *Municipal Operator* (short: Operator):
  a person who handles reports for the municipality. *Guest*: a person using the application without signing in. *Report*: one reported issue. *City Reports*: the public list of reports, showing a limited summary of each.
  *Simulated municipality*: in this version the Operator role is played by the team; no real
  municipality receives anything.
- The six **categories** are always written: Road and potholes · Streetlights · Sidewalks ·
  Waste and illegal dumping · Damaged public property · Other.
- The seven **statuses** are always written: Submitted · In Review · In Progress · Resolved ·
  Rejected · Duplicate · Withdrawn.

**Diagrams in this document**

The assignment asks for diagrams that help explain the product, each with a title, a short
explanation and the same names and identifiers as the text; wireframes are mandatory [S1].
This document includes every diagram type the assignment lists.

| Diagram | Type (as named in the assignment) | Where | What it shows |
|---|---|---|---|
| DG-01 | Use Case | Section 4 (also supports Section 8) | The three user types, the external AI service, and the Must-have use cases with their requirement IDs |
| DG-02 | Process flowchart | Section 9.10 | Creating a report, with every decision and error branch |
| DG-03 | Process diagram (status flow) | Section 9.10 | The seven statuses and the only allowed changes between them |
| DG-04 | User Flow | Section 10.1 | Movement between the 18 screens, starting from Home without an account |
| DG-05 | ERD | Section 11.2 | The four entities, their attributes and relationships |
| WF-01 to WF-11 | Wireframes (mandatory) | Section 10.2 | Eleven greyscale sketches of the main screens |

Diagrams DG-01 to DG-05 are written in Mermaid, one of the tools the assignment names [S1].
In the submitted PDF each one appears as a rendered image.

---

## 1. Project Details and Team Members

**Application name:** FixMyCity

| Team member | Primary area of responsibility |
|---|---|
| Fadel Abu Shaen | Resident side: sign-up and sign-in, creating a report (photos, location, category, AI suggestion), My Reports, report detail and status tracking |
| Saeed Khoury | Municipal Operator side: the report queue, operator report detail, status updates, notes and rejection reasons, the status history |
| Both | Testing (unit, widget and end-to-end) and translations (English, Arabic, Hebrew, right-to-left layout) |

> Responsibility was divided by the team on 17 November 2026 (OQ-01, resolved).

| Item | Value |
|---|---|
| Document version and date | 1.0 · 23 November 2026 |
| Development technology | Flutter with the Dart language, as the assignment states for the course [S1] |
| Target platforms | Android and iOS (Section 12) |
| Project proposal status | Approval by the course lecturer is **pending** (OQ-19) |
| Submission | One PDF file through Moodle [S1]; deadline 28 November 2026, time of day not confirmed (OQ-02) |

## 2. Product Summary and Vision

**What the application does.** FixMyCity is a mobile application for reporting problems in
public spaces, such as a pothole, a broken streetlight or illegally dumped waste. A Resident
takes or chooses a photo, confirms a category that the application suggests from the photo,
confirms the location, and submits. The Resident then follows the report in the application:
every change of status appears with its date and time. A Municipal Operator sees all
reports in one list, moves each report through its statuses, and can add a note that the
Resident sees.

**Open without an account.** Anyone can open the application and look around without
signing in. Home explains how reporting works, and **City Reports** shows what has been
reported in the city as a limited public summary: category, status, date, street or area and
description, never photos, the exact location or who reported. An account is needed only to
report: pressing New Report asks the person to sign in or create an account.

**Purpose and value.**

1. *Easy, complete reporting.* A Resident reports an issue in one short form with a photo, a
   location and a category, so that the report can be acted on without a follow-up call.
2. *Visible follow-up.* Every report shows its current status, and every status change is
   recorded with its date and time. The Resident does not have to call to find out what
   happened.

The application does not promise that an issue will be repaired, or how quickly.

**Vision.** The full product would let residents of Israeli municipalities report a local
issue in Arabic, Hebrew or English, in the same way wherever they are, and would give
municipal staff reports that arrive complete and are easy to act on. Reaching that vision
needs agreements and integration with real municipalities, which are outside this project.

**What this version is.** A course project with one **simulated municipality**. Team members
sign in as Municipal Operators. Reports are accepted from any location, but they are **not
delivered to any real municipality**, and the application must never suggest that they are.

## 3. The Problem and the Need

*This section describes the problem only; the proposed product is described in Section 2.*

### 3.1 Who is affected, and by what

This is the team's description of the problem; Section 3.2 gives the public evidence for it.

- **Residents** who notice a defect in a public space must find the right channel for their
  local authority, describe the place and the defect in words, and then have limited means to
  learn whether anything was done.
- **Municipal call-centre staff** receive reports whose location or nature is unclear, and
  must record them, route them and follow them up.

### 3.2 How the problem is handled today, and what does not work

In Israel the main channel is the municipal call centre, often reached by the short number
106. According to an Israel Democracy Institute data review, a call centre "receives
residents' messages, records them and passes them on, follows up the repair, and compiles
statistics" [S4]. Some large municipalities also offer applications (Section 5).

The public evidence below shows that this channel is widely used and unevenly available, and
that in the authorities audited in depth residents were rarely asked for feedback.

| Evidence | Source |
|---|---|
| 53% of Israeli residents reported having contacted their local authority's call centre. 61% of those who did were satisfied with the service; among Arab respondents the figure was 46% (survey of 793 adults, June 2023). | [S4] |
| Maintenance and repairs made up 11% of inquiries, and cleanliness and sanitation 22%, in 57 municipalities that supplied 2022 data. 61 municipalities reported 4.9 million inquiries in 2022. | [S4] |
| 57 of 246 local authorities examined (about 23.2%) had no call centre in 2023. In Arab society 48 of 82 authorities (about 58.5%) had none, while 143 of 152 Jewish authorities (94.1%) had one. | [S5] |
| Of 189 authorities with a call centre: 76 (about 40.2%) had not published a service charter, 63 (about 33.3%) did not measure telephone waiting times, and 64 (about 33.9%) had no system for managing residents' inquiries. | [S5] |
| In the four authorities audited in depth: in one city about 20% of inquiries (January to September 2022) were not handled within the times the city itself had set; in a regional council more than a quarter (about 27%) were not. In another city the share of inquiries left open rose from about 10% (2022) to about 15.3% (2023). | [S5] |
| Three of the four audited authorities had run no general satisfaction survey and did not ask residents for feedback when handling ended. In the one that did survey, about a third (33.8%) of the 542 respondents were not satisfied with how their inquiry was handled. | [S5] |
| One audited city's online complaint form was available in Hebrew only, and not in Arabic. | [S5] |
| A study of 399,364 reports on a UK reporting service found that a successful first experience was associated with a 57% increase in the probability that a person submits a second report. | [S6] |

**What this evidence does and does not show.** It shows that residents use municipal
reporting channels at scale, that the channels are missing or weaker in many authorities,
especially in Arab society, that many authorities do not measure waiting times, that three of
the four authorities audited in depth did not ask residents for feedback, and that a
response matters for continued reporting. It does not measure the
proposed product. The last row comes from the United Kingdom and may not transfer to Israel.

**No primary research was carried out.** The team has not interviewed residents or municipal
staff and has run no survey. The only first-hand input was an in-class client role-play, which
is not evidence about real users. Whether the course requires user interviews for this
assignment is an open question for the lecturer (OQ-20).

### 3.3 Why a solution is needed

In the team's view, residents need a way to send a report that is complete the first time, in their own language,
and to see what happened to it without calling again. Municipal staff need reports that
arrive with a photo, a location and a category. The evidence above suggests that today's
channels do not reliably provide this.

**Product hypothesis (an assumption, not yet validated).** If reporting takes one short form
with a photo, a location and a category, and every status change is visible with its date and
time, residents can report completely and follow their reports without follow-up calls. In
this project the hypothesis is tested only against the course targets in Section 6.

## 4. Target Audience and User Types

**Target market:** residents and municipal staff of Israeli municipalities. **This version:**
one simulated municipality, demonstrated with sample data from one neighbourhood (city and
neighbourhood not yet chosen, OQ-10).

There are three user types: Guest, Resident and Municipal Operator. A separate Administrator
role is not part of this version:
Operator accounts are created by the team outside the application, so no in-app
administration is needed.

| User type | Characteristics and needs | What the user may do | What the user may not do |
|---|---|---|---|
| **Guest** | Anyone who opens the application without signing in, for example to see what has been reported before deciding to report. | Open Home and City Reports; read how reporting works and the six categories; choose the language; sign in or create a Resident account (asked when pressing New Report). | Create a report; see any photo, exact location, reporter's name, Operator note or history; see My Reports content; use AI analysis. |
| **Resident** | Any person with a smartphone who notices a local issue. Reads Arabic, Hebrew or English. May use large text, a screen reader or reduced motion. Needs to complete a report within the G-1 target and to see what happened afterwards. | Create an account and sign in; view City Reports; create reports with photos, category, location and optional description; accept, change or ignore AI suggestions; switch AI suggestions off; view own reports and their history; change display name and language; reset password. *Should-have:* edit or withdraw a report while it is Submitted. | See any other resident's photos, exact location, name or history (only the public summary in City Reports); change a report after review has started; change any status except withdrawing an own Submitted report (Should-have); obtain the Operator role; delete history. |
| **Municipal Operator** | A person handling reports for the municipality. In this version, a team member signed in to an Operator account. Needs to see what was reported and where, and to record what was done. | Sign in; view all reports with photos, details, the AI Suggested mark and the reporter's display name; change status along the allowed transitions; add a note for the Resident with a status change; reject with a reason; hide a report from City Reports, with a reason; change display name and language. *Should-have:* filter the list, correct a category, set a priority, link a duplicate. | See a Resident's email address or other contact details; change a report's photos or description; delete a report or a history entry; change status outside the allowed transitions; reopen a report in a final status; create reports. |

**Illustrative user profiles.** These are assumptions used for design. They are not based on
interviews (Section 3.2).

- *Resident reporter.* Notices a broken streetlight on the way home, has one free hand and a
  few minutes, and wants confirmation that the report was received and later seen.
- *Municipal operator.* Works through a list of new reports, needs to recognise the issue from
  the photo and location without contacting the reporter, and records each step.

**Permission matrix (Must-have actions).**

| Action | Guest | Resident | Municipal Operator |
|---|:---:|:---:|:---:|
| Open Home and City Reports (public summary only) | Yes | Yes | Yes |
| Create an account through the application | Yes (becomes a Resident) | — | No (account provided by the team) |
| Create a report | No (asked to sign in) | Yes | No |
| View a report's photos, exact location and history | No | Own reports only | All reports |
| See the reporter's display name | No | Own | Yes |
| See the reporter's email address | No | Own (in the account) | No |
| Change a report's status | No | No | Yes, allowed transitions only |
| Add a note or a rejection reason | No | No | Yes, with a status change |
| Hide a report from City Reports | No | No | Yes, with a reason |
| Edit or delete a history entry | No | No | No |
| Delete a report | No | No | No |
| Switch AI suggestions on or off | No | Yes | Not applicable |
| Change display name | No | Yes | Yes |
| Change language | Yes | Yes | Yes |
| Change own role | No | No | No |

**DG-01 — Use case diagram: who can do what**

*What it shows.* The three user types, the external AI service, and the Must-have use cases
with the functional requirements that define them. *Why it matters.* It fixes the boundary
between the roles that Sections 8 and 9 rely on.

```mermaid
flowchart LR
    G(["Guest"])
    R(["Resident"])
    O(["Municipal Operator"])
    AI(["External AI service"])
    subgraph APP["FixMyCity, first version (Must-have use cases)"]
        UC0["UC-0 Browse Home and City Reports<br/>FR-65, FR-67, FR-71"]
        UC1["UC-1 Sign in, create an account, settings<br/>FR-01 to FR-08, FR-66, FR-72"]
        UC2["UC-2 Create and submit a report<br/>FR-09 to FR-20, FR-68, FR-69"]
        UC3["UC-3 Review an AI category suggestion<br/>FR-23 to FR-32"]
        UC4["UC-4 Follow own reports<br/>FR-34 to FR-38"]
        UC5["UC-5 View all reports<br/>FR-43 to FR-45"]
        UC6["UC-6 Change status, add a note, reject<br/>FR-46 to FR-51"]
        UC7["UC-7 Hide a report from City Reports<br/>FR-70"]
    end
    G --- UC0
    G --- UC1
    R --- UC0
    R --- UC1
    R --- UC2
    R --- UC3
    R --- UC4
    O --- UC0
    O --- UC1
    O --- UC5
    O --- UC6
    O --- UC7
    UC2 -. "includes" .-> UC3
    UC3 --- AI
```

## 5. Existing Solutions and Differentiation

The services below were reviewed on 12 November 2026 from their own public pages. A cell
marked **n/s** means *not stated in the pages reviewed*; it does not mean the capability is
missing.

| Solution | What it does (from the cited pages) |
|---|---|
| **Municipal telephone call centre (106)** | Receives residents' messages by phone, records and routes them, follows up the repair [S4]. Operated by 75% of local authorities [S4]. |
| **106 Plus application, Tel Aviv-Yafo** | The city's application for its 106 Plus service centre. It "allows reporting events and hazards around the city and following the handling status of the report"; a photo can be attached. The same service is reachable by phone, WhatsApp and an online form; status can be checked for reports that are not anonymous [S12][S13]. |
| **Jerusalem Municipality application** | A general city application: information, payments and forms, and reporting to the 106 call centre [S14]. |
| **FixMyStreet (mySociety, United Kingdom)** | An independent website and applications. The user places a pin on a map and describes the problem; the report is sent to the responsible council and published on the site. The council replies to the reporter directly. Since January 2026 a report can start from a photo, whose stored location data is used to place the pin. Possible duplicates are shown so that a user can follow an existing report instead [S7][S8][S9]. |
| **SeeClickFix 311 CRM (CivicPlus, United States)** | A product sold to local governments. Residents submit requests through a mobile application and a web portal, "view the status and history of their service requests", receive automated status updates, and can follow neighbours' requests. It can "automatically detect duplicate requests before they're submitted" [S10][S11]. |

**Comparison of capabilities**

| Capability | Phone 106 | 106 Plus (Tel Aviv-Yafo) | Jerusalem app | FixMyStreet | SeeClickFix | **FixMyCity, first version** |
|---|:---:|:---:|:---:|:---:|:---:|:---:|
| Report with a photo | No | Yes [S12] | n/s | Yes [S9] | n/s | **Yes (Must)** |
| Location captured by the device or on a map | No | n/s | n/s | Yes [S7] | Yes [S10] | **Yes (Must)** |
| Reporter can follow status in the application | n/s | Yes [S13] | n/s | Yes, replies and updates [S7] | Yes [S10] | **Yes, with timestamped history (Must)** |
| Other people's reports are public | No | n/s | n/s | Yes [S7] | Partly [S10] | **A limited summary only (Must)** |
| Possible duplicates shown before submitting | No | n/s | n/s | Yes [S9] | Yes [S11] | Should |
| Category suggested from the photo by AI | No | n/s | n/s | n/s | n/s | **Yes (Must)** |
| Arabic, Hebrew and English interface | n/s | n/s | n/s | n/s | n/s | **Yes (Must)** |
| Connected to a real municipality | Yes | Yes | Yes | Yes (UK councils) | Yes (customer governments) | **No (simulated)** |

**What is missing, from the target audience's point of view**

- The municipal applications reviewed each serve one city [S12][S14]. A resident of an
  authority without such an application, or without a call centre at all (about 23% of
  authorities, and about 58.5% in Arab society [S5]), may have no comparable channel.
- FixMyStreet states that it covers the United Kingdom [S7]. SeeClickFix is available where a
  local government has bought it [S10]. Neither page reviewed mentions Israel.
- None of the pages reviewed states that the service suggests a category from the photo, or
  that its interface is offered in Arabic, Hebrew and English. This is an absence of a
  statement, not proof of absence.

**Advantage and distinctiveness of FixMyCity (as designed)**

1. Arabic, Hebrew and English with full right-to-left layout are Must-have from the first
   version, not an addition.
2. A category suggestion from the photo, which the Resident must accept or change, with
   manual reporting always available.
3. City Reports shows what has been reported without exposing anyone: no photos, no exact
   location and no names are public.
4. Every status change is kept in a history with its date and time, and cannot be edited.

**Honest limitation.** The existing services are connected to real authorities that repair
things. FixMyCity's first version is a simulation and repairs nothing.

## 6. Goals and Success Metrics

All targets were set by the team as acceptance targets. **None has been measured yet.** The
date of the final demonstration is not known (OQ-21), so the time frame is a milestone.

| ID | Goal | Metric: what is measured | Target (number) | By when |
|---|---|---|---|---|
| G-1 | Reporting is quick | Time from opening New Report (SCR-06) to the confirmation (SCR-10) | Median of 90 seconds or less over 10 timed trials | Final demonstration milestone |
| G-2 | Reports arrive complete | Share of submitted reports that contain at least one photo, a category and a location | 100% | Final demonstration milestone |
| G-3 | Follow-up is visible | Share of Operator status changes that are recorded in the history and visible to the report's owner with date and time | 100% | Final demonstration milestone |
| G-4 | Usable in three languages | Share of interface texts on Must-have screens available in English, Arabic and Hebrew | 100% | Final demonstration milestone |
| G-5 | Accessible | Share of the accessibility requirements NFR-A1 to NFR-A13 that can be tested in the available environments and pass on Must-have screens | 100%; requirements that cannot be tested are listed | Final demonstration milestone |
| G-6 | The AI suggestion is useful | Correct category suggestions on the evaluation set (Section 11.5) | At least 80 of the 100 photographs in the five named categories (*provisional*) | Before an AI service is chosen, and again at the final demonstration milestone |

**How each metric is measured**

- **G-1.** Each trial uses a signed-in Resident, a photo chosen from the photo library,
  permissions already granted, automatic location, and an accepted AI suggestion. The device
  or emulator, the network conditions and every individual duration are recorded. Ten
  controlled trials do not show that every user can report within 90 seconds.
- **G-2.** Automated validation tests, plus inspection of every report created in the scripted
  end-to-end runs.
- **G-3.** Scripted end-to-end scenarios that perform each allowed status change and then
  check the owner's Report Detail screen.
- **G-4.** A check of the translation files and a review of each Must-have screen by both team
  members in each language.
- **G-5.** One documented test per requirement and screen, with evidence.
- **G-6.** The evaluation procedure in Section 11.5.

**Not a target of this project.** A first status update within 48 hours is a possible
objective for a real municipal deployment. The first version records the submission time and
the time of the first Operator update so that this can be measured later. It is not promised
and is not a course target.

## 7. Product Scope and Prioritisation

Priorities use the MoSCoW method named in the assignment [S1]: **Must**, **Should**,
**Could**, **Won't** (not in this version).

### 7.1 Capabilities of the full product

Accounts and profiles; reporting with photos, category, location and description; AI
assistance for category, description and duplicate detection; tracking with history and
notifications; an Operator workflow with filtering, correction, priority, duplicate linking
and statistics; three interface languages; and, later, a web dashboard for Operators,
routing of reports by area, and integration with real municipal systems.

### 7.2 The MVP: what the first version must contain

The MVP is the 16 Must-have features below. **It is complete when a Guest can browse City
Reports without an account, a Resident can create an account, submit a report with a photo, a category and a location (with or without an AI
suggestion), and see every status change made by an Operator, in English, Arabic and
Hebrew, with all Must-have requirements of Sections 8 and 13 met.** No Should-have feature
is started before this works end to end.

| Feature | Capability | Requirements |
|---|---|---|
| C-01 | Registration, sign-in, sign-out, password reset, simulation notice, end of session | FR-01 to FR-05, FR-71, FR-72 |
| C-02 | Profile: display name and language | FR-06, FR-07 |
| C-03 | Create a report: category, photo, location, optional description | FR-09, FR-13, FR-16 to FR-20 |
| C-04 | Take photos with the camera or choose them from the photo library | FR-10 to FR-12 |
| C-05 | Automatic location when permission is granted | FR-14 |
| C-06 | Manual location when location is refused, unavailable or wrong | FR-15 |
| C-08 | My Reports and Report Detail with timestamped history | FR-34, FR-35, FR-37, FR-38 |
| C-10 | In-app indication of status changes | FR-36 |
| C-15 | Operator report list | FR-43 |
| C-17 | Operator report detail | FR-44, FR-45 |
| C-18 | Operator status updates with optional notes | FR-46, FR-47, FR-49, FR-50, FR-51 |
| C-19 | Rejection with a mandatory reason | FR-48 |
| C-24 | AI category suggestion from the photo, confirmed by the Resident, with manual fallback | FR-08, FR-23 to FR-32 |
| C-28 | English, Arabic and Hebrew with right-to-left support | FR-07, FR-61 to FR-64 |
| C-29 | History of status changes and Operator actions | FR-58, FR-59, FR-60 |
| C-13 | Guest access and the public City Reports list (limited summary), with Operator hiding | FR-65 to FR-70 |

### 7.3 Should-have and Could-have (only after the MVP works)

| Feature | Capability | Priority | Requirements |
|---|---|---|---|
| C-07 | Adjust the location with a pin on a map | Should | FR-21 |
| C-31 | Map view of City Reports | Should | No requirement written yet |
| C-09 | Edit or withdraw a report while it is Submitted | Should | FR-39, FR-40 |
| C-12 | Possible-duplicate suggestions while creating a report | Should | FR-22 |
| C-14 | Self-service account deletion. *Blocked until the privacy and retention questions are decided (OQ-15).* | Should | No requirement written yet |
| C-16 | Operator filtering by status and category | Should | FR-52 |
| C-20 | Operator correction of the category | Should | FR-53 |
| C-21 | Operator priority | Should | FR-54 |
| C-22 | Link duplicate reports | Should | FR-55 |
| C-25 | AI-suggested description | Should | FR-33 |
| — | "Liquid Glass" visual style: a visual direction, never at the cost of accessibility or performance | Should | NFR-U4 |
| C-11 | Push notifications on status changes | Could | FR-41 |
| C-23 | Operator summary counts | Could | FR-56 |
| C-26 | AI comparison of reports to improve duplicate detection | Could | FR-57 |
| C-30 | Offline drafts, sent when a connection returns | Could | FR-42 |

The statuses Withdrawn and Duplicate are reachable only when C-09 and C-22 are built. The
Must-have workflow uses the other five statuses and works without them.

### 7.4 After the first version

A web dashboard for Operators; routing reports to the right authority by area; integration
with real municipal systems; an Administrator role; other sign-in methods.

### 7.5 Explicitly not included in this project version (Won't)

- "Me too" votes and comments on reports (City Reports is a read-only list).
- Verifying a Resident's email address before they can report.
- AI-generated priority recommendations for Operators (C-27).
- A separate web dashboard, and an Administrator role.
- Sign-in with Google, Apple or a telephone number.
- Integration with, or delivery of reports to, real municipal systems.
- Any guaranteed response or repair time.
- Automatic translation of text written by users.
- Payments or subscriptions.
- Chat or comments between Residents and Operators.

## 8. Functional Requirements

The use case diagram DG-01 (Section 4) groups these requirements by user type.
Each requirement states what the application allows or does, in a form that can be tested.
No requirement names a technology, as the assignment and the course exercises require [S1][S2][S3]. "Both" means Resident and Municipal Operator; "All" adds the Guest. Values
marked *provisional* are accepted for now and are confirmed later (Section 15).

### 8.1 Accounts, roles and settings

| ID | Requirement | User type | Priority |
|---|---|---|---|
| FR-01 | A person can create a Resident account by entering a display name, an email address and a password. The display name has 2 to 40 characters and the password at least 8 characters (*provisional*, OQ-12). An email address that is not in a valid format, or that already has an account, is refused with a message next to the field to correct. | Resident | Must |
| FR-02 | A registered user can sign in with their email address and password. A failed sign-in keeps the user on Sign In and shows a message that the email address or password is incorrect. | Both | Must |
| FR-03 | A signed-in user can sign out. After signing out, the application returns to Home as a Guest, and none of the account's own reports or private data is shown until the next sign-in. | Both | Must |
| FR-04 | A user can request a password reset for their email address and set a new password through a message sent to that address. | Both | Must |
| FR-05 | After sign-in the application shows only the screens and actions of the account's role; a Guest sees only what FR-65 and FR-67 allow. Registration always creates a Resident account; a Municipal Operator account cannot be created or obtained through the application. | Both | Must |
| FR-06 | A user can change their display name (2 to 40 characters, *provisional*). | Both | Must |
| FR-07 | A user, including a Guest, can choose English, Arabic or Hebrew on Home, on Sign In and in Settings. The first launch uses the device language when it is one of the three, and English otherwise. A change applies to every screen immediately, without signing out. | All | Must |
| FR-08 | A Resident can switch AI suggestions off and on in Settings. While they are off, no photo is sent for AI analysis. | Resident | Must |

### 8.2 Creating a report

| ID | Requirement | User type | Priority |
|---|---|---|---|
| FR-09 | A Resident can create a report consisting of one to three photos, exactly one category, one location and an optional description. | Resident | Must |
| FR-10 | A Resident can add each photo either by taking it with the device camera or by choosing it from the device's photo library, and can view, remove or replace the selected photos before submitting. A fourth photo cannot be added. | Resident | Must |
| FR-11 | If camera access is refused, choosing from the photo library stays available. If neither source is available, the form states that a photo is required and how to allow access in the device settings, and the report cannot be submitted. | Resident | Must |
| FR-12 | If a selected photo cannot be read, or cannot be reduced to the stored-photo limit (NFR-P7, *provisional*), the application says so and asks the Resident to choose another photo. No photo is removed from a report without the Resident being told. | Resident | Must |
| FR-13 | The category is exactly one of six values: Road and potholes; Streetlights; Sidewalks; Waste and illegal dumping; Damaged public property; Other. The Resident can select or change it at any time before submitting. | Resident | Must |
| FR-14 | When the Resident has allowed location access, the application obtains the device's current position, shows that a position was obtained, and attaches it to the report. If no position is obtained within 10 seconds, or access is refused, the application offers manual location entry. | Resident | Must |
| FR-15 | The Resident can type the location, in addition to or instead of the detected position, without granting location access. The screen shows guidance to enter a street, an address, a landmark or a named public place. Text that is empty or contains only spaces is refused. Typed text is stored and displayed as text, and is never presented as coordinates or as a verified address. | Resident | Must |
| FR-16 | The description is optional and has at most 500 characters. The form shows the limit and the current count. Characters beyond 500 are not accepted, and text is never shortened without the Resident's action. | Resident | Must |
| FR-17 | Submission is refused while a photo, the category, the location or the public street or area (FR-68) is missing. Each missing item is named next to its field, and everything already entered stays in the form. | Resident | Must |
| FR-18 | On successful submission the report is stored with the status Submitted, its submission date and time, and a first history entry. The Resident sees a confirmation with a link to the new report. | Resident | Must |
| FR-19 | One submission creates exactly one report and one first history entry, even when the Resident presses Submit more than once or retries after an error or a timeout. | Resident | Must |
| FR-20 | If submission fails, the application states that the report was not submitted, keeps the entered data and selected photos for as long as the application stays open, and offers Retry. | Resident | Must |
| FR-21 | The Resident can adjust the report's position on a map. The position can also be set without a dragging gesture. | Resident | Should |
| FR-22 | Before submission, for a report that has coordinates, the application shows up to three possible duplicates: reports of the same category within 100 metres whose status is Submitted, In Review or In Progress (*values proposed*, OQ-17). For each it shows only category, status, street or area and submission date, the same fields as City Reports (FR-67). The Resident can still submit a new report. | Resident | Should |

### 8.3 AI category suggestion

| ID | Requirement | User type | Priority |
|---|---|---|---|
| FR-23 | Before a Resident's first AI analysis, and again each time they switch AI suggestions back on, the application explains that the first photo will be sent to an external AI service, for what purpose, and that the result is a suggestion and not a verified decision, and offers Accept and Decline. Declining switches AI suggestions off (FR-08) and returns to the form with manual category selection. | Resident | Must |
| FR-24 | When AI suggestions are on and the explanation has been accepted, adding the first photo to a report starts one AI analysis of that photo without further action. The second and third photos are never sent for analysis. | Resident | Must |
| FR-25 | An AI analysis returns exactly one of the six categories or "No Suggestion". A returned category is shown with the label "AI Suggestion" and without any confidence value or percentage. | Resident | Must |
| FR-26 | An AI suggestion becomes the report's category only when the Resident accepts it (DP-01). It never replaces a category the Resident has already selected; in that case it is shown separately as a suggestion. No AI result submits a report. | Resident | Must |
| FR-27 | While an AI analysis is running, the form shows that analysis is in progress, and every field, including the category, stays usable. | Resident | Must |
| FR-28 | An AI analysis ends after at most 10 seconds. A report has at most two AI analyses. The first starts automatically (FR-24). The second starts only when the Resident asks for it, and is offered only if the Resident has not selected a category and either the first analysis produced no category or the first photo has since been changed. | Resident | Must |
| FR-29 | When an analysis produces no category (time limit reached, AI service unavailable, no connection, an answer that is not one of the seven permitted values, or "No Suggestion"), the application shows a message that no suggestion is available, leaves the form and photos unchanged, and lets the Resident select a category and submit. Nothing is displayed as an AI suggestion unless a permitted category was returned. | Resident | Must |
| FR-30 | When the first photo is removed or replaced, the suggestion made for the earlier photo is cleared, a result that arrives later for the earlier photo is discarded, a category the Resident selected manually is kept (a category set by accepting the earlier suggestion: DP-02), and the limit of two analyses per report is not reset. | Resident | Must |
| FR-31 | Only the first photo, with its embedded metadata removed, is sent for AI analysis. The Resident's name, email address, telephone number, account identifier, location and description are not sent to the AI service. | Resident | Must |
| FR-32 | For each report the application records the AI-suggested category (if any), the category the Resident submitted, whether the suggestion was accepted or changed, and the date and time of each. | Resident | Must |
| FR-33 | On the Resident's request, and only while AI suggestions are on, the application proposes a description of at most 500 characters based on the first photo, in the current interface language, labelled as an AI suggestion. The Resident can edit, accept or discard it. At most two requests per report. If no usable text is returned, the description field is left as it was. | Resident | Should |

### 8.4 Following reports

| ID | Requirement | User type | Priority |
|---|---|---|---|
| FR-34 | My Reports lists only the signed-in Resident's reports, each with its category, current status and submission date, most recently submitted first (DP-03). When there are no reports, the screen says so and offers New Report. | Resident | Must |
| FR-35 | The Resident can open any of their reports and see its photos, category, location, description, current status and complete history, with the date and time of every entry and any Operator note or rejection reason. | Resident | Must |
| FR-36 | A report whose status has changed since the Resident last opened it carries an "Updated" marker in My Reports, and the My Reports navigation item shows the number of such reports. Opening a report removes its marker. | Resident | Must |
| FR-37 | Opening or refreshing My Reports or Report Detail shows the status currently stored for each report. | Resident | Must |
| FR-38 | A Resident cannot view, change or receive any other resident's report through the application, except the public summary of FR-67 and the limited information in FR-22 and FR-55. | Resident | Must |
| FR-39 | While a report's status is Submitted, its owner can edit its photos, category, location and description. Each edit adds a history entry with its date and time, the fields changed and, for category, location and description, the previous and new values. An edit attempted after the status has changed is refused with a message, and the current report is shown. | Resident | Should |
| FR-40 | While a report's status is Submitted, its owner can withdraw it after confirming. The status becomes Withdrawn, with a history entry. A withdrawal attempted after the status has changed is refused with a message, and the current report is shown. | Resident | Should |
| FR-41 | A Resident who has allowed notifications receives a notification when the status of one of their reports changes. Without that permission, the in-app markers of FR-36 work unchanged. | Resident | Could |
| FR-42 | A Resident can save an unfinished report on the device and submit it when a connection is available. | Resident | Could |

### 8.5 Operator workflow

| ID | Requirement | User type | Priority |
|---|---|---|---|
| FR-43 | Operator Reports lists the reports of all residents in one list, each with its category, current status, submission date and location, most recently submitted first (DP-03). When there are no reports, the screen says so. | Operator | Must |
| FR-44 | An Operator can open any report and see its photos, category, whether the category came from an accepted AI suggestion ("AI Suggested") and what the AI suggested, its location (the text, and coordinates when available), description, the reporter's display name, current status and complete history. No email address or other contact detail of the Resident is shown. | Operator | Must |
| FR-45 | Opening or viewing a report changes neither its status nor what its owner may do with it. | Operator | Must |
| FR-46 | An Operator can change a report's status only along these transitions: Submitted to In Review; In Review to In Progress, Resolved or Rejected; In Progress to Resolved or Rejected. Any other change is refused. (In Review to Duplicate is added by FR-55.) | Operator | Must |
| FR-47 | With a status change the Operator can add a note of at most 500 characters, which the report's owner sees in the history. A note cannot be added without a status change. | Operator | Must |
| FR-48 | Changing a status to Rejected requires a reason of 1 to 500 characters that does not consist only of spaces. The report's owner sees the reason in the history. | Operator | Must |
| FR-49 | A report whose status is Resolved, Rejected, Duplicate or Withdrawn cannot be moved to any other status. | Both | Must |
| FR-50 | If a report has changed since the Operator opened it, the Operator's status change is refused; the Operator is told that the report has changed and is shown its current state before trying again. An earlier change is never overwritten. | Operator | Must |
| FR-51 | An Operator cannot delete a report and cannot change a report's photos or description. | Operator | Must |
| FR-52 | An Operator can filter the list by status and by category. | Operator | Should |
| FR-53 | An Operator can correct the category of a report that is In Review or In Progress to another of the six values. The history records the previous and the new category; the owner sees the correction in the history; the category the Resident submitted stays recorded. | Operator | Should |
| FR-54 | An Operator can set a priority of Low, Medium or High on a report that is In Review or In Progress. The priority is unset by default and is never shown to Residents. | Operator | Should |
| FR-55 | An Operator can move a report from In Review to Duplicate by selecting the existing report it duplicates; the change is refused if no report is selected. Both reports keep their owner, content and history. The owner of the duplicate sees the linked report's current status and category, and nothing about its owner. (Which reports may be selected: OQ-17.) | Operator | Should |
| FR-56 | An Operator can view the number of reports by status and by category. | Operator | Could |
| FR-57 | The application compares reports with AI assistance to improve duplicate suggestions. Not scheduled until its own privacy rules are defined (OQ-18). | Both | Could |

### 8.6 History and authorisation

| ID | Requirement | User type | Priority |
|---|---|---|---|
| FR-58 | Every status change, and every change made under FR-39, FR-40, FR-53, FR-55 and FR-70, adds a history entry holding who made it (Resident or Operator), what changed, the previous and new values, any note or reason, and the date and time. A change and its history entry are saved together or not at all. | Both | Must |
| FR-59 | History entries cannot be edited or deleted by any user. | Both | Must |
| FR-60 | Every request to read or change data is checked at the place where the data is held: against the signed-in account's role and ownership, or, for a request without an account, against what FR-65 and FR-67 allow. A request the account is not permitted to make is refused, whichever screen or tool it comes from. A user cannot change their own role. | All | Must |

### 8.7 Languages

| ID | Requirement | User type | Priority |
|---|---|---|---|
| FR-61 | Every interface text (labels, messages, errors, category and status names, the AI explanation) is available in English, Arabic and Hebrew. | All | Must |
| FR-62 | In Arabic and Hebrew the layout, alignment, navigation order, back indicators and the status history are mirrored right-to-left. Photos, maps and the application logo are not mirrored. | All | Must |
| FR-63 | Text entered by users is displayed as entered, in its own reading direction, and is not translated. Mixed text, such as Arabic or Hebrew with numbers or an English street name, keeps each part in its correct reading direction. | All | Must |
| FR-64 | Numbers use the digits 0 to 9 in all three languages. Dates and times follow the format of the selected language. | All | Must |

### 8.8 Guest access and City Reports

| ID | Requirement | User type | Priority |
|---|---|---|---|
| FR-65 | Without signing in, a person (a Guest) can open the application and use Home, City Reports and Settings (language only). Home explains how reporting works and shows the six categories. My Reports tells a Guest that signing in is needed to see their own reports and offers Sign In and Create Account. | Guest | Must |
| FR-66 | When a Guest presses New Report, Sign In opens and offers Create Account; no report form is shown before sign-in. After a Resident signs in or creates an account from there, New Report opens. An Operator who signs in goes to Operator Reports. | Guest | Must |
| FR-67 | City Reports lists the reports of all Residents, most recently submitted first, showing for each only its category, current status, submission date, street or area (FR-68) and description. Photos, coordinates, the typed location, the reporter's name or contact details, Operator notes, rejection reasons, history, priority and AI data are never shown. Reports hidden by an Operator (FR-70) and withdrawn reports are not listed. When there are no reports, the screen says so. | All | Must |
| FR-68 | Each report has a public street or area: the street name without a house number, or the neighbourhood when no street is identified. When a position was obtained, it is filled in from that position; when the location was only typed, the Resident enters it. The Resident can see and correct it before submitting, and the form asks for no house number. | Resident | Must |
| FR-69 | Before submitting, New Report states which parts of the report will appear in City Reports (category, status, date, street or area, description) and that photos, the exact location and the Resident's name will not. The description field asks the Resident not to include names or contact details. | Resident | Must |
| FR-70 | An Operator can hide a report from City Reports, for example because its description is offensive or names a person, by giving a reason of 1 to 500 characters, and can show it again. Hiding changes nothing else about the report. Each change is recorded in the history, and the owner sees it with the reason. | Operator | Must |
| FR-71 | Home and Create Account state that FixMyCity is a course project with a simulated municipality: reports are not sent to any real authority, and team members acting as Operators see the reports. | All | Must |
| FR-72 | If the sign-in session ends while the application is open, the next action that needs an account opens Sign In with a message that the user must sign in again (DP-07). A report form that was not submitted is lost, as NFR-C4 states. | Both | Must |

Accessibility requirements apply to every screen and are listed as NFR-A1 to NFR-A13 in
Section 13.

## 9. User Stories and Use Scenarios

Each story names the requirements it implements and the screens it uses. Acceptance criteria
are written as Given / When / Then and are marked **H** (happy path), **E** (error state) or
**X** (edge case: empty input, missing data, repeated action). The acceptance criteria are
also the acceptance tests referenced in Appendix A. Should-have stories are marked.
The Should-have map pin (FR-21) and the Could-have features (FR-41, FR-42, FR-56, FR-57)
have no stories yet; they are written when a feature is scheduled.

### 9.1 Accounts and language

**US-01 — Create an account and keep my display name correct** · FR-01, FR-05, FR-06 · SCR-02, SCR-04
*As a Resident, I want to create an account with my name, email address and password, and to correct my name later, so that I can submit reports and follow them.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-01.1 | H | A visitor is on Create Account | They enter a display name of 2 to 40 characters, a valid email address that has no account, and a password of at least 8 characters, and confirm | A Resident account is created; New Report opens if the visitor came from New Report, otherwise My Reports opens and shows that there are no reports yet |
| AC-01.2 | E | A visitor is on Create Account | The email address is not in a valid format, or the password has fewer than 8 characters | No account is created; a message next to each affected field says what to correct; the other fields keep their values |
| AC-01.3 | X | An account already exists for the email address | The visitor submits the form with that address | No second account is created; the visitor is told an account cannot be created with this address and is offered Sign In and Reset Password |
| AC-01.4 | X | An account was just created | The new user looks at the available screens | The role is Resident; no Operator screen or action is available |
| AC-01.5 | H | A signed-in user is in Settings | They change the display name to another name of 2 to 40 characters and save | The new name is stored; Operators see it on that user's reports |
| AC-01.6 | E | A signed-in user is in Settings | They enter a display name of one character, or only spaces | The change is refused with a message next to the field; the previous name stays |

**US-02 — Sign in and reach my role's home screen** · FR-02, FR-03, FR-05, FR-72 · SCR-01, SCR-17
*As a registered user, I want to sign in and see the screens for my role, so that I can do my own tasks and nothing else.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-02.1 | H | A Resident account exists | The user signs in with the correct email address and password | New Report (SCR-06) opens if they came from New Report, otherwise My Reports (SCR-05) |
| AC-02.2 | H | A Municipal Operator account exists | The user signs in correctly | Operator Reports (SCR-12) opens; New Report and My Reports are not offered |
| AC-02.3 | E | Any account | The password is wrong | The user stays on Sign In and sees that the email address or password is incorrect |
| AC-02.4 | E | The device has no connection | The user tries to sign in | A message says sign-in needs a connection and offers Retry |
| AC-02.5 | X | A user is signed in | They sign out and then use the device's back action | Home (SCR-17) is shown as for a Guest; none of the account's reports or private data is visible |
| AC-02.6 | X | A user is signed in and their session ends while the application is open | They perform an action that needs an account | Sign In opens with a message that they must sign in again (FR-72) |

**US-03 — Reset my password** · FR-04 · SCR-03
*As a registered user, I want to reset a forgotten password, so that I can get back into my account.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-03.1 | H | A user with an account is on Reset Password | They enter their email address and confirm, then follow the message they receive and set a new password | They can sign in with the new password and not with the old one |
| AC-03.2 | E | A user is on Reset Password | The email address is not in a valid format | The request is refused with a message next to the field |
| AC-03.3 | X | A user is on Reset Password | They enter a valid address that has no account | The screen shows the same confirmation as for a registered address (DP-04) and no message is sent |
| AC-03.4 | E | The device has no connection | They confirm | A message says the request was not sent and offers Retry |

**US-04 — Use the application in my language** · FR-07, FR-61 to FR-64 · SCR-17, SCR-04, all screens
*As a user who reads Arabic, Hebrew or English, I want the application in my language, so that I can use every screen without guessing.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-04.1 | H | The device language is Arabic and the application is opened for the first time | Home appears | It is in Arabic and laid out right-to-left |
| AC-04.2 | X | The device language is not English, Arabic or Hebrew | The application is opened for the first time | Home appears in English |
| AC-04.3 | H | A user is signed in with the interface in English | They choose Hebrew in Settings | Every screen is in Hebrew and right-to-left immediately; the user stays signed in |
| AC-04.4 | X | A report has a description written in Arabic | It is viewed with the interface in English | The description is shown as written, right-to-left, and is not translated |
| AC-04.5 | X | The interface is in Arabic | A submission date and a character count are shown | They use the digits 0 to 9 |
| AC-04.6 | X | The interface is in Arabic or Hebrew | A report photo and the logo are shown | Neither is mirrored |

### 9.2 Creating a report

**US-05 — Report an issue with a photo, a category and a location** · FR-09, FR-10, FR-13, FR-14, FR-16, FR-18 · SCR-06, SCR-10
*As a Resident, I want to report an issue in one short form, so that the municipality receives a complete report without calling me.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-05.1 | H | A signed-in Resident with a connection has allowed location access | They add one photo from the photo library, select "Streetlights", see that a position was obtained, and press Submit | One report is created with the status Submitted and its date and time; Report Submitted (SCR-10) shows a confirmation with a link; the report is first in My Reports |
| AC-05.2 | H | The same Resident | They add three photos and a description of exactly 500 characters and submit | The report is accepted with all three photos and the full description |
| AC-05.3 | X | Three photos are selected | The Resident looks for a way to add a fourth | Adding a photo is not offered, and the form states that three is the maximum |
| AC-05.4 | X | The description has 500 characters | The Resident types another character | The character is not accepted; the count stays at 500 / 500; no text is removed |
| AC-05.5 | X | A photo is selected | The Resident removes it and chooses another | The form shows the new photo only |

**US-06 — Be told exactly what is missing** · FR-17, FR-15 · SCR-06
*As a Resident, I want the form to tell me what is missing, so that I can fix it and submit.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-06.1 | E | The form has a category and a location but no photo | The Resident presses Submit | Nothing is submitted; a message next to Photos says at least one photo is required; the other fields keep their values |
| AC-06.2 | E | The form has a photo and a location but no category | The Resident presses Submit | Nothing is submitted; a message next to Category says a category is required |
| AC-06.3 | X | The Resident typed only spaces as the location | They confirm the location | The location is refused; the guidance on what to enter is shown |
| AC-06.4 | X | Photo, category and location are all missing | The Resident presses Submit | Each of the three is named next to its own field |

**US-07 — Give the location when automatic detection is refused or fails** · FR-14, FR-15 · SCR-06, SCR-08
*As a Resident, I want to type the location myself, so that I can report without sharing my device's position or when it cannot be found.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-07.1 | E | The Resident has refused location access | They open New Report | Manual entry is offered with guidance; the report can be submitted with a typed location |
| AC-07.2 | E | Location access is allowed | No position is obtained within 10 seconds | Manual entry is offered; the rest of the form is unchanged |
| AC-07.3 | X | A position was obtained but the Resident judges it wrong | They choose Enter manually and type a location | The typed text is saved with the report and shown as typed text, not as coordinates |
| AC-07.4 | X | A report was submitted with a typed location only | An Operator opens it | The location text is shown and no coordinates are shown |

**US-08 — Add a photo when access is refused or the photo cannot be used** · FR-11, FR-12 · SCR-06
*As a Resident, I want to know why a photo cannot be added and what to do, so that I can still complete my report.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-08.1 | E | The Resident has refused camera access | They add a photo | Choosing from the photo library is available |
| AC-08.2 | E | Neither the camera nor the photo library is available | They try to add a photo or to submit | The form says a photo is required and how to allow access in the device settings; nothing is submitted |
| AC-08.3 | E | A chosen file cannot be read as a photo | It is selected | A message says the photo cannot be used and asks for another; photos already selected stay |

### 9.3 AI category suggestion

**US-09 — Decide whether AI may analyse my photo** · FR-08, FR-23, FR-31 · SCR-07, SCR-04
*As a Resident, I want to be told what happens to my photo and to refuse if I prefer, so that AI is used only with my agreement.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-09.1 | H | A Resident has never used AI analysis and AI suggestions are on | They add the first photo | AI Explanation (SCR-07) appears before any photo is sent, saying that the first photo goes to an external AI service, why, and that the result is only a suggestion, with Accept and Decline |
| AC-09.2 | H | AI Explanation is shown | They accept | The analysis starts; the explanation does not appear for their next reports |
| AC-09.3 | X | AI Explanation is shown | They decline | No photo is sent; AI suggestions are off in Settings; the form continues with manual category selection |
| AC-09.4 | X | AI suggestions are off | They add a photo | No analysis starts and no explanation appears |
| AC-09.5 | X | The Resident switches AI suggestions back on | They add the first photo of a report | AI Explanation appears again before any photo is sent |
| AC-09.6 | H | An analysis is requested | The request is inspected in a test | It contains the first photo without embedded metadata and no name, email address, telephone number, account identifier, location or description |

**US-10 — Get a category suggestion and stay in control** · FR-24 to FR-27, FR-32 · SCR-06
*As a Resident, I want a suggested category that I can accept or change, so that reporting is quicker and the choice stays mine.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-10.1 | H | AI suggestions are on and the explanation was accepted | The Resident adds the first photo and "Road and potholes" is returned within 10 seconds | "Road and potholes" is shown with the label "AI Suggestion" and no percentage; pressing Accept sets it as the category |
| AC-10.2 | H | A suggestion is shown | The Resident chooses another category | The chosen category is used, and the report records that the suggestion was changed |
| AC-10.3 | X | An analysis is running and the Resident has already selected "Sidewalks" | The result "Road and potholes" arrives | The category stays "Sidewalks"; the result is shown separately as a suggestion |
| AC-10.4 | X | A suggestion is shown but not accepted, and no category is selected | The Resident presses Submit | Nothing is submitted; a message says a category is required (FR-17) |
| AC-10.5 | X | The first photo was analysed | The Resident adds a second and a third photo | No analysis is started for them |
| AC-10.6 | H | An analysis is running | The Resident edits the description or the location | The fields respond normally and a progress indication is visible |

**US-11 — Continue when AI cannot help** · FR-28, FR-29 · SCR-06
*As a Resident, I want to continue manually when no suggestion arrives, so that AI problems never stop my report.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-11.1 | E | An analysis is running | No result arrives within 10 seconds | The analysis ends; a message says no suggestion is available; photos and fields are unchanged; the Resident can select a category and submit |
| AC-11.2 | E | An analysis returns "No Suggestion" | The result arrives | The same message is shown; Try again is offered if the Resident has not selected a category |
| AC-11.3 | E | The AI service returns a value that is not one of the seven permitted values | The result arrives | It is treated as no suggestion; nothing is shown as an AI suggestion |
| AC-11.4 | X | Two analyses were already made for this report | The first photo is changed, or the Resident looks for Try again | Try again is not offered and no third analysis starts |
| AC-11.5 | E | The device has no connection | The Resident adds the first photo | The message that no suggestion is available is shown; manual selection and the rest of the form work |

**US-12 — Replace the first photo** · FR-28, FR-30 · SCR-06
*As a Resident, I want a suggestion to match the photo I actually submit, so that an old result never ends up on my report.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-12.1 | X | A suggestion is shown for photo A and no category is selected | The Resident replaces photo A with photo B | The suggestion is cleared; Try again is offered if one analysis remains |
| AC-12.2 | X | An analysis of photo A is running | The Resident replaces photo A, and the result for A arrives afterwards | The result is discarded and never shown |
| AC-12.3 | X | The Resident selected a category manually | They replace the first photo | The selected category is kept and no analysis is offered |

### 9.4 Submitting on an unreliable connection

**US-13 — Not lose my report on a bad connection** · FR-19, FR-20, NFR-C1 to NFR-C4 · SCR-06
*As a Resident, I want a failed submission to keep my work and never create two reports, so that I can simply try again.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-13.1 | E | A complete form, and the connection is lost | The Resident presses Submit | A message says the report was not submitted; all entered data and photos remain; Retry is offered |
| AC-13.2 | X | A complete form | The Resident presses Submit twice in quick succession | Exactly one report and one first history entry exist |
| AC-13.3 | X | The first attempt was stored but its confirmation never arrived | The Resident presses Retry | Exactly one report and one first history entry exist, and the confirmation is shown |
| AC-13.4 | E | A request receives no response for 15 seconds (*provisional*) | The Resident is waiting | An error with Retry is shown; the form is kept |
| AC-13.5 | X | The form has content that was not submitted | The Resident leaves New Report | A warning says the content will be lost, and the Resident can stay (DP-06) |

### 9.5 Following reports

**US-14 — Follow my reports** · FR-34 to FR-38 · SCR-05, SCR-11
*As a Resident, I want to see the status and history of my reports, so that I know what happened without calling.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-14.1 | H | A Resident has submitted reports | They open My Reports | Only their own reports are listed, each with category, status and submission date, newest first |
| AC-14.2 | H | A report has had two status changes | The Resident opens it | Report Detail shows the current status and a history with three entries, each with date and time, and any note |
| AC-14.3 | H | An Operator changed a report's status after the Resident last opened it | The Resident opens My Reports | The report shows "Updated" and the My Reports item shows the count; opening the report removes the marker and lowers the count by one |
| AC-14.4 | X | A Resident has no reports | They open My Reports | The screen says there are no reports yet and offers New Report |
| AC-14.5 | E | The device has no connection | The Resident opens or refreshes My Reports | A connection-error state with Retry is shown; no stored data is presented as current |
| AC-14.6 | X | A report was rejected with a reason | Its owner opens it | The status Rejected and the reason are shown in the history |

### 9.6 Operator workflow

**US-15 — See every submitted report** · FR-43 to FR-45 · SCR-12, SCR-13
*As a Municipal Operator, I want to see all reports and their details, so that I can decide what to handle.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-15.1 | H | Reports from several Residents exist | An Operator opens Operator Reports | All of them are listed with category, status, submission date and location |
| AC-15.2 | H | A report exists | The Operator opens it | Photos, category, location, description, the reporter's display name, status and history are shown; no email address or other contact detail is shown |
| AC-15.3 | X | A report has the status Submitted | The Operator opens it and goes back without acting | The status is still Submitted and the history has no new entry |
| AC-15.4 | H | A report's category came from an accepted AI suggestion | The Operator opens it | "AI Suggested" and the suggested category are shown |
| AC-15.5 | X | No reports exist | The Operator opens Operator Reports | The screen says there are no reports |
| AC-15.6 | E | The device has no connection | The Operator opens or refreshes the list | A connection-error state with Retry is shown |

**US-16 — Move a report through its statuses** · FR-46, FR-47, FR-58 · SCR-13, SCR-14
*As a Municipal Operator, I want to record each step of handling, so that the Resident can see progress.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-16.1 | H | A report has the status Submitted | The Operator chooses In Review and saves | The status is In Review; the history has a new entry with the Operator as actor, Submitted as previous and In Review as new status, and the date and time; the owner sees In Review with an "Updated" marker |
| AC-16.2 | H | A report is In Review | The Operator chooses In Progress, adds a note of up to 500 characters and saves | The owner sees the note in the history |
| AC-16.3 | E | The Operator is writing a note | They type a 501st character | The character is not accepted |
| AC-16.4 | X | A report has the status Submitted | The Operator opens Update Status | Only In Review is offered; a request to move it directly to Resolved is refused and nothing is saved |
| AC-16.5 | E | The save fails part-way | The Operator saves a status change | Neither the status nor the history changes; an error with Retry is shown |

**US-17 — Reject a report with a reason** · FR-48, FR-49 · SCR-14
*As a Municipal Operator, I want to give a reason when I reject a report, so that the Resident understands the decision.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-17.1 | H | A report is In Review | The Operator chooses Rejected, enters a reason and saves | The status is Rejected; the owner sees the reason in the history |
| AC-17.2 | E | The Operator chose Rejected | The reason is empty or contains only spaces | The change is refused with a message next to the reason field |
| AC-17.3 | X | A report is Rejected | The Operator opens it | No status change is offered |

**US-18 — Not overwrite another Operator's change** · FR-49, FR-50 · SCR-13, SCR-14
*As a Municipal Operator, I want to be stopped when a report has changed under me, so that two people never record conflicting steps.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-18.1 | X | Two Operators have the same Submitted report open, and the first saves In Review | The second saves a status change | The second change is refused; the Operator is told the report has changed and sees its current state |
| AC-18.2 | X | A report was Resolved by one Operator while another had it open as In Progress | The other tries to save Rejected | The change is refused and the status stays Resolved |

**US-19 — Keep every account within its permissions** · FR-05, FR-38, FR-51, FR-59, FR-60, FR-67 · all screens
*As a Resident, I want my reports and details to be available only to me and to Operators, so that I can report without exposing myself to other users.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-19.1 | E | A signed-in Resident | Their account requests a report owned by another Resident, by any means | The request is refused and no data is returned |
| AC-19.2 | E | A signed-in Resident | Their account requests a status change on any report, by any means | The request is refused; status and history are unchanged |
| AC-19.3 | E | Any signed-in user | Their account requests a change of its own role | The request is refused |
| AC-19.4 | E | A signed-in Operator | Their account requests deletion of a report or a history entry, or a change to a photo or description | The request is refused |
| AC-19.5 | E | No user is signed in | A report photo is requested | The request is refused |
| AC-19.6 | E | No user is signed in | A report's photos, exact location, history, Operator notes or reporter's name is requested, by any means | The request is refused and no data is returned |
| AC-19.7 | E | No user is signed in | A report is created or a status is changed, by any means | The request is refused and nothing is stored |
| AC-19.8 | X | Any user, signed in or not | The data returned for City Reports is inspected in a test | It contains only the fields listed in FR-67 |

### 9.7 Should-have stories

**US-20 (Should) — Edit or withdraw before review starts** · FR-39, FR-40 · SCR-06, SCR-11
*As a Resident, I want to correct or withdraw my report before review starts, so that a mistake does not stay on record.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-20.1 | H | A Resident's report is Submitted | They change the description and save | The report shows the new description; the history has an entry naming the description, with its previous and new values and the date and time |
| AC-20.2 | H | A Resident's report is Submitted | They choose Withdraw and confirm | The status is Withdrawn; the report is read-only for its owner and for Operators |
| AC-20.3 | X | An Operator moved the report to In Review while the Resident had the edit form open | The Resident saves or withdraws | The action is refused with a message and the current report is shown |

**US-21 (Should) — Avoid duplicate reports** · FR-22, FR-55 · SCR-09, SCR-15
*As a Resident, I want to see whether my issue was already reported, and as a Municipal Operator I want to link a duplicate to the original, so that the same issue is not handled twice.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-21.1 | H | A matching report exists nearby and the new report has coordinates | The Resident presses Submit | Possible Duplicates (SCR-09) shows category, status, street or area and date only; the Resident can still submit |
| AC-21.2 | X | The new report has only a typed location | The Resident presses Submit | No duplicate suggestions are shown |
| AC-21.3 | H | A report is In Review | The Operator chooses Duplicate and selects an existing report | The status is Duplicate; both reports keep their content and history; the owner sees the linked report's status and category only |
| AC-21.4 | E | The Operator chose Duplicate | No report is selected | The change is refused |

**US-22 (Should) — Correct, prioritise and filter** · FR-52 to FR-54 · SCR-12, SCR-13
*As a Municipal Operator, I want to correct a category, set a priority and filter the list, so that I can handle the most important reports first.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-22.1 | H | A report is In Review | The Operator corrects its category | The history records the previous and new category; the owner sees the correction in the history; the category the Resident submitted stays recorded |
| AC-22.2 | H | A report is In Progress | The Operator sets the priority to High | Operators see High; the owner sees no priority |
| AC-22.3 | X | A report is Submitted | The Operator looks for the correction and priority actions | They are not offered, and a request for them is refused |
| AC-22.4 | H | Reports exist in several statuses | The Operator filters by In Review | Only In Review reports are listed |

**US-23 (Should) — Get a description suggestion** · FR-33 · SCR-06
*As a Resident, I want a suggested description that I can edit, so that describing the issue takes less effort.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-23.1 | H | AI suggestions are on and a first photo is selected | The Resident presses Suggest Description | A text of at most 500 characters in the interface language is proposed, labelled as an AI suggestion, and can be edited, accepted or discarded |
| AC-23.2 | E | A request returns no usable text | The result arrives | The description field is unchanged and a message says no suggestion is available |
| AC-23.3 | X | Two requests were made for this report | The Resident looks for the action | It is not offered |
| AC-23.4 | X | AI suggestions are off | The Resident looks for the action | It is not offered |

### 9.8 Guest access and City Reports

**US-25 — Look around before creating an account** · FR-65, FR-66, FR-71 · SCR-17, SCR-01, SCR-02, SCR-05
*As a Guest, I want to explore the application before creating an account, so that I can decide whether to report.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-25.1 | H | No one is signed in | The application is opened | Home appears with how reporting works, the six categories, the simulation notice and access to City Reports; no sign-in is requested |
| AC-25.2 | H | A Guest is on Home | They press New Report | Sign In opens and offers Create Account; no report form is shown |
| AC-25.3 | H | A Guest pressed New Report and is on Create Account | They create a Resident account | New Report opens, empty |
| AC-25.4 | X | A Guest pressed New Report | They sign in with an Operator account | Operator Reports opens; New Report is not offered |
| AC-25.5 | X | A Guest | They open My Reports | The screen says that signing in is needed to see their reports and offers Sign In and Create Account |
| AC-25.6 | X | A Guest | They open Settings | Only the language and Sign In are offered |

**US-26 — See what has been reported in the city** · FR-67, FR-68, FR-69 · SCR-18, SCR-06
*As a Guest or a Resident, I want to see what others have reported without seeing who they are, so that I know which issues are already reported and how they are being handled.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-26.1 | H | Reports from several Residents exist | Anyone opens City Reports | Each report shows category, status, submission date, street or area and description, newest first; no photo, exact location or name is shown |
| AC-26.2 | X | An Operator hid a report | City Reports is opened | The report is not listed; its owner still sees it in My Reports |
| AC-26.3 | H | A Resident on New Report has a detected position | They look at the location part of the form | The street or area that will be public is shown without a house number and can be corrected |
| AC-26.4 | E | A Resident typed the location and left the street or area empty | They press Submit | Nothing is submitted; a message next to the street or area says it is required |
| AC-26.5 | H | A Resident is on New Report | They reach Submit | The form states what will be public and what will not (FR-69) |
| AC-26.6 | X | No reports exist | Anyone opens City Reports | The screen says that there are no reports yet |
| AC-26.7 | E | The device has no connection | City Reports is opened or refreshed | A connection-error state with Retry is shown |

**US-27 — Hide an unsuitable report from City Reports** · FR-70, FR-58 · SCR-13
*As a Municipal Operator, I want to hide a public report whose description is offensive or names a person, so that City Reports does not harm anyone.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-27.1 | H | A report is listed in City Reports | The Operator chooses Hide from City Reports, gives a reason and saves | The report is no longer listed; its status is unchanged; the history has an entry with the reason, which the owner sees |
| AC-27.2 | E | The Operator chose Hide from City Reports | The reason is empty or contains only spaces | The change is refused with a message next to the reason field |
| AC-27.3 | H | A report is hidden | The Operator chooses Show in City Reports and saves | The report is listed again and the history records the change |
| AC-27.4 | E | A Resident or a Guest | They request hiding or showing a report, by any means | The request is refused (FR-60) |

### 9.9 Accessibility

**US-24 — Use the application with assistive settings** · NFR-A1 to NFR-A13 · all Must-have screens
*As a Resident who uses large text, a screen reader or reduced motion, I want every screen to keep working, so that I can report like anyone else.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-24.1 | H | The device text size is set to 200% | Each Must-have screen is opened | No essential content is clipped or overlapped, and every action can be reached |
| AC-24.2 | H | A screen reader is on | The user moves through a screen | Every control, meaningful icon, status and report photo has a spoken label, in the visual reading order |
| AC-24.3 | H | A screen reader is on | An AI result arrives or a status changes on screen | The change is announced without moving focus |
| AC-24.4 | X | The device asks for reduced motion or reduced transparency | Any screen is shown | Non-essential animation is removed, and translucent surfaces are replaced by solid ones |
| AC-24.5 | X | Colours cannot be distinguished | A status, warning or error is shown | It is identified by text or an icon with a label, not by colour alone |

### 9.10 Main flows

**DG-02 — Process flowchart: creating a report, with decisions and error states**

*What it shows.* The path from opening New Report to a stored report, including the AI
branch and every failure branch. *Why it matters.* It shows that no AI, location or
connection failure ends the flow. The order of filling the fields is free; the diagram shows
one typical order.

*Part (a): photo and category.*

```mermaid
flowchart TD
    A(["Resident opens SCR-06 New Report"]) --> B["Add first photo"]
    B --> C{"AI suggestions on?"}
    C -->|"No"| M["Select category manually"]
    C -->|"Yes"| D{"Explanation accepted?"}
    D -->|"No"| E["Show SCR-07 AI Explanation"]
    E -->|"Decline: AI switched off"| M
    E -->|"Accept"| F["Send first photo for analysis"]
    D -->|"Yes"| F
    F --> G{"Valid category in 10 s?"}
    G -->|"Yes"| H["Show AI Suggestion"]
    H -->|"Accept"| K(["Category set: continue in part (b)"])
    H -->|"Choose another"| M
    G -->|"No: timeout, error, invalid or No Suggestion"| I["Say that no suggestion is available"]
    I --> J{"Second try allowed and asked?"}
    J -->|"Yes"| F
    J -->|"No"| M
    M --> K
```

*Part (b): location, checks and submission.* Required items: a photo, the category, the location
and the public street or area (FR-17).

```mermaid
flowchart TD
    K(["Category set, from part (a)"]) --> L["Set location: automatic, or typed if refused or not found in 10 seconds"]
    L --> L2["Check the public street or area (FR-68)"]
    L2 --> N["Optional description, up to 500 characters"]
    N --> P{"All required items present?"}
    P -->|"No"| Q["Name each missing item and keep the form"]
    Q --> P
    P -->|"Yes"| R["Submit"]
    R --> S{"Stored?"}
    S -->|"No"| T["Say it was not submitted, keep data, offer Retry"]
    T --> R
    S -->|"Yes"| U(["Report stored with status Submitted; SCR-10 Report Submitted"])
```

**DG-03 — Status diagram: the life of a report**

*What it shows.* The seven statuses and the only allowed changes between them (FR-46, FR-49).
*Why it matters.* Any change not drawn here is refused. Withdrawn and Duplicate are reached
only when the Should-have features FR-40 and FR-55 are built.

```mermaid
stateDiagram-v2
    state "In Review" as InReview
    state "In Progress" as InProgress
    [*] --> Submitted : Resident submits
    Submitted --> InReview : Operator starts review
    InReview --> InProgress : Operator
    InReview --> Resolved : Operator
    InReview --> Rejected : Operator, reason required
    InProgress --> Resolved : Operator
    InProgress --> Rejected : Operator, reason required
    Submitted --> Withdrawn : Resident withdraws (Should)
    InReview --> Duplicate : Operator links a report (Should)
    Resolved --> [*]
    Rejected --> [*]
    Withdrawn --> [*]
    Duplicate --> [*]
```

## 10. Screens and User Experience

### 10.1 Screen list

Screens SCR-01 to SCR-08, SCR-10 to SCR-14, SCR-17 and SCR-18 are needed for the MVP. Parts marked
*(Should)* or *(Could)* appear only when that feature is built.

| Screen | Purpose | Available actions | Goes to |
|---|---|---|---|
| **SCR-01 Sign In** | Sign in with email address and password; choose the language | Sign in · switch language · open Create Account · open Reset Password · go back | SCR-06 (a Resident who came from New Report), otherwise SCR-05 · SCR-12 (Operator) · SCR-02 · SCR-03 · SCR-17 |
| **SCR-02 Create Account** | Register a Resident account; shows the simulation notice (FR-71) | Enter display name, email address, password · create · go back | SCR-06 or SCR-05 · SCR-01 |
| **SCR-03 Reset Password** | Request a password reset | Enter email address · send · go back | SCR-01 |
| **SCR-04 Settings** | Personal settings | Change language (everyone) · change display name, switch AI suggestions on or off (Resident only) · sign out · Sign In (Guest) | SCR-17 after signing out · SCR-01 |
| **SCR-05 My Reports** | A Resident's own reports with status and "Updated" markers; for a Guest, a prompt to sign in | Open a report · New Report · Refresh · Sign In or Create Account (Guest) | SCR-11 · SCR-06 · SCR-01 · SCR-02 |
| **SCR-06 New Report** | One scrolling form for a report; also used to edit a report *(Should)* | Add, remove or replace photos · accept a suggestion or choose a category · Try again · set location · write description · Suggest Description *(Should)* · Submit · leave | SCR-07 · SCR-08 · SCR-09 *(Should)* · SCR-10 · SCR-05 |
| **SCR-07 AI Explanation** | Explain AI analysis before first use | Accept · Decline | SCR-06 |
| **SCR-08 Set Location** | Type the location; adjust a pin on a map *(Should)* | Enter text · confirm · cancel | SCR-06 |
| **SCR-09 Possible Duplicates** *(Should)* | Show nearby similar reports before submitting | Submit anyway · go back | SCR-10 · SCR-06 |
| **SCR-10 Report Submitted** | Confirm that the report was stored | View the report · Done | SCR-11 · SCR-05 |
| **SCR-11 Report Detail** | One report: photos, details, status, history | View photos · read history · Edit *(Should)* · Withdraw *(Should)* · go back | SCR-06 for editing · SCR-05 |
| **SCR-12 Operator Reports** | Operator home: all reports in one list | Open a report · Refresh · filter *(Should)* · open City Reports · open Settings · open Summary *(Could)* | SCR-13 · SCR-18 · SCR-04 · SCR-16 |
| **SCR-13 Operator Report Detail** | One report as an Operator sees it | View photos and history · Update status · hide from or show in City Reports, with a reason · correct category, set priority, link duplicate *(Should)* · go back | SCR-14 · SCR-15 *(Should)* · SCR-12 |
| **SCR-14 Update Status** | Choose the next status, add a note, give a rejection reason | Choose status · write note · write reason · Save · Cancel | SCR-13 |
| **SCR-15 Link Duplicate** *(Should)* | Choose the report that this one duplicates | Select a report · confirm · cancel | SCR-13 |
| **SCR-16 Operator Summary** *(Could)* | Counts of reports by status and category | View | SCR-12 |
| **SCR-17 Home** | The first screen for everyone not signed in as an Operator: how reporting works, the six categories, the simulation notice (FR-71) | Open City Reports · New Report · Sign In · switch language | SCR-18 · SCR-06 or SCR-01 · SCR-01 |
| **SCR-18 City Reports** | Public list of all reports, limited summary only (FR-67) | Refresh · go back | SCR-17 or SCR-12 |

**Navigation.** A bar at the bottom of the screen follows the account's role. Guest and
Resident: Home, City Reports, a prominent New Report action, My Reports, Settings. Municipal
Operator: Operator Reports, City Reports, Settings. Hiding a screen is never the only protection: every action is also checked where
the data is held (FR-60).

**States every list and detail screen has.** Loading (a progress indication), empty (FR-34,
FR-43, FR-67), connection error with Retry (NFR-C1), and content.

**Layout rules.** Right-to-left behaviour follows FR-62 to FR-64; accessibility follows
NFR-A1 to NFR-A13. Portrait is the orientation the screens are designed and evaluated in;
behaviour in landscape and on tablets is not decided (OQ-14).

**DG-04 — User flow diagram: movement between screens**

*What it shows.* How a person moves between the screens of Section 10.1, starting at Home
without an account.
Dashed arrows lead to Should-have or Could-have screens. *Why it matters.* It checks that
every screen can be reached and left, and that Residents and Operators share only City Reports and
Settings after Sign In.

*Part (a): Guest and Resident.* After signing in, a Resident returns to the screen they came
from (New Report or My Reports); an Operator continues in part (b).

```mermaid
flowchart TD
    S17(["SCR-17 Home: the application opens here"]) -->|"City Reports"| S18["SCR-18 City Reports"]
    S17 -->|"Settings"| S4["SCR-04 Settings"]
    S17 -->|"My Reports"| S5["SCR-05 My Reports"]
    S17 -->|"New Report"| Q{"Signed in?"}
    Q -->|"No"| S1["SCR-01 Sign In"]
    Q -->|"Yes"| S6["SCR-06 New Report"]
    S5 -->|"Guest: Sign In"| S1
    S4 -->|"Guest: Sign In"| S1
    S4 -->|"Sign out"| S17
    S1 -->|"no account"| S2["SCR-02 Create Account"]
    S1 -->|"forgot password"| S3["SCR-03 Reset Password"]
    S3 --> S1
    S1 -->|"Resident signed in"| S6
    S2 -->|"account created"| S6
    S5 -->|"New Report"| S6
    S6 -->|"first AI use"| S7["SCR-07 AI Explanation"]
    S7 --> S6
    S6 -->|"Enter manually"| S8["SCR-08 Set Location"]
    S8 --> S6
    S6 -.->|"Should: duplicates"| S9["SCR-09 Possible Duplicates"]
    S9 -.-> S10
    S6 -->|"Submit succeeds"| S10["SCR-10 Report Submitted"]
    S10 -->|"View the report"| S11["SCR-11 Report Detail"]
    S10 -->|"Done"| S5
    S5 -->|"open a report"| S11
    S11 -.->|"Should: Edit"| S6
```

*Part (b): Municipal Operator.* Hiding or showing a report in City Reports is an action on
SCR-13 and does not open another screen.

```mermaid
flowchart TD
    S1["SCR-01 Sign In"] -->|"Operator signs in"| S12["SCR-12 Operator Reports"]
    S12 -->|"open a report"| S13["SCR-13 Operator Report Detail"]
    S13 -->|"Update status"| S14["SCR-14 Update Status"]
    S14 -->|"Save or Cancel"| S13
    S13 -.->|"Should: Link duplicate"| S15["SCR-15 Link Duplicate"]
    S15 -.-> S13
    S12 -.->|"Could: Summary"| S16["SCR-16 Operator Summary"]
    S12 -->|"City Reports"| S18["SCR-18 City Reports"]
    S12 -->|"Settings"| S4["SCR-04 Settings"]
    S4 -->|"Sign out"| S17(["SCR-17 Home"])
```

### 10.2 Wireframes

Eleven low-fidelity sketches of the main screens. They show only what is on each screen and
where: no colours, no visual style. Dashed outlines mark Should-have elements. Small italic
text is an annotation for the reader, not interface text. Names, categories, statuses and
screen identifiers match the rest of this document. Sample report content and dates are
illustrative. The sketches are not drawn to scale: in the application every control is at
least 48 by 48 logical pixels (NFR-A3), whatever its size in a sketch. The files are in
`docs/product/wireframes/`.

**WF-01 — Sign In (SCR-01).** Opened from Home, from New Report when no one is signed in, and from Settings. The language can be switched
before signing in (FR-07); errors appear in a dedicated message area (FR-02).

<img src="wireframes/WF-01-sign-in.svg" alt="WF-01: wireframe of SCR-01 Sign In" width="340">

**WF-02 — My Reports (SCR-05).** A Resident's own reports with status, the
"Updated" marker and its count (FR-34, FR-36), and the prominent New Report action. The bottom bar is the Guest and Resident navigation.

<img src="wireframes/WF-02-my-reports.svg" alt="WF-02: wireframe of SCR-05 My Reports" width="340">

**WF-03 — New Report with an AI suggestion (SCR-06).** The single scrolling form: photos,
the labelled AI suggestion with Accept and Choose another (FR-25, FR-26), detected location,
optional description with its counter, the notice of what becomes public (FR-69), Submit.

<img src="wireframes/WF-03-new-report-ai-suggestion.svg" alt="WF-03: wireframe of SCR-06 New Report with an AI suggestion" width="340">

**WF-04 — New Report when AI is unavailable (SCR-06).** The same form after an analysis
produced no category and no position was found: manual category selection, Try again within
the two-analysis limit (FR-28, FR-29), and manual location entry (FR-15). Submission is not
blocked.

<img src="wireframes/WF-04-new-report-ai-unavailable.svg" alt="WF-04: wireframe of SCR-06 New Report when AI is unavailable" width="340">

**WF-05 — Report Detail, Resident (SCR-11).** One report with its current status and the full
history, each entry with date and time and any note (FR-35). Edit and Withdraw
(Should) appear only while the status is Submitted, so they are not shown on this In Progress
report.

<img src="wireframes/WF-05-report-detail.svg" alt="WF-05: wireframe of SCR-11 Report Detail" width="340">

**WF-06 — Operator Reports (SCR-12).** One list with the reports of all residents (FR-43).
Filters are Should-have. Opening a report changes nothing (FR-45).

<img src="wireframes/WF-06-operator-reports.svg" alt="WF-06: wireframe of SCR-12 Operator Reports" width="340">

**WF-07 — Operator Report Detail (SCR-13).** What an Operator sees: the "AI Suggested" mark,
the reporter's display name only, the location, the history, and Update status (FR-44).

<img src="wireframes/WF-07-operator-report-detail.svg" alt="WF-07: wireframe of SCR-13 Operator Report Detail" width="340">

**WF-08 — Update Status (SCR-14).** Only the allowed next statuses are offered (FR-46); a
note is optional (FR-47); a reason is required for Rejected (FR-48).

<img src="wireframes/WF-08-update-status.svg" alt="WF-08: wireframe of SCR-14 Update Status" width="340">

**WF-09 — New Report in Arabic, right-to-left (SCR-06).** The form of WF-03 mirrored: order,
alignment and the back indicator are reversed, while photos are not mirrored (FR-62). The
Arabic wording is a draft and awaits the team's translation review.

<img src="wireframes/WF-09-new-report-arabic-rtl.svg" alt="WF-09: wireframe of SCR-06 New Report in Arabic, right-to-left" width="340">

**WF-10 — Home (SCR-17).** The screen the application opens on, without an account (FR-65):
the simulation notice (FR-71), how reporting works, the six categories and City Reports. New
Report asks a Guest to sign in or create an account (FR-66).

<img src="wireframes/WF-10-home-guest.svg" alt="WF-10: wireframe of SCR-17 Home for a Guest" width="340">

**WF-11 — City Reports (SCR-18).** The public list (FR-67): category, status, submission date,
street or area and description only. No photos, exact locations or names. Street names are
illustrative.

<img src="wireframes/WF-11-city-reports.svg" alt="WF-11: wireframe of SCR-18 City Reports" width="340">

## 11. Data and External Interfaces

This section describes data and interfaces logically. It names no product or provider;
candidate services are compared outside this document (Section 15, OQ-04 and OQ-05).

### 11.1 What the application stores

| Data | Why it is stored | Who can see it |
|---|---|---|
| Account credentials (email address, password in protected form) | Sign-in and password reset | Held by the account service; never shown to other users; the password is never stored in the profile |
| User Profile: role, display name, preferred language, AI suggestions on or off, whether the AI explanation was accepted | Role-based access, personal settings, FR-23 | The user; Operators see a reporter's display name only |
| Report: category, optional description, location text, coordinates when available, location source, public street or area, status, whether it is hidden from City Reports, AI-suggested category and whether it was accepted, dates and times | The report itself, its follow-up and City Reports | The owner and Operators. Everyone sees only category, status, submission date, street or area and description, in City Reports (FR-67) |
| Report Photo: one to three photos per report, without embedded metadata | Evidence of the issue | The owner and Operators; never public |
| Report History Entry: actor, action, previous and new values, note or reason, date and time | Visible follow-up and traceability (FR-58) | The owner and Operators |
| On the device: the sign-in session and the selected language | Staying signed in; language before sign-in | The device user only |

How long each kind of data is kept has not been decided (OQ-08). Neither keeping data
indefinitely nor deleting it at the end of the course is approved.

### 11.2 Main entities and relationships

- **User Profile** — one per account. Role is Resident or Municipal Operator.
- **Report** — owned by exactly one Resident. May refer to one other Report that it
  duplicates *(Should)*.
- **Report Photo** — belongs to one Report; a Report has one to three, in a fixed order. The
  first photo is the only one that may be sent for AI analysis.
- **Report History Entry** — belongs to one Report and names the user who acted. Entries are
  only ever added.

**DG-05 — Entity relationship diagram (ERD): the logical data model**

*What it shows.* The four entities, their main attributes and how they relate. Entity names
are written in capitals with underscores (for example `REPORT_PHOTO` is Report Photo).
*Why it matters.* It shows that history is separate from the report, so a status can change
while its past is preserved, and that photos and history cannot exist without a report. The
physical structure is decided at the architecture stage.

```mermaid
erDiagram
    USER_PROFILE ||--o{ REPORT : "owns"
    REPORT ||--|{ REPORT_PHOTO : "has 1 to 3"
    REPORT ||--|{ REPORT_HISTORY_ENTRY : "has"
    USER_PROFILE ||--o{ REPORT_HISTORY_ENTRY : "acts in"
    REPORT |o--o{ REPORT : "is duplicate of"

    USER_PROFILE {
        identifier id
        text role "Resident or Municipal Operator"
        text displayName
        text preferredLanguage "English, Arabic or Hebrew"
        boolean aiSuggestionsOn
        boolean aiExplanationAccepted
        datetime createdAt
    }
    REPORT {
        identifier id
        identifier ownerId
        text category "one of the six categories"
        text description "optional, up to 500 characters"
        text locationText "when typed"
        number latitude "when available"
        number longitude "when available"
        text locationSource "automatic or typed"
        text publicArea "street or area, shown in City Reports"
        text status "one of the seven statuses"
        boolean hiddenFromPublic "set by an Operator"
        text aiSuggestedCategory "when a suggestion was made"
        text aiSuggestionOutcome "accepted, changed or none"
        text priority "Should-have, Operators only"
        identifier duplicateOfReportId "Should-have"
        datetime submittedAt
        datetime ownerLastViewedAt "for the Updated marker"
    }
    REPORT_PHOTO {
        identifier id
        identifier reportId
        number position "1 to 3"
        text storedPhotoReference "private"
        datetime addedAt
    }
    REPORT_HISTORY_ENTRY {
        identifier id
        identifier reportId
        identifier actorId
        text actorRole
        text action
        text previousValue
        text newValue
        text noteOrReason "up to 500 characters"
        datetime createdAt
    }
```

### 11.3 External services and interfaces

| ID | Interface | What it provides | Needed for | If it is unavailable |
|---|---|---|---|---|
| EXT-1 | Account service | Registration, sign-in, sessions, password reset | FR-01 to FR-05 | Sign-in fails with a message and Retry (AC-02.4) |
| EXT-2 | Email delivery | Delivers the password-reset message | FR-04 | The reset message does not arrive; the user can request it again |
| EXT-3 | Data service | Stores profiles, reports and history; enforces role and ownership on every request and returns only the public fields to City Reports (FR-60, FR-67); saves a status change and its history entry together (FR-58) | Most requirements | Connection-error state with Retry (NFR-C1); nothing is shown as current |
| EXT-4 | Private photo storage | Stores report photos; serves them only to the owner and to Operators | FR-10, FR-35, FR-44 | Submission fails and is retried without creating a second report (FR-19, FR-20) |
| EXT-5 | AI relay (server-side) | The only path to the AI service. Checks who is asking, the two-analysis limit and the daily limit per account (NFR-S9), accepts only the intended photo, confirms metadata is removed, sends a fixed classification instruction, enforces the 10-second limit, and returns only one of the seven permitted values. Holds the AI service's access key, which is never in the application | FR-23 to FR-32 | Treated as "no suggestion" (FR-29) |
| EXT-6 | External AI vision service | Analyses one photo and names a category | FR-24, FR-25 | Treated as "no suggestion" (FR-29) |
| EXT-7 | Device services | Camera, photo library, position, language and accessibility settings | Section 12 | Section 12 |
| EXT-8 | Map service *(Should)* | A map for adjusting the position | FR-21 | Manual entry remains (FR-15) |
| EXT-9 | Notification service *(Could)* | Delivers status-change notifications | FR-41 | In-app markers remain (FR-36) |

The AI service must be replaceable without changing the reporting flow. No provider has been
chosen for any interface.

### 11.4 The AI component

| Question | Answer |
|---|---|
| **What does it receive?** | One photo: the first photo of the report, with embedded metadata (including any location data) removed. Nothing else: no name, email address, telephone number, account identifier, location or description (FR-31). The photo itself may still show identifying details such as faces or number plates; whether further redaction is needed is open (OQ-09). |
| **What does it return?** | Exactly one of seven values: one of the six categories, or "No Suggestion". No confidence value is shown to anyone (FR-25). |
| **How is the result used?** | It is shown to the Resident as an "AI Suggestion". The Resident accepts it or chooses another category (FR-26). It never submits a report. |
| **What happens when it is wrong?** | The Resident chooses the right category instead; the report records that the suggestion was changed (FR-32). An Operator can later correct a category *(Should, FR-53)*. The share of wrong suggestions is measured as described in Section 11.5. |
| **What happens when it is unavailable, slow or returns something else?** | After at most 10 seconds the analysis ends. The application says that no suggestion is available, leaves the form and photos unchanged, and the Resident selects a category and submits (FR-29). One more analysis may be requested, up to two per report (FR-28). |
| **What control does the user have?** | An explanation with Accept and Decline before first use (FR-23), and a switch in Settings (FR-08). With AI off, the application works fully with manual selection. |
| **What is treated as untrusted?** | Every answer from the AI service. Anything other than the seven permitted values is discarded (NFR-S4). |

The optional description suggestion *(Should, FR-33)* follows the same rules: first photo
only, on request only, labelled, editable, never required.

### 11.5 How the AI suggestion is evaluated

The method is approved; the numbers are provisional and nothing has been measured.

- **Set.** 120 photographs planned: 20 for each of the six categories. Photographs are taken
  by the team or come from sources whose terms allow this use; the source and licence of each
  is recorded. No invented photographs, labels or results.
- **Labels.** Both team members label every photograph independently, compare, and discuss
  disagreements. Disagreements that remain, and every exclusion with its reason, are
  recorded. The rules for a valid exclusion are written down before the evaluation runs. A
  photograph is never excluded because a model does badly on it.
- **Target (G-6).** At least 80 correct suggestions on the 100 photographs of the five named
  categories. "Other" is reported separately. "No Suggestion", an invalid answer and a
  timeout each count as incorrect.
- **If exclusions change the number of photographs,** the actual number is reported, and the
  80-of-100 target is not claimed as met without a valid comparable test.
- **Reported:** overall accuracy on six categories; accuracy on the five named categories;
  accuracy per category; a table of which categories are confused with which; and the rates
  of No Suggestion, invalid answers, and failures or timeouts. Service reliability is reported
  separately from correctness.
- **Limits of the claim.** A set of 120 photographs does not show how the suggestion performs
  for real residents, and is never presented as such.
- **Choosing a service.** Candidate AI services are compared on this same set with comparable
  instructions before one is chosen (OQ-05).

## 12. Platforms and Device Capabilities

**Platforms.** Android and iOS, from one shared application. Minimum operating-system
versions follow the project's existing configuration and change only for an approved
technical reason.

**Screen sizes.** The application is designed for phones. Every Must-have screen must work
across phone widths without horizontal scrolling and at 200% text size (NFR-A4). Portrait is
the orientation used for design and evaluation. Landscape behaviour, any orientation lock,
and tablet layouts are not decided (OQ-14); portrait-only operation must not be imposed
without that decision.

**Test environments.** The Android emulator and the iOS simulator are the confirmed test
environments. Whether physical devices are available is open (OQ-23). Behaviour that needs
real hardware, such as taking a photo with the camera or a full screen-reader check, is
listed as untested unless it has actually been verified on a device.

| Device capability | Why the product needs it | When permission is asked | If the user refuses, or it is unavailable |
|---|---|---|---|
| **Camera** | To photograph the issue on the spot (FR-10) | The first time the Resident chooses to take a photo | Choosing from the photo library stays available (FR-11) |
| **Photo library** | To use a photo taken earlier (FR-10) | The first time the Resident chooses from the library | The camera stays available. If both are refused, the form explains that a photo is required and how to allow access; the report cannot be submitted (FR-11) |
| **Location** | To attach the position of the issue without typing (FR-14) | The first time New Report needs a position | The Resident types the location (FR-15). Refusal never prevents a report. The same applies when no position is found within 10 seconds |
| **Notifications** *(Could)* | To tell the Resident about a status change when the application is closed (FR-41) | Only if FR-41 is built | "Updated" markers inside the application work unchanged (FR-36) |
| **Local storage** | To keep the user signed in and remember the selected language | No permission needed | If the stored data is cleared, the user signs in again and the language follows the device. No report data is kept on the device in this version |
| **Internet connection** | Sign-in, submitting, viewing reports, AI analysis | No permission needed | Section 13, NFR-C1 to NFR-C4 |
| **Device language** | To choose the first interface language (FR-07) | No permission needed | English is used |
| **Accessibility settings** (text size, screen reader, reduced motion, reduced transparency) | To respect the user's settings (NFR-A4, A5, A12, A13) | No permission needed | Standard appearance |

Permissions are requested at the moment they are needed, never at first launch.

## 13. Non-Functional Requirements

Every requirement has a number, a time or a condition, and a way to verify it. **Nothing
here has been measured yet.** *Approved* and *Provisional* are explained at the start of the
document. Time targets are measured on a documented **reference network of at least 10 Mbps
download and 2 Mbps upload**. For each measurement the device or emulator, operating system,
application build, network conditions, amount of data and photo sizes are recorded;
measurements are repeated, and successful responses are reported separately from timeouts
and failures.

### 13.1 Performance

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-P1 | My Reports is usable within 3 seconds of signing in, for an account with 20 reports | Timed runs on the reference network | Provisional |
| NFR-P2 | Submitting a report with one photo completes within 10 seconds, from pressing Submit to the confirmation (any AI wait excluded) | Timed runs | Provisional |
| NFR-P3 | Submitting a report with three photos completes within 20 seconds | Timed runs | Provisional |
| NFR-P4 | Every press shows visible feedback within 300 milliseconds | Timed runs and screen recording | Provisional |
| NFR-P5 | The latest status is visible within 5 seconds of opening or refreshing My Reports | Timed runs after an Operator change | Provisional |
| NFR-P6 | An AI analysis ends within 10 seconds, with or without a result | Test with a delayed AI answer | Approved |
| NFR-P7 | A stored photo is at most 1,600 pixels on its longest side and at most 2 MB, in one standard photo format | Inspection of stored photos; the values are confirmed with representative photos first (OQ-11) | Provisional |

### 13.2 Reliability

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-R1 | No crash in five consecutive runs of the scripted end-to-end scenario on each platform | Scripted runs on the emulator and the simulator | Provisional |
| NFR-R2 | A status change and its history entry are saved together or not at all | Test with a forced failure between the two (AC-16.5) | Approved |
| NFR-R3 | A repeated or retried submission creates exactly one report | AC-13.2 and AC-13.3 | Approved |
| NFR-R4 | A request that receives no response for 15 seconds ends with an error and Retry. A photo upload that is still progressing is not stopped only because 15 seconds have passed, and no upload stays active without limit; the upload inactivity limit and the overall upload limit are not decided (OQ-13) | Test with a blocked connection | Provisional; upload limits TBD |
| NFR-R5 | With the AI service switched off in a test, 100% of scripted report submissions still succeed | Scripted runs | Approved |

### 13.3 Weak or no internet connection

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-C1 | Without a connection, every screen that needs stored data shows a connection-error state with Retry, and never presents data as current | AC-14.5, AC-15.6 with the connection off | Approved |
| NFR-C2 | A submission that fails keeps the entered data and photos while the application stays open, and can be retried without creating a second report | AC-13.1 to AC-13.3 | Approved |
| NFR-C3 | On a connection slower than the reference network the time targets NFR-P1 to NFR-P5 do not apply, but NFR-P6, NFR-R4, NFR-C1 and NFR-C2 still hold | One scripted run on a slowed connection; the settings used are recorded with the result | Proposed (added while drafting) |
| NFR-C4 | This version has no offline reporting: a report is sent only while connected, and a form that was not submitted is lost if the application is closed. The Resident is warned before leaving such a form (DP-06) | AC-13.5 | Approved; warning confirmed (DP-06) |
| NFR-C5 | Without a connection, AI analysis is treated as "no suggestion" and manual reporting continues | AC-11.5 | Approved |

### 13.4 Information security

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-S1 | 100% of the forbidden requests in AC-19.1 to AC-19.5 are refused where the data is held, not only hidden in the interface | Automated authorisation tests that send the requests directly | Approved |
| NFR-S2 | No user can change their own role; Operator accounts exist only when the team provides them | AC-19.3; review of the registration flow | Approved |
| NFR-S3 | The access key of the AI service is not present in the application package or in any data sent to the device | Inspection of the built package and of network traffic | Approved |
| NFR-S4 | 100% of AI answers that are not one of the seven permitted values are discarded before reaching the screen | Test with invalid answers (AC-11.3) | Approved |
| NFR-S5 | A report photo is served only to its owner and to Operators; it has no public address | AC-19.5 | Approved |
| NFR-S6 | The AI relay accepts requests only from signed-in Residents and enforces itself the limit of two analyses for each report being created, which is identified before it is submitted; a third request for the same report is refused even if the application asks | Direct request to the relay | Approved; mechanism TBD (OQ-24) |
| NFR-S7 | All data exchanged between the application and its services is protected in transit | Inspection of network traffic | Approved (DP-08) |
| NFR-S8 | Every value received is checked where the data is held, not only in the application: one to three photos within the NFR-P7 limits, a category from the six, a location and a street or area that are not empty, a description and notes of at most 500 characters, a rejection or hiding reason, and only the allowed status changes | Automated tests that send invalid values directly | Approved |
| NFR-S9 | The AI relay limits how many analyses one account can request per day; the number is set before implementation (OQ-24) | Direct requests beyond the limit are refused | Approved; number TBD |

### 13.5 Privacy

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-V1 | Embedded metadata, including location data, is absent from 100% of stored photos and of photos sent for AI analysis | Test with sample photos that contain location metadata | Approved |
| NFR-V2 | An AI request contains the first photo and nothing that identifies the Resident | AC-09.6 | Approved |
| NFR-V3 | No screen and no data returned to an Operator account contains a Resident's email address or other contact detail | AC-15.2; inspection of returned data | Approved |
| NFR-V4 | No photo is sent for AI analysis before the Resident accepts the AI explanation; with AI suggestions off, zero AI requests are made | AC-09.3, AC-09.4 with request counting | Approved |
| NFR-V5 | The AI service is used only on terms under which submitted photos are not used to train models; this is checked against the service's published terms for the tier actually used | Written check of the terms before the service is chosen (OQ-05) | Approved |
| NFR-V6 | The device keeps only the sign-in session and the selected language; no report is saved on the device for later sending in this version | Inspection of device storage after use | Approved |
| NFR-V7 | Retention periods for accounts, reports, photos and AI records | Not decided (OQ-08) | TBD |
| NFR-V8 | 100% of the data returned for City Reports, and of any data returned to a request without an account, contains only the public fields of FR-67 | AC-19.8; inspection of returned data | Approved |

### 13.6 Accessibility

The requirements follow the team's approved list. Where a published criterion was checked,
it is cited: WCAG 2.2 [S15] and the Flutter accessibility guidance [S16].

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-A1 | Normal text has a contrast ratio of at least 4.5:1 against its background [S15, 1.4.3] | Contrast measurement of every text style | Approved |
| NFR-A2 | Large text, and the parts of controls needed to identify them, have a contrast ratio of at least 3:1 [S15, 1.4.3 and 1.4.11] | Contrast measurement | Approved |
| NFR-A3 | Every touch target is at least 48 by 48 logical pixels [S16] | Automated size check on each Must-have screen | Approved |
| NFR-A4 | At 200% text size no essential content is clipped or overlapped and every action is reachable [S15, 1.4.4] | AC-24.1 on each Must-have screen | Approved |
| NFR-A5 | Every control, meaningful icon and report photo has an accessible label or description [S15, 4.1.2] | AC-24.2 | Approved |
| NFR-A6 | Status changes and AI results are announced to assistive technology without moving focus [S15, 4.1.3] | AC-24.3 | Approved |
| NFR-A7 | Status, warnings and errors are never conveyed by colour alone [S15, 1.4.1] | AC-24.5 | Approved |
| NFR-A8 | Every error message identifies the problem and says how to correct it [S15, 3.3.1 and 3.3.3] | Review of all error messages | Approved |
| NFR-A9 | Focus moves in the visual and logical reading order, in both layout directions | Screen-reader walk-through in English and Arabic | Approved |
| NFR-A10 | A dialog keeps focus inside it while open and returns focus to where it was when closed | Screen-reader walk-through | Approved |
| NFR-A11 | No action requires a dragging gesture [S15, 2.5.7] | Review of every gesture; FR-21 | Approved |
| NFR-A12 | When the device asks for reduced motion, non-essential animation is removed or replaced | AC-24.4 | Approved |
| NFR-A13 | When the device asks for reduced transparency, translucent surfaces are replaced by solid ones | AC-24.4 | Approved |

Checks that need a physical device, such as a full screen-reader session, are reported as
not verified unless they were actually carried out (OQ-23).

### 13.7 Usability, languages and quality

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-U1 | A report can be completed in a median of 90 seconds or less (G-1) | Ten timed trials under the G-1 conditions | Provisional |
| NFR-U2 | Every error message says what happened and what the user can do next, in all three languages | Review of the message list | Approved |
| NFR-U3 | No essential text is clipped on a Must-have screen in any of the three languages | Screen review in each language | Approved |
| NFR-U4 | *(Should)* Translucent visual effects are used only on navigation bars, sheets and the New Report action, never behind body text or form fields, and never where they break NFR-A1 to NFR-A13 or NFR-P4 | Design review | Approved |
| NFR-L1 | 100% of interface texts on Must-have screens exist in English, Arabic and Hebrew (G-4) | Check of the translation files; screen review by both team members | Approved |
| NFR-Q1 | Automated tests cover at least 80% of the testable business-logic code; the tool and the calculation are fixed at implementation planning | Coverage report | Provisional |
| NFR-Q2 | Tests exist at five levels: logic, screens (three languages, both directions, 200% text), end-to-end on both platforms, authorisation, and privacy | Test report | Approved |

## 14. Assumptions, Constraints, Dependencies and Risks

### 14.1 Constraints

| Kind | Constraint |
|---|---|
| Time | The PRD is due on 28 November 2026. The dates of the final project and its demonstration are not known (OQ-21), so later work is planned by milestone, not by date. |
| Team | Two students: Fadel leads the Resident side, Saeed the Municipal Operator side; both share testing and translations (Section 1). |
| Knowledge and access | No access to a real municipality, its staff or its systems. No interviews or surveys have been carried out. |
| Budget | No budget for paid services has been approved. "Not decided" means neither zero nor unlimited. No paid service is set up without the team's explicit approval, and the product is not described as free to run until the services and their limits are confirmed. |
| Technology | The assignment states that development is in Flutter with Dart [S1]. Whether the course restricts other technology choices is not known (OQ-22). |
| Testing equipment | Only the Android emulator and the iOS simulator are confirmed (OQ-23). |
| Academic | The project proposal is not yet approved (OQ-19). |

### 14.2 Assumptions (believed, not yet verified)

| ID | Assumption | How it will be checked |
|---|---|---|
| ASM-1 | Residents have a smartphone with a camera and a connection at the moment they report | Not checked in this project; a question for user research |
| ASM-2 | Residents accept creating an account with an email address in order to report | A question for user research |
| ASM-3 | An external AI service can name the right category within 10 seconds for at least 80 of the 100 evaluation photographs | The evaluation of Section 11.5 |
| ASM-4 | An AI service whose terms satisfy NFR-V5 fits a budget the team is willing to approve | Check of terms and prices before choosing (OQ-05, OQ-06) |
| ASM-5 | The services needed can carry the small volume of a course demonstration | Check of each service's limits before choosing (OQ-04) |
| ASM-6 | A simulated municipality and public-source evidence are acceptable for the course | The lecturer's answers (OQ-19, OQ-20) |
| ASM-7 | The two team members can review the Arabic and Hebrew translations themselves | Screen review in both languages |
| ASM-8 | Testing on the emulator and the simulator is acceptable where physical devices are unavailable | The lecturer's answer; OQ-23 |

### 14.3 Dependencies

- The external interfaces EXT-1 to EXT-9 of Section 11.3. EXT-1 to EXT-6 are needed for the
  MVP; if any of them is unavailable during a demonstration, the behaviour in Section 11.3
  applies.
- The device capabilities of Section 12.
- The lecturer's answers to OQ-19 to OQ-22.
- A set of 120 suitable photographs with usable rights for the AI evaluation.

### 14.4 Risks

| ID | Risk: what could go wrong | Proposed response |
|---|---|---|
| RISK-1 | Sixteen Must-have features are too much for two students in the time available | Finish and verify the Must-have flow end to end before any Should-have work; cut Should-have features first |
| RISK-2 | The proposal is not approved, or changes are requested | Keep the open academic questions visible; ask early; adjust this document if scope changes |
| RISK-3 | Without interviews, the problem or the design may not match real users | Rely on cited public evidence and say so; hold three short interviews if possible, inventing nothing |
| RISK-4 | No AI service meets both the privacy requirement (NFR-V5) and an approved budget | Check terms and prices first; approve a budget; manual reporting always works without AI |
| RISK-5 | The data and account services are chosen late and delay the work | Decide before the first implementation stage; build against stand-ins only where that is safe |
| RISK-6 | Emulators do not show real camera or screen-reader behaviour | List what was not verified; look for physical devices |
| RISK-7 | Three languages and two layout directions multiply interface and testing work | Build languages in from the first screen; test every Must-have screen in every language |
| RISK-8 | An external service is unavailable, paused or limited during the demonstration | Check readiness beforehand; rely on the defined failure behaviour; keep a recording as a fallback |
| RISK-9 | Report photos show people, number plates or homes (added while drafting) | Photos are private to the owner and Operators; the AI explanation says a photo is sent out; decide on further redaction (OQ-09) |
| RISK-10 | The AI suggestion scores below the G-6 target (added while drafting) | Report the measured result as it is; compare services; the Resident always decides the category, so reporting still works |
| RISK-11 | A public description names a person, gives contact details or is offensive (added in version 1.0) | The form asks Residents not to include such details (FR-69); Operators can hide a report (FR-70); photos and exact locations are never public |

Listing these risks does not make the product ready for real use.

## 15. Milestones and Open Questions

### 15.1 Milestones

**This document**

| Stage | What is done | Expected output |
|---|---|---|
| P-1 · 12 to 14 November 2026 | Finish requirements discovery; approve the baseline | Approved decision register (done on 12 November) |
| P-2 · 15 to 21 November | Draft all 15 sections, the diagrams and the nine wireframes | Draft PRD, version 0.9 (this document, produced on 12 November) |
| P-3 · 22 to 24 November | Quality checks, independent review, review by both team members | Review findings resolved; OQ-01 to OQ-03 closed |
| P-4 · 25 to 26 November | Corrections; PDF produced and checked | Final PDF, version 1.0, submitted through Moodle (internal target: 26 November) |
| P-5 · 27 November | Reserve | — |
| 28 November 2026 | Deadline (time of day not confirmed, OQ-02) | — |

**The product** (order proposed by the team; no dates, because the course dates are unknown)

| Stage | What is done | Expected output |
|---|---|---|
| I-1 Foundation | Choose the services and libraries (OQ-04 to OQ-07); set up three languages and both layout directions | Recorded decisions; application skeleton |
| I-2 Accounts and roles | FR-01 to FR-08, FR-60, FR-65, FR-66, FR-71, FR-72 | Sign-in for both roles; authorisation tests pass |
| I-3 Creating a report | FR-09 to FR-20 | A Resident submits a complete report |
| I-4 Operator workflow and history | FR-43 to FR-51, FR-58, FR-59 | An Operator moves a report through its statuses |
| I-5 Following reports | FR-34 to FR-38, FR-67 to FR-70 | The Resident sees every change with its date and time |
| I-6 AI suggestion | FR-23 to FR-32; the evaluation of Section 11.5 | Suggestion with manual fallback; evaluation report (G-6) |
| I-7 Languages and accessibility | FR-61 to FR-64; NFR-A1 to NFR-A13 | Evidence for G-4 and G-5 |
| I-8 Hardening | Section 13; end-to-end tests on both platforms | **MVP complete** (Section 7.2) |
| I-9 Should-have features | In the order the team chooses, if time remains | Each feature with its tests |
| I-10 Final demonstration | Date not known (OQ-21) | Demonstration and measured results for G-1 to G-6 |

### 15.2 Open questions

Each question shows when it must be answered. Identifiers in brackets refer to the decision
register.

**To answer before this document is submitted**

| ID | Question |
|---|---|
| OQ-01 | ~~How is responsibility divided between the two team members?~~ **Resolved 17 November 2026:** see Section 1. (O-01) |
| OQ-02 | At what time on 28 November 2026 does submission close? (O-03) |
| OQ-03 | ~~Does the team confirm the drafting proposals DP-01 to DP-10?~~ **Resolved 23 November 2026:** all confirmed (Section 15.3). |

**To answer before implementation starts**

| ID | Question |
|---|---|
| OQ-04 | Which services provide accounts, data storage and photo storage (EXT-1, EXT-3, EXT-4)? (O-17) |
| OQ-05 | Which AI service and model, and do its published terms satisfy NFR-V5 for the tier used? (O-16, O-28) |
| OQ-06 | What budget, if any, is approved for the AI service, and what happens when it is used up? (O-27) |
| OQ-07 | Which application libraries are used for state handling, navigation and data access? (O-33) |
| OQ-08 | How long are accounts, reports, photos and AI records kept? (O-30, O-38) |
| OQ-09 | Must faces, number plates or similar details be hidden before a photo is sent for analysis or stored? (O-29) |
| OQ-10 | Which city and neighbourhood does the demonstration use? (O-04) |
| OQ-11 | Which photo formats are accepted, and are the NFR-P7 limits confirmed by tests with real photos? (O-11) |
| OQ-12 | Email verification is not part of this version (Section 7.5). Are the password length (8) and display-name length (2 to 40) confirmed against the chosen account service and security guidance? (O-39) |
| OQ-13 | What are the upload inactivity limit and the overall upload limit? (O-49) |
| OQ-14 | How does the application behave in landscape and on tablets; is orientation locked? (O-54) |
| OQ-23 | Are physical Android and iOS devices available for testing? (O-35) |
| OQ-24 | Technical design: how the AI relay enforces its limits, how conflicting updates are detected, how an interrupted photo upload recovers. (O-36, O-37) |

**To answer before a specific Should-have or Could-have feature is built**

| ID | Question | Feature |
|---|---|---|
| OQ-15 | Account deletion: what is deleted, what is kept and made anonymous, what happens to the account's reports, photos and history, and how completion is confirmed. Replacing the display name alone may not make a person unidentifiable. (O-06 to O-09) | C-14 |
| OQ-16 | Which map service is used? (O-34) | C-07 |
| OQ-17 | Duplicate suggestions: distance, statuses considered, number shown. Duplicate linking: which reports may be selected, and whether chains are allowed. (O-41) | C-12, C-22 |
| OQ-18 | Time limit and over-length handling for description suggestions (O-52); what is kept of a photo that a Resident replaces while editing (O-43); privacy rules for AI comparison of reports (O-57) | C-25, C-09, C-26 |

**Waiting for the lecturer**

| ID | Question |
|---|---|
| OQ-19 | Is the FixMyCity proposal approved, and with what changes? (D-006) |
| OQ-20 | Does the "interview three users" exercise apply to this assignment? (O-02) |
| OQ-21 | What are the dates of the final project submission and the demonstration? (O-05) |
| OQ-22 | Does the course restrict the choice of services or libraries, and is an AI feature required in the first version? (O-20) |

### 15.3 Drafting proposals (confirmed)

These details were not decided during requirements discovery. They were proposed while
drafting so that requirements could be written testably, and the team confirmed all of them
on 23 November 2026 (OQ-03).

| ID | Proposal | Used in |
|---|---|---|
| DP-01 | An AI suggestion is not pre-selected: it becomes the category only when the Resident presses Accept | FR-26, AC-10.4 |
| DP-02 | A category that was set by accepting a suggestion is cleared, like the suggestion itself, when the first photo is replaced; a manually selected category is kept | FR-30 |
| DP-03 | My Reports and Operator Reports are ordered by submission time, newest first | FR-34, FR-43 |
| DP-04 | Reset Password shows the same confirmation whether or not the address has an account, so that the screen does not reveal who is registered. Create Account does reveal that an address is registered (DP-10); the team accepts this for the first version, because hiding it would need email verification, which is not part of this version | AC-03.3 |
| DP-05 | Both lists have an empty state; the Resident's offers New Report | FR-34, FR-43 |
| DP-06 | Leaving New Report with content that was not submitted asks for confirmation that it will be lost | AC-13.5, NFR-C4 |
| DP-07 | If the sign-in session ends while the application is open, the user is returned to Sign In with a message; a form that was not submitted is lost. Written as FR-72 | FR-72 |
| DP-08 | All data between the application and its services is protected in transit | NFR-S7 |
| DP-09 | Withdrawing a report requires a confirmation step | FR-40 |
| DP-10 | Create Account says that an account cannot be created with an address that is already registered, and offers Sign In and Reset Password | AC-01.3 |

### 15.4 Changes in version 1.0

| Change | Where |
|---|---|
| Responsibility split recorded | Section 1 |
| The application opens without an account; sign-in is asked for when pressing New Report (decision register D-130, D-131) | FR-65, FR-66, US-25, SCR-17, WF-10 |
| Public City Reports list with a limited summary, Must-have feature C-13 (D-132 to D-134) | FR-67 to FR-70, US-26, US-27, SCR-18, WF-11, NFR-V8, RISK-11 |
| In-app simulation notice; end of session | FR-71, FR-72 |
| Server-side checks of every value; daily AI limit per account | NFR-S8, NFR-S9 |
| Email verification listed as not included | Section 7.5 |
| Review findings: missing story sentences, right-to-left details, evidence wording, labels aligned with recorded decisions, wireframe WF-05 corrected, consistent terms | Sections 3, 8, 9, 10, 13 |

---

## Appendix A — Traceability

Each row links a goal to the features, requirements, user stories, screens, entities and
acceptance tests that serve it. An acceptance test is the acceptance criterion with the same
number in Section 9.

| Goal | Feature | Requirements | User stories | Screens | Entities | Acceptance tests |
|---|---|---|---|---|---|---|
| G-2, G-3 | C-01, C-02 | FR-01 to FR-06, FR-71, FR-72 | US-01, US-02, US-03 | SCR-01 to SCR-04 | User Profile | AC-01.1 to AC-03.4 |
| G-4 | C-28 | FR-07, FR-61 to FR-64 | US-04 | All Must-have screens | User Profile | AC-04.1 to AC-04.6 |
| G-1, G-2 | C-03, C-04 | FR-09 to FR-13, FR-16 to FR-18 | US-05, US-06, US-08 | SCR-06, SCR-10 | Report, Report Photo, Report History Entry | AC-05.1 to AC-06.4, AC-08.1 to AC-08.3 |
| G-1, G-2 | C-05, C-06 | FR-14, FR-15 | US-07 | SCR-06, SCR-08 | Report | AC-07.1 to AC-07.4 |
| G-2 | C-03 | FR-19, FR-20 | US-13 | SCR-06 | Report, Report History Entry | AC-13.1 to AC-13.5 |
| G-1, G-6 | C-24 | FR-08, FR-23 to FR-32 | US-09, US-10, US-11, US-12 | SCR-04, SCR-06, SCR-07 | User Profile, Report, Report Photo | AC-09.1 to AC-12.3 |
| G-3 | C-08, C-10 | FR-34 to FR-38 | US-14 | SCR-05, SCR-11 | Report, Report History Entry | AC-14.1 to AC-14.6 |
| G-3 | C-15, C-17 | FR-43 to FR-45 | US-15 | SCR-12, SCR-13 | Report, Report Photo, User Profile | AC-15.1 to AC-15.6 |
| G-3 | C-18, C-19 | FR-46 to FR-51 | US-16, US-17, US-18 | SCR-13, SCR-14 | Report, Report History Entry | AC-16.1 to AC-18.2 |
| G-3 | C-29 | FR-58, FR-59, FR-60 | US-16, US-19 | All | Report History Entry, User Profile | AC-16.1, AC-16.5, AC-19.1 to AC-19.8 |
| G-3 | C-13 | FR-65 to FR-70 | US-25, US-26, US-27 | SCR-17, SCR-18, SCR-06, SCR-13 | Report, Report History Entry | AC-25.1 to AC-27.4 |
| G-5 | Accessibility (all features) | NFR-A1 to NFR-A13 | US-24 | All Must-have screens | — | AC-24.1 to AC-24.5 |
| — (Should) | C-09 | FR-39, FR-40 | US-20 | SCR-06, SCR-11 | Report, Report History Entry | AC-20.1 to AC-20.3 |
| — (Should) | C-12, C-22 | FR-22, FR-55 | US-21 | SCR-09, SCR-15 | Report | AC-21.1 to AC-21.4 |
| — (Should) | C-16, C-20, C-21 | FR-52 to FR-54 | US-22 | SCR-12, SCR-13 | Report, Report History Entry | AC-22.1 to AC-22.4 |
| — (Should) | C-25 | FR-33 | US-23 | SCR-06 | Report | AC-23.1 to AC-23.4 |
| — (Should) | C-07 | FR-21 | None yet | SCR-08 | Report | None yet |
| — (Could) | C-11, C-23, C-26, C-30 | FR-41, FR-42, FR-56, FR-57 | None yet | SCR-16 | — | None yet |

## Appendix B — References

All web sources were read on 12 November 2026. Hebrew titles are given with an English
translation by the authors of this document.

| ID | Source |
|---|---|
| [S1] | Khalid Zoabi. *מטלה: מסמך דרישות מוצר (PRD)* [Assignment: Product Requirements Document]. Course "Developing Smart Mobile Apps with AI", Kinneret College, 5787 Semester A. PDF, 6 pages. Source of the 15-section structure, the table formats and the checklist used here. |
| [S2] | Course exercise 1, *מה זה PRD ומה יש בו* [What a PRD is and what it contains]. https://claude.ai/artifact/4nv1BMQL3S9gsnZKQP4iZc |
| [S3] | Course exercise 2, *כותבים PRD בחלקים* [Writing a PRD in parts]. https://claude.ai/artifact/CmVrzJmyhVhwECFRbFiK6i |
| [S4] | Ariel Finkelstein and Yuval Bartov. *המוקדים העירוניים ברשויות המקומיות: סקירת נתונים* [Municipal call centres in local authorities: a data review]. Israel Democracy Institute, 31 January 2024. https://www.idi.org.il/articles/52535 |
| [S5] | State Comptroller of Israel. *מענה על פניות ותלונות של הציבור ברשויות מקומיות בעת שגרה ובעת מלחמת חרבות ברזל* [Responding to public inquiries and complaints in local authorities in routine times and during the Iron Swords war]. Report on the Audit of Local Government, 2025, summary. https://library.mevaker.gov.il/sites/DigitalLibrary/Documents/2025/Shilton/2025-Shilton-104-Response-Taktzir-NAGISH.pdf |
| [S6] | Fredrik M. Sjoberg, Jonathan Mellon and Tiago Peixoto. "The Effect of Bureaucratic Responsiveness on Citizen Participation." *Public Administration Review*, 2017. https://doi.org/10.1111/puar.12697 — read in the authors' manuscript held by the Oxford University Research Archive: https://ora.ox.ac.uk/objects/uuid:2bd169fd-0b27-46e4-8b81-1ccfccf7c55a |
| [S7] | FixMyStreet. *Frequently Asked Questions*. mySociety. https://www.fixmystreet.com/faq |
| [S8] | FixMyStreet Platform. *How does FixMyStreet work?* mySociety. https://fixmystreet.org/how-it-works/ |
| [S9] | mySociety blog, posts tagged "street fault reporting": "Faster reporting on FixMyStreet: start your report with a photo" (22 January 2026) and "Stop right there! That's already been reported" (24 April 2019). https://www.mysociety.org/tag/street-fault-reporting/ |
| [S10] | CivicPlus. *SeeClickFix 311 CRM: Resident Self-Service and Automated Communication*. https://www.civicplus.com/seeclickfix-311-crm/resident-self-service/ |
| [S11] | CivicPlus. *SeeClickFix 311 CRM: 311 Request Software*. https://www.civicplus.com/seeclickfix-311-crm/311-request-software/ |
| [S12] | Tel Aviv-Yafo Municipality. *מוקד שירות 106 פלוס* [106 Plus service centre]. https://www.tel-aviv.gov.il/Contact/Pages/106.aspx |
| [S13] | Tel Aviv-Yafo Municipality. *יישומוני המובייל של עיריית תל אביב-יפו* [The municipality's mobile applications]. https://www.tel-aviv.gov.il/Transparency/Pages/MobileTLV.aspx |
| [S14] | Apple App Store listing, "Jerusalem Municipality", published by the Municipality of Jerusalem. https://apps.apple.com/us/app/id1458327279 |
| [S15] | World Wide Web Consortium. *Web Content Accessibility Guidelines (WCAG) 2.2*. W3C Recommendation, 12 December 2024. https://www.w3.org/TR/WCAG22/ |
| [S16] | Flutter documentation. *Accessibility*. https://docs.flutter.dev/ui/accessibility-and-internationalization/accessibility |

**Use of AI tools.** This document was drafted with an AI coding assistant under the team's
direction, from decisions the team made and approved. The team reviews and is responsible
for its content. AI assistance is recorded in the project's AI usage log.
