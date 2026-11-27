# FixMyCity — Product Requirements Document (PRD)

| | |
|---|---|
| **Document status** | **Final version for submission** |
| **Version / date** | 1.3 · 27 November 2026 |
| **Course** | Developing Smart Mobile Apps with AI · Kinneret College · academic year 5787 (תשפ״ז), Semester A |
| **Assignment** | "Product Requirements Document (PRD)", set by Khalid Zoabi [S1] |
| **Course lecturer** | Dr. Adnan Agbaria |
| **Team** | Saeed Khoury · Fdl Abo Shaheen |

**Version history**

| Version | Date | Change |
|---|---|---|
| 0.1 | 1 November 2026 | First outline (9 sections). Superseded. |
| 0.9 | 12 November 2026 | Complete rewrite in the lecturer's 15-section structure, from the approved requirements baseline. |
| 1.0 | 23 November 2026 | Team decisions of 17 November: responsibility split, guest access and the public City Reports list. Design decisions DP-01 to DP-10 confirmed. |
| 1.1 | 24 November 2026 | A wireframe for every Must-have screen (WF-01 to WF-17). Goals G-1 to G-8 rewritten with measurable targets and stages. Existing-solutions review extended and corrected. Address lookup (EXT-10), retention and privacy-law requirements added. New Should-have feature: AI-suggested priority (C-27, FR-73). Section 12 decisions and Section 15 made consistent. Appendix C (optional interview guide) added. The team confirmed DP-11 to DP-13, checked the Arabic wording of the wireframes, and decided not to hold interviews (the assignment brief does not ask for them). |
| 1.2 | 26 November 2026 | Consistency pass before submission (Section 15.4): the AI priority suggestion now follows the Resident's AI consent and has its own rules (FR-73, DP-15); the outcome of deleting an account is defined (FR-74, DP-14); requirements written for self-service account deletion (FR-75) and the City Reports map (FR-76); an unconfirmed submission, including a connection lost after sending, is reported honestly (FR-20); consent for the priority suggestion is checked again when the photo is sent; access criteria AC-19.1 and AC-19.2 narrowed to private data; the data model records every AI decision time; every user story covers the happy path, an error state and an edge case; wireframes WF-03, WF-04, WF-07, WF-09 to WF-12 and WF-14 completed; planned weeks added to the milestones; cross-references corrected. On 26 November the team confirmed DP-14, DP-15 and NFR-C3, and recorded the submission closing time (OQ-02). |
| 1.3 | 27 November 2026 | High-fidelity mockups MK-01 to MK-17 added (Section 10.3): one for each wireframe, with the same screen text, in the team's Liquid Glass visual style. No requirement, wireframe or diagram changed (Section 15.5). |

**At a glance**

| | |
|---|---|
| **What it is** | FixMyCity is a mobile application (Flutter, Android and iOS) in which a Resident reports a problem in a public place with a photo, a location and a category, and then follows the report's status with its date and time. An AI service suggests the category from the photo; the Resident always decides. |
| **Who uses it** | Guest (browses Home and the public City Reports), Resident (reports and follows reports) and Municipal Operator (handles all reports). Three interface languages: English, Arabic and Hebrew, with right-to-left layout. |
| **What this version is** | A course project with one **simulated municipality**: the team plays the Operator, and no report is sent to any real authority. |
| **Scope (Section 7)** | The MVP is 16 Must-have features. Should-have and Could-have features start only after the MVP works end to end. |
| **Size of the specification** | 76 functional requirements (60 Must, 12 Should, 4 Could) · 30 user stories with 168 acceptance criteria · 59 non-functional requirements · 18 screens, 15 of them for the MVP, with 17 wireframes and 17 high-fidelity mockups · 5 diagrams · 13 risks |
| **How success is judged (Section 6)** | Eight goals: report in 90 seconds or less (G-1), complete reports (G-2), visible follow-up (G-3), three languages (G-4), accessibility (G-5), AI suggestion correct on at least 80 of 100 photographs (G-6), 4 of 5 new users report unaided (G-7), SUS usability score of at least 68 (G-8). Nothing has been measured yet. |
| **Responsible AI** | The AI output is a suggestion with a label; only the first photo is sent, without its location data, and only with the Resident's agreement; manual reporting always works; AI-suggested priorities and AI duplicate proposals are only ever shown to the Operator, who decides. |
| **Not decided yet** | Approval of the proposal by the lecturer (OQ-19); the services to use (OQ-04, OQ-05). All 19 open questions are in Section 15.2. |

**How to read this document**

- The 15 numbered sections follow the order required by the assignment [S1]. Appendices A
  (traceability), B (references) and C (optional interview guide) are unnumbered additions.
- **Identifiers.** `G` goals · `C` features · `FR` functional requirements · `US` user stories ·
  `AC` acceptance criteria · `SCR` screens · `WF` wireframes · `DG` diagrams · `NFR`
  non-functional requirements · `EXT` external interfaces · `ASM` assumptions · `RISK` risks ·
  `OQ` open questions · `DP` design decisions · `UC` use cases (DG-01) · `[S n]` sources. A name or identifier means the
  same thing everywhere in the document. Identifiers are permanent: a removed item keeps its
  number unused, and a new item takes the next free number, so numbers are not always in page order.
- **Confidence labels.** *Approved* = decided by the team. *Provisional* = a target or value the
  team accepted for now and will confirm by testing. *Proposed* = suggested in a version and
  waiting for the team's confirmation (Section 15.3). *TBD* = not decided; listed in Section 15.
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
| WF-01 to WF-17 | Wireframes (mandatory) | Section 10.2 | Seventeen greyscale sketches: one for each of the 15 Must-have screens, plus a second state of New Report and its Arabic right-to-left version |
| MK-01 to MK-17 | High-fidelity mockups (additional) | Section 10.3 | The same seventeen screens in colour, in the product's visual style; illustrations, not requirements |

All diagrams (DG-01 to DG-05) and the wireframes are drawn as SVG vector images in one visual
style (Appendix B, use of AI tools). In the submitted PDF each one appears as a rendered image. Two-way arrows mean that the user can go
both ways; their label reads "forward / back".

---

## 1. Project Details and Team Members

**Application name:** FixMyCity

| Team member | Primary area of responsibility |
|---|---|
| Fdl Abo Shaheen | Resident side: sign-up and sign-in, creating a report (photos, location, category, AI suggestion), My Reports, report detail and status tracking |
| Saeed Khoury | Municipal Operator side: the report queue, operator report detail, status updates, notes and rejection reasons, the status history |
| Both | Testing (unit, widget and end-to-end) and translations (English, Arabic, Hebrew, right-to-left layout); this document |
| Fdl Abo Shaheen *(proposed; confirmed at stage I-1)* | Settings and account deletion (FR-06 to FR-08, FR-74, FR-75); the AI relay (EXT-5) and the AI evaluation (Section 11.5), because the AI suggestion is part of creating a report |
| Saeed Khoury *(proposed; confirmed at stage I-1)* | Guest Home and City Reports with hiding (FR-65, FR-67, FR-70); server-side authorisation (FR-60), because it enforces the Operator rules |

> Responsibility was divided by the team on 17 November 2026 (OQ-01, resolved). The owners of the shared
> foundations are proposed; they are confirmed or rebalanced at stage I-1.

| Item | Value |
|---|---|
| Document version and date | 1.2 · 26 November 2026 |
| Development technology | Flutter with the Dart language, as the assignment states for the course [S1] |
| Target platforms | Android and iOS (Section 12) |
| Project proposal status | Approval by the course lecturer is **pending** (OQ-19) |
| Privacy and deletion contact | A shared team email address, created in stage I-2 before account deletion is built, and shown on Create Account and in Settings (FR-71, FR-74). It is not the personal address of either student |
| Submission | One PDF file through Moodle [S1]; submission closes at 00:00 on 28 November 2026, that is, at midnight between 27 and 28 November (OQ-02, resolved) |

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

**No primary research.** The team has not interviewed residents or municipal staff and has run
no survey. The only first-hand input was an in-class client role-play, which is not evidence
about real users. The assignment brief does not ask for interviews, and on 24 November 2026 the
team decided not to hold any in this version (OQ-20). Appendix C keeps an optional guide for
three short interviews, with the planned questions only; no result is reported in this document.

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
| **Resident** | Any person with a smartphone who notices a local issue. Reads Arabic, Hebrew or English. May use large text, a screen reader or reduced motion. Needs to complete a report within the G-1 target and to see what happened afterwards. | Create an account and sign in; view City Reports; create reports with photos, category, location and optional description; accept, change or ignore AI suggestions; switch AI suggestions off; view own reports and their history; change display name and language; reset password; have the account deleted on request (FR-74). *Should-have:* edit or withdraw a report while it is Submitted; delete the account in Settings (FR-75). | See any other resident's photos, exact location, name or history (only the public summary in City Reports); change a report after review has started; change any status except withdrawing an own Submitted report (Should-have); obtain the Operator role; delete history. |
| **Municipal Operator** | A person handling reports for the municipality. In this version, a team member signed in to an Operator account. Needs to see what was reported and where, and to record what was done. | Sign in; view all reports with photos, details, the AI Suggested mark and the reporter's display name; change status along the allowed transitions; add a note for the Resident with a status change; reject with a reason; hide a report from City Reports, with a reason; change display name and language. *Should-have:* filter the list, correct a category, set a priority, see an AI-suggested priority, link a duplicate. | See a Resident's email address or other contact details; change a report's photos or description; delete a report or a history entry; change status outside the allowed transitions; reopen a report in a final status; create reports. |

**Illustrative user profiles.** These are assumptions used for design. They are not based on
interviews (Section 3.2, Appendix C).

- *Resident reporter.* Notices a broken streetlight on the way home, has one free hand and a
  few minutes, and wants confirmation that the report was received and later seen.
- *Municipal operator.* Works through a list of new reports, needs to recognise the issue from
  the photo and location without contacting the reporter, and records each step.

**DG-01 — Use case diagram: who can do what**

*What it shows.* The three user types, the external AI service, and the Must-have use cases
with the functional requirements that define them. *Why it matters.* It fixes the boundary
between the roles that Sections 8 and 9 rely on. The dashed «extend» arrow shows that reviewing an AI
suggestion is an optional part of creating a report: it does not happen when AI suggestions are off,
declined or unavailable.

![DG-01 — Use case diagram: the three user types, the external AI service and the Must-have use cases UC-0 to UC-7 with their requirement IDs](diagrams/DG-01-use-case.svg)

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
| Delete own account | No | On request (FR-74); in Settings when FR-75 is built | No (accounts provided by the team) |
| Change own role | No | No | No |


## 5. Existing Solutions and Differentiation

The services below were reviewed from their own public pages: those cited as [S4] to [S14] on
12 November 2026, and [S17] to [S24] on 24 November 2026. **Not stated** in a cell means that
the pages reviewed do not say; it does not mean the capability is missing. Where a language is
not in a service's published list, the cell says so.

| Solution | What it does (from the cited pages) |
|---|---|
| **Municipal telephone call centre (106)** | Receives residents' messages by phone, records and routes them, follows up the repair [S4]. Operated by 75% of local authorities according to [S4]; the State Comptroller's 2023 count implies about 77% (Section 3.2) [S5]. |
| **106 Plus application, Tel Aviv-Yafo** | The city's application for its 106 Plus service centre. It "allows reporting events and hazards around the city and following the handling status of the report"; a photo can be attached. The same service is reachable by phone, WhatsApp and an online form; status can be checked for reports that are not anonymous [S12][S13]. Its App Store listing gives English and Hebrew as its languages [S19]. |
| **Jerusalem Municipality application** | A general city application: information, payments and forms, and reporting to the 106 call centre [S14]. |
| **My City (C4MUNI LTD, Israel)** | A mobile application whose App Store listing names the local authorities it serves, among them Arab and Druze communities in northern Israel [S17]. The pages reviewed do not describe its reporting features or its languages. |
| **FixMyStreet (mySociety, United Kingdom)** | An independent website and applications. The user places a pin on a map and describes the problem; the report is sent to the responsible council and published on the site. The council replies to the reporter directly. Since January 2026 a report can start from a photo, whose stored location data is used to place the pin. Possible duplicates are shown so that a user can follow an existing report instead [S7][S8][S9]. |
| **SeeClickFix 311 CRM (CivicPlus, United States)** | A product sold to local governments. Residents submit requests through a mobile application and a web portal, "view the status and history of their service requests", receive automated status updates, and can follow neighbours' requests. It can "automatically detect duplicate requests before they're submitted" [S10][S11]. The mobile application is offered in 14 languages, Arabic among them; Hebrew is not in the list [S18][S23]. A city application built on it mentions "smarter category suggestions powered by AI" in an update note; the note does not say what the suggestions are based on [S24]. |
| **SF311 (City and County of San Francisco, United States)** | The city's application for non-emergency issues: photos, location and details in one screen, saved and followed requests, and a feature the city calls "Smart photo recognition" [S20][S21]. The pages do not say what it recognises. The application is offered in English, Chinese, Spanish and Filipino [S22]. |

**Comparison of capabilities**

| Capability | 106 Plus (Tel Aviv-Yafo) | FixMyStreet | SeeClickFix | SF311 | FixMyCity, first version |
|---|:---:|:---:|:---:|:---:|:---:|
| Report with a photo | Yes [S12] | Yes [S9] | Yes [S23] | Yes [S20] | **Yes (Must)** |
| Location captured by the device or on a map | Not stated | Yes [S7] | Yes [S10] | Yes [S20] | **Yes (Must)** |
| Reporter can follow status in the application | Yes [S13] | Yes, replies and updates [S7] | Yes [S10] | Yes [S21] | **Yes, with timestamped history (Must)** |
| Other people's reports are public | Not stated | Yes [S7] | Partly [S10] | Not stated | **A limited summary only (Must)** |
| Possible duplicates shown before submitting | Not stated | Yes [S9] | Yes [S11] | Not stated | Should |
| A category or request type suggested from the photo | Not stated | Not stated | Not stated; AI category suggestions in a city application [S24] | "Smart photo recognition", not described [S20] | **Yes (Must)** |
| Arabic interface | Not in its languages [S19] | Not stated | Yes [S18][S23] | Not in its languages [S22] | **Yes (Must)** |
| Hebrew interface | Yes [S19] | Not stated | Not in its languages [S18][S23] | Not in its languages [S22] | **Yes (Must)** |
| Connected to a real municipality | Yes | Yes (UK councils) | Yes (customer governments) | Yes | **No (simulated)** |

**What is missing, from the target audience's point of view**

- The municipal applications reviewed each serve one city [S12][S14]. A resident of an
  authority without such an application, or without a call centre at all (about 23% of
  authorities, and about 58.5% in Arab society [S5]), may have no comparable channel.
- FixMyStreet states that it covers the United Kingdom [S7]. SeeClickFix is available where a
  local government has bought it [S10], and SF311 serves San Francisco [S20]. None of the pages
  reviewed for them mentions Israel.
- Among the pages reviewed, none lists Arabic, Hebrew and English together for one service: the
  Tel Aviv-Yafo application lists English and Hebrew [S19], SeeClickFix lists Arabic and not
  Hebrew [S18], and SF311 lists neither [S22]. This is a statement about the pages reviewed, not
  about every service in existence.

**What FixMyCity does differently, and what it does not**

**Positioning.** For residents of Israeli local authorities whose reporting channel is a
telephone line, a Hebrew-only form or nothing at all (Section 3.2), FixMyCity offers one
reporting flow in Arabic, Hebrew and English, a photo-based category suggestion the Resident
confirms, visible follow-up of every status change, and a public list that never shows photos,
exact locations or reporter names.

1. *Three interface languages are a requirement of the first version.* Arabic, Hebrew and
   English with full right-to-left layout are Must-have from the first screen, not an addition.
   This is a requirement the team set for itself, not an advantage no one else could build.
2. *A category suggestion from the photo that the Resident must accept or change,* with manual
   reporting always available. Similar features exist elsewhere (SF311 "Smart photo
   recognition" [S20], AI category suggestions in a SeeClickFix-based application [S24]); what
   the team adds is the explicit labelling, the Resident's control and the measured evaluation
   of Section 11.5.
3. *City Reports shows what has been reported while keeping accounts and exact locations
   private:* no photos, no exact location and no reporter names are public. A description is
   published as its Resident wrote it, so the form asks for no names or contact details and an
   Operator can hide a report that includes them (FR-69, FR-70).
4. *Every status change is kept in a history with its date and time,* and cannot be edited.

**Honest limitation.** The existing services are connected to real authorities that repair
things. FixMyCity's first version is a simulation and repairs nothing. Its value in this course
is a complete, tested and accessible reporting flow, not a better repair service.

## 6. Goals and Success Metrics

All targets were set by the team as acceptance targets. **None has been measured yet.** The
dates of the final project and its demonstration are not known (OQ-21), so each target is tied
to the stage of Section 15.1 at which it is measured and to that stage's planned week, counted
from the start of implementation (13 weeks, provisional). Week 1 is the first week of
implementation after the proposal is approved (OQ-19); if that start moves, every week moves
with it. G-1 to G-6 check that the product works as specified; G-2 to G-4 are guarantees that answer
Section 3.2: reports an Operator can act on, follow-up the Resident can see, and every text in
three languages. G-7 and G-8 check whether people can use it.

| ID | Goal | Metric: what is measured | Target (number) | By when |
|---|---|---|---|---|
| G-1 | A report takes 90 seconds or less | Time from opening New Report (SCR-06) to the confirmation (SCR-10) | Median of 90 seconds or less over 10 timed trials | End of stage I-8, week 10 (MVP complete); repeated at I-10, week 13 |
| G-2 | Reports arrive complete | Share of submitted reports that contain at least one photo, a category and a location | 100% | End of stage I-8, week 10 |
| G-3 | Follow-up is visible | Share of Operator status changes that are recorded in the history and visible to the report's owner with date and time | 100% | End of stage I-8, week 10 |
| G-4 | All interface texts exist in three languages | Share of interface texts on Must-have screens available in English, Arabic and Hebrew | 100% | End of stage I-7, week 9 |
| G-5 | Accessible | Share of the accessibility requirements NFR-A1 to NFR-A13 that can be tested in the available environments and pass on Must-have screens | 100%; requirements that cannot be tested are listed | End of stage I-8, week 10 |
| G-6 | The AI suggestion is useful | Correct category suggestions on the evaluation set (Section 11.5) | At least 80 of the 100 photographs in the five named categories (*provisional*) | Compared before an AI service is chosen (I-1, week 1); reported at the end of I-6 (week 8); repeated at I-10 (week 13) |
| G-7 | New users can report without help | Share of test users who submit a report without any help from the team | At least 4 of 5 test users | Stage I-10, week 13, before the final demonstration |
| G-8 | The application is easy to use | Mean System Usability Scale (SUS) score [S26] of the same test users | At least 68, the commonly cited average [S27] | Stage I-10, week 13 |

**How each metric is measured**

- **G-1.** Each trial uses a signed-in Resident, a photo chosen from the photo library,
  permissions already granted, automatic location, and an accepted AI suggestion. The device or
  emulator, the network conditions and every individual duration are recorded. Ten controlled
  trials do not show that every user can report within 90 seconds.
- **G-2.** Automated validation tests, plus inspection of every report created in the scripted
  end-to-end runs.
- **G-3.** Scripted end-to-end scenarios that perform each allowed status change and then check
  the owner's Report Detail screen.
- **G-4.** A check of the translation files and a review of each Must-have screen by both team
  members in each language.
- **G-5.** One documented test per requirement and screen, with evidence.
- **G-6.** The evaluation procedure in Section 11.5.
- **G-7.** Five volunteers who are not team members each receive the same task ("report the
  pothole in this photo") on the same build, with no explanation. A trial in which the team has
  to step in counts as not unaided. What each tester did is recorded. Five testers do not show
  how all users behave.
- **G-8.** After the G-7 session each tester fills in the ten-question SUS questionnaire [S26];
  scores are computed by the standard method and averaged, and the mean is compared with 68
  [S27]. With five testers the result is only an indication.

**Not a target of this project.** A first status update within 48 hours is a possible objective
for a real municipal deployment. The first version records the submission time and the time of
the first Operator update so that this can be measured later. It is not promised and is not a
course target.

## 7. Product Scope and Prioritisation

Priorities use the MoSCoW method named in the assignment [S1]: **Must**, **Should**,
**Could**, **Won't** (not in this version).

### 7.1 Capabilities of the full product

Accounts and profiles; reporting with photos, category, location and description; AI
assistance for category, description, priority and duplicate detection; tracking with history and
notifications; an Operator workflow with filtering, correction, priority, duplicate linking
and statistics; three interface languages; and, later, a web dashboard for Operators,
routing of reports by area, and integration with real municipal systems.

### 7.2 The MVP: what the first version must contain

The MVP is the 16 Must-have features below. **It is complete when a Guest can browse City
Reports without an account, a Resident can create an account, submit a report with a photo, a category and a location (with or without an AI
suggestion), and see every status change made by an Operator, in English, Arabic and
Hebrew, with all Must-have functional requirements of Section 8 and all non-functional
requirements of Section 13 met, except NFR-U4 (Should-have) and NFR-U6 and NFR-U7, which are
measured with test users at stage I-10; a check that needs a physical device that is not
available is listed as not verified (G-5, OQ-23).** No Should-have feature
is started before this works end to end.

| Feature | Capability | Requirements |
|---|---|---|
| C-01 | Registration, sign-in, sign-out, password reset, simulation notice, end of session, account deletion on request | FR-01 to FR-05, FR-71, FR-72, FR-74 |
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
| C-31 | Map view of City Reports, at street or area level only | Should | FR-76 |
| C-09 | Edit or withdraw a report while it is Submitted | Should | FR-39, FR-40 |
| C-12 | Possible-duplicate suggestions while creating a report | Should | FR-22 |
| C-14 | Self-service account deletion in Settings, with the effects defined in FR-74 | Should | FR-75 |
| C-16 | Operator filtering by status and category | Should | FR-52 |
| C-20 | Operator correction of the category | Should | FR-53 |
| C-21 | Operator priority | Should | FR-54 |
| C-22 | Link duplicate reports | Should | FR-55 |
| C-25 | AI-suggested description | Should | FR-33 |
| C-27 | AI-suggested priority: the AI proposes Low, Medium or High for a report from its first photo, only when its owner agreed to AI analysis; the Operator decides | Should | FR-73 |
| C-32 | "Liquid Glass" visual style: translucent, glass-like surfaces on navigation bars and sheets, as in recent Apple interfaces; a visual direction, never at the cost of accessibility or performance | Should | NFR-U4 |
| C-11 | Push notifications on status changes | Could | FR-41 |
| C-23 | Operator summary counts | Could | FR-56 |
| C-26 | AI finds reports that show the same problem, even from a different angle, and proposes them to the Operator, who decides *(needs privacy rules, OQ-18)* | Could | FR-57 |
| C-30 | Offline drafts, sent when a connection returns | Could | FR-42 |

The statuses Withdrawn and Duplicate are reachable only when C-09 and C-22 are built. The
Must-have workflow uses the other five statuses and works without them.

### 7.4 After the first version

A web dashboard for Operators; routing reports to the right authority by area; integration
with real municipal systems; an Administrator role; other sign-in methods.

### 7.5 Explicitly not included in this project version (Won't)

- "Me too" votes and comments on reports (City Reports is a read-only list).
- Verifying a Resident's email address before they can report.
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
| FR-74 | When a Resident account is deleted, on its owner's request sent to the contact address shown on Create Account and in Settings (FR-71), or after 24 months without sign-in (DP-12, NFR-V7):<br>(1) Its sign-in, email address and display name are deleted, and it can no longer sign in.<br>(2) Its reports, photos and history are kept until their own retention period ends: Operators see the owner as "Deleted account", history entries keep their action, values and time with the actor shown as "Resident (deleted account)", and City Reports is unchanged.<br>(3) The email address can then be used for a new account, which does not see the earlier reports (DP-14). | Resident | Must |
| FR-75 | A signed-in Resident can delete their own account in Settings, after confirming and entering their password. The effects are those of FR-74, and the application then returns to Home as a Guest. | Resident | Should |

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
| FR-20 | If the application cannot confirm that the report was stored:<br>(1) It keeps the entered data and selected photos for as long as the application stays open, and offers Retry.<br>(2) It states that the report was not submitted only when nothing was sent (there was no connection when Submit was pressed) or the service answered that it refused the report.<br>(3) In every other case, including a connection lost after the report was sent and no response within the time limit (NFR-R4), it states that it could not confirm whether the report was submitted.<br>(4) Retry sends the same submission again, so a report already stored by an earlier attempt is confirmed and never created twice (FR-19).<br>A refusal because the sign-in session has ended is handled by FR-72 instead. | Resident | Must |
| FR-21 | The Resident can adjust the report's position on a map. The position can also be set without a dragging gesture. | Resident | Should |
| FR-22 | Before submission, for a report that has coordinates, the application shows up to three possible duplicates: reports of the same category within 100 metres whose status is Submitted, In Review or In Progress (*values proposed*, OQ-17). For each it shows only category, status, street or area and submission date, a subset of the City Reports fields (FR-67) without the description. If the check fails or gives no answer within 5 seconds (*provisional*), the report is submitted without suggestions. The Resident can still submit a new report. | Resident | Should |

### 8.3 AI category suggestion

| ID | Requirement | User type | Priority |
|---|---|---|---|
| FR-23 | (1) Before a Resident's first AI analysis, and again each time they switch AI suggestions back on, the application explains that the first photo will be sent to an external AI service, for what purpose, and that the result is a suggestion and not a verified decision, and offers Accept and Decline.<br>(2) Once C-25 and C-27 are built, the explanation also states that the same photo is used, on request, to suggest a description (FR-33) and to suggest to Operators how urgent the issue looks (FR-73).<br>(3) The explanation has a version number; when its wording changes, it is shown again before the next analysis.<br>(4) Declining switches AI suggestions off (FR-08) and returns to the form with manual category selection. | Resident | Must |
| FR-24 | When AI suggestions are on and the explanation has been accepted, adding the first photo to a report starts one AI analysis of that photo without further action. The second and third photos are never sent for analysis. | Resident | Must |
| FR-25 | An AI analysis returns exactly one of the six categories or "No Suggestion". A returned category is shown with the label "AI Suggestion" and without any confidence value or percentage. | Resident | Must |
| FR-26 | An AI suggestion becomes the report's category only when the Resident accepts it (DP-01). It never replaces a category the Resident has already selected; in that case it is shown separately as a suggestion. No AI result submits a report. | Resident | Must |
| FR-27 | While an AI analysis is running, the form shows that analysis is in progress, and every field, including the category, stays usable. | Resident | Must |
| FR-28 | A category analysis ends after at most 10 seconds. A report has at most two category analyses. The first starts automatically (FR-24). The second starts only when the Resident asks for it, and is offered only if the Resident has not selected a category and either the first analysis produced no category or the first photo has since been changed. | Resident | Must |
| FR-29 | When an analysis produces no category (time limit reached, AI service unavailable, no connection, an answer that is not one of the seven permitted values, or "No Suggestion"), the application shows a message that no suggestion is available, leaves the form and photos unchanged, and lets the Resident select a category and submit. Nothing is displayed as an AI suggestion unless a permitted category was returned. | Resident | Must |
| FR-30 | When the first photo is removed or replaced, the suggestion made for the earlier photo is cleared, a result that arrives later for the earlier photo is discarded, a category the Resident selected manually is kept (a category set by accepting the earlier suggestion: DP-02), and the limit of two analyses per report is not reset. | Resident | Must |
| FR-31 | Only the first photo, with its embedded metadata removed, is sent for AI analysis. The Resident's name, email address, telephone number, account identifier, location and description are not sent to the AI service. | Resident | Must |
| FR-32 | For each report the application records the AI-suggested category (if any) and when it was returned, whether the Resident accepted or changed it and when, and the category the Resident submitted and when. A later correction by an Operator (FR-53) never changes the recorded submitted category. | Resident | Must |
| FR-33 | On the Resident's request, and only while AI suggestions are on and the current AI explanation is accepted (FR-23), the application proposes a description of at most 500 characters based on the first photo, in the current interface language, labelled as an AI suggestion. The Resident can edit, accept or discard it. At most two requests per report. If no usable text is returned, the description field is left as it was. | Resident | Should |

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
| FR-44 | An Operator can open any report and see its photos, category, whether the category came from an accepted AI suggestion ("AI Suggested") and what the AI suggested, its location (the text, and coordinates when available), description, the reporter's display name, current status and complete history. The Resident's email address and other account details are never shown; the description and photos are shown as the Resident provided them (FR-69). | Operator | Must |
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
| FR-57 | The application compares the photos and locations of reports with AI assistance and proposes to an Operator reports that may show the same problem, even when it was photographed from a different angle. The Operator decides: nothing is merged, linked or hidden automatically (FR-55). Not scheduled until its own privacy rules are defined (OQ-18). | Operator | Could |
| FR-73 | An Operator sees, on a report, a priority of Low, Medium or High suggested by AI from the report's first photo, labelled "AI Suggested priority".<br>(1) *When it runs.* Once, automatically, after the report is stored, and only if, at submission, its owner had AI suggestions on and had accepted the current AI explanation (FR-23); this is recorded with the report.<br>(2) *Consent checked again.* Immediately before the photo is sent, AI suggestions must still be on and the AI explanation in force must have been accepted; otherwise the photo is not sent, no suggestion is shown, and no analysis of that photo starts later.<br>(3) *Photo replaced.* If the first photo is replaced or removed while the report is Submitted (FR-39), the suggestion is cleared, a result that arrives later for the earlier photo is discarded, and one analysis of the new first photo starts under the same conditions.<br>(4) *Who sees it.* Only Operators; never Residents, Guests or City Reports. It is not the report's priority, which stays as the Operator set it (FR-54), unset by default, and it never changes a status.<br>(5) *Failure and limits.* If the analysis fails, takes more than 10 seconds or returns anything other than the three values, no suggestion is shown. The input limits of FR-31 apply; it does not count toward the two category analyses of FR-28. | Operator | Should |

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
| FR-65 | Without signing in, a person (a Guest) can open the application and use Home, City Reports and Settings (the language, the privacy contact and Sign In). Home explains how reporting works and shows the six categories. My Reports tells a Guest that signing in is needed to see their own reports and offers Sign In and Create Account. | Guest | Must |
| FR-66 | When a Guest presses New Report, Sign In opens and offers Create Account; no report form is shown before sign-in. After a Resident signs in or creates an account from there, New Report opens. An Operator who signs in goes to Operator Reports. | Guest | Must |
| FR-67 | City Reports lists the reports of all Residents, most recently submitted first, showing for each only its category, current status, submission date, street or area (FR-68) and description. Photos, coordinates, the typed location, the reporter's display name and account details, Operator notes, rejection reasons, history, priority and AI data are never shown. Reports hidden by an Operator (FR-70) and withdrawn reports are not listed. When there are no reports, the screen says so. | All | Must |
| FR-68 | Each report has a public street or area: the street name without a house number, or the neighbourhood when no street is identified. When a position was obtained, the application asks the address lookup (EXT-10) for the street name of that position and fills it in. When the lookup returns no street, is unavailable, or the location was only typed, the Resident enters it. The Resident can see and correct it before submitting, and the form asks for no house number. | Resident | Must |
| FR-69 | Before submitting, New Report states which parts of the report will appear in City Reports (category, status, date, street or area, description) and that photos, the exact location and the Resident's display name will not. Because the description and the street or area are published as written, the form asks the Resident not to include names, contact details or a house number; an Operator can hide a report that does (FR-70). | Resident | Must |
| FR-70 | An Operator can hide a report from City Reports, for example because its description is offensive or names a person, by giving a reason of 1 to 500 characters, and can show it again. Hiding changes nothing else about the report. Each change is recorded in the history, and the owner sees it with the reason. | Operator | Must |
| FR-71 | Home and Create Account state that FixMyCity is a course project with a simulated municipality: reports are not sent to any real authority, and team members acting as Operators see the reports. Create Account also states which personal data is collected (email address, display name, report photos and locations) and why, how long it is kept (DP-12), and the team's contact address for privacy and deletion requests (Section 1, FR-74); Settings shows the same contact address. | All | Must |
| FR-72 | If the sign-in session ends while the application is open, the next action that needs an account opens Sign In with a message that the user must sign in again (DP-07). A report form that was not submitted is lost (DP-07), and the message says so. | Both | Must |
| FR-76 | City Reports can be shown on a map as well as a list. Each report appears as one marker at the centre of its public street or area (FR-68), never at its own coordinates, and selecting a marker shows only the fields of FR-67. Hidden and withdrawn reports are not shown. The list stays available, so the map is never the only way to reach a report and no action needs a dragging gesture (NFR-A11). | All | Should |

Accessibility requirements apply to every screen and are listed as NFR-A1 to NFR-A13 in
Section 13.

## 9. User Stories and Use Scenarios

Each story names the requirements it implements and the screens it uses. Acceptance criteria
are written as Given / When / Then and are marked **H** (happy path), **E** (error state) or
**X** (edge case: empty input, missing data, repeated action). The acceptance criteria are
also the acceptance tests referenced in Appendix A. Should-have stories are marked.
The Should-have map pin (FR-21) and City Reports map (FR-76), and the Could-have features
(FR-41, FR-42, FR-56, FR-57), have no stories yet; they are written when a feature is scheduled.
Story numbers are permanent identifiers (see "How to read this document"), so the Should-have
stories US-28 to US-30, added later, appear with the other Should-have stories in 9.7. Every
story has at least one criterion of each type.

### 9.1 Accounts and language

**US-01 — Create and manage my account** · FR-01, FR-05, FR-06, FR-74 · SCR-02, SCR-04
*As a Resident, I want to create an account with my name, email address and password, and to correct my name later, so that I can submit reports and follow them.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-01.1 | H | A visitor is on Create Account | They enter a display name of 2 to 40 characters, a valid email address that has no account, and a password of at least 8 characters, and confirm | A Resident account is created; New Report opens if the visitor came from New Report, otherwise My Reports opens and shows that there are no reports yet |
| AC-01.2 | E | A visitor is on Create Account | The email address is not in a valid format, or the password has fewer than 8 characters | No account is created; a message next to each affected field says what to correct; the other fields keep their values |
| AC-01.3 | X | An account already exists for the email address | The visitor submits the form with that address | No second account is created; the visitor is told an account cannot be created with this address and is offered Sign In and Reset Password |
| AC-01.4 | X | An account was just created | The new user looks at the available screens | The role is Resident; no Operator screen or action is available |
| AC-01.5 | H | A signed-in user is in Settings | They change the display name to another name of 2 to 40 characters and save | The new name is stored; Operators see it on that user's reports |
| AC-01.6 | E | A signed-in user is in Settings | They enter a display name of one character, or only spaces | The change is refused with a message next to the field; the previous name stays |
| AC-01.7 | X | A Resident's account with a report In Review is deleted on the owner's request (FR-74) | An Operator opens that report | The report, its photos and its history are shown unchanged, with the owner as "Deleted account" and no name or email address; the report is still listed in City Reports |
| AC-01.8 | E | A Resident's account was deleted | Someone signs in with its former email address and password | Sign-in fails as for an incorrect password (FR-02); creating a new account with that address works and shows no earlier report |

**US-02 — Sign in and reach my role's home screen** · FR-02, FR-03, FR-05, FR-72 · SCR-01, SCR-17
*As a registered user, I want to sign in and see the screens for my role, so that I can do my own tasks and nothing else.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-02.1 | H | A Resident account exists | The user signs in with the correct email address and password | New Report (SCR-06) opens if they came from New Report, otherwise My Reports (SCR-05) |
| AC-02.2 | H | A Municipal Operator account exists | The user signs in correctly | Operator Reports (SCR-12) opens; New Report and My Reports are not offered |
| AC-02.3 | E | Any account | The password is wrong | The user stays on Sign In and sees that the email address or password is incorrect |
| AC-02.4 | E | The device has no connection | The user tries to sign in | A message says sign-in needs a connection and offers Retry |
| AC-02.5 | X | A user is signed in | They sign out and then use the device's back action | Home (SCR-17) is shown as for a Guest; none of the account's reports or private data is visible |
| AC-02.6 | X | A user is signed in and their session ends while the application is open | They perform an action that needs an account | Sign In opens with a message that they must sign in again; if a New Report form with content was open, the message also says that its content was lost (FR-72) |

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
| AC-04.7 | X | The device has no connection | The user changes the language in Settings | The change applies to every screen at once, because changing the language needs no connection |
| AC-04.8 | E | The interface is in Hebrew | A submission fails because the device has no connection | The error message and the Retry action are in Hebrew and laid out right-to-left (FR-61, FR-62) |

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
| AC-05.6 | E | A signed-in Resident submits a complete form | The service refuses one value (for example a photo above the NFR-P7 limit, NFR-S8) | Nothing is stored; a message names the problem; the form keeps its data (FR-20) |

**US-06 — Be told exactly what is missing** · FR-17, FR-15 · SCR-06
*As a Resident, I want the form to tell me what is missing, so that I can fix it and submit.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-06.1 | E | The form has a category and a location but no photo | The Resident presses Submit | Nothing is submitted; a message next to Photos says at least one photo is required; the other fields keep their values |
| AC-06.2 | E | The form has a photo and a location but no category | The Resident presses Submit | Nothing is submitted; a message next to Category says a category is required |
| AC-06.3 | X | The Resident typed only spaces as the location | They confirm the location | The location is refused; the guidance on what to enter is shown |
| AC-06.4 | X | Photo, category and location are all missing | The Resident presses Submit | Each of the three is named next to its own field |
| AC-06.5 | H | A submission was refused because the photo was missing | The Resident adds a photo and presses Submit again | The report is submitted and the earlier messages disappear |

**US-07 — Give the location when automatic detection is refused or fails** · FR-14, FR-15 · SCR-06, SCR-08
*As a Resident, I want to type the location myself, so that I can report without sharing my device's position or when it cannot be found.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-07.1 | E | The Resident has refused location access | They open New Report | Manual entry is offered with guidance; the report can be submitted with a typed location and a street or area (FR-17) |
| AC-07.2 | E | Location access is allowed | No position is obtained within 10 seconds | Manual entry is offered; the rest of the form is unchanged |
| AC-07.3 | X | A position was obtained but the Resident judges it wrong | They choose Enter manually and type a location | The typed text is saved with the report and shown as typed text, not as coordinates |
| AC-07.4 | X | A report was submitted with a typed location only | An Operator opens it | The location text is shown and no coordinates are shown |
| AC-07.5 | H | Location access is allowed and a position is obtained within 10 seconds | The Resident opens New Report | The form shows that a position was obtained, and the public street or area is filled in (FR-14, FR-68) |

**US-08 — Add a photo when access is refused or the photo cannot be used** · FR-11, FR-12 · SCR-06
*As a Resident, I want to know why a photo cannot be added and what to do, so that I can still complete my report.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-08.1 | E | The Resident has refused camera access | They add a photo | Choosing from the photo library is available |
| AC-08.2 | E | Neither the camera nor the photo library is available | They try to add a photo or to submit | The form says a photo is required and how to allow access in the device settings; nothing is submitted |
| AC-08.3 | E | A chosen file cannot be read as a photo | It is selected | A message says the photo cannot be used and asks for another; photos already selected stay |
| AC-08.4 | H | Camera access is allowed | The Resident takes a photo | It appears in the form as photo 1 and can be removed or replaced |
| AC-08.5 | X | Of three selected photos, one cannot be read | The Resident confirms the selection | The two readable photos are added; a message names the photo that could not be used; nothing is removed without the Resident being told (FR-12) |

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
| AC-09.7 | E | The Resident presses Accept on AI Explanation, but the acceptance cannot be saved (no connection) | The analysis would start | No photo is sent; a message says AI suggestions need a connection; the form continues with manual selection, and the explanation is shown again before the next analysis |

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
| AC-10.7 | E | A suggestion is shown and the connection is then lost | The Resident accepts it | The category is set in the form; the suggestion, its outcome and their times are stored with the report when it is submitted (FR-32) |

**US-11 — Continue when AI cannot help** · FR-28, FR-29 · SCR-06
*As a Resident, I want to continue manually when no suggestion arrives, so that AI problems never stop my report.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-11.1 | E | An analysis is running | No result arrives within 10 seconds | The analysis ends; a message says no suggestion is available; photos and fields are unchanged; the Resident can select a category and submit |
| AC-11.2 | E | An analysis returns "No Suggestion" | The result arrives | The same message is shown; Try again is offered if the Resident has not selected a category |
| AC-11.3 | E | The AI service returns a value that is not one of the seven permitted values | The result arrives | It is treated as no suggestion; nothing is shown as an AI suggestion |
| AC-11.4 | X | Two analyses were already made for this report | The first photo is changed, or the Resident looks for Try again | Try again is not offered and no third analysis starts |
| AC-11.5 | E | The device has no connection | The Resident adds the first photo | The message that no suggestion is available is shown; manual selection and the rest of the form work |
| AC-11.6 | H | The first analysis returned "No Suggestion" and no category is selected | The Resident presses Try again and a category is returned | It is shown as an AI Suggestion that can be accepted (FR-28) |

**US-12 — Replace the first photo** · FR-28, FR-30 · SCR-06
*As a Resident, I want a suggestion to match the photo I actually submit, so that an old result never ends up on my report.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-12.1 | X | A suggestion is shown for photo A and no category is selected | The Resident replaces photo A with photo B | The suggestion is cleared; Try again is offered if one analysis remains |
| AC-12.2 | X | An analysis of photo A is running | The Resident replaces photo A, and the result for A arrives afterwards | The result is discarded and never shown |
| AC-12.3 | X | The Resident selected a category manually | They replace the first photo | The selected category is kept and no analysis is offered |
| AC-12.4 | H | A suggestion for photo A was accepted | The Resident replaces photo A with photo B and the second analysis returns a category | The earlier category is cleared (DP-02) and the new suggestion is shown for photo B |
| AC-12.5 | E | Photo A was replaced and the second analysis reaches the time limit | The result is due | No suggestion is shown, the Resident selects a category, and no third analysis is offered |

### 9.4 Submitting on an unreliable connection

**US-13 — Not lose my report on a bad connection** · FR-19, FR-20, NFR-C1 to NFR-C4 · SCR-06
*As a Resident, I want a failed submission to keep my work and never create two reports, so that I can simply try again.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-13.1 | E | A complete form, and the device has no connection | The Resident presses Submit | Nothing is sent; a message says the report was not submitted; all entered data and photos remain; Retry is offered |
| AC-13.2 | X | A complete form | The Resident presses Submit twice in quick succession | Exactly one report and one first history entry exist |
| AC-13.3 | X | The first attempt was stored but its confirmation never arrived | The Resident presses Retry | Exactly one report and one first history entry exist, and the confirmation is shown |
| AC-13.4 | E | A request receives no response for 15 seconds (*provisional*) | The Resident is waiting | A message says the application could not confirm whether the report was submitted; the form is kept and Retry is offered; Retry never creates a second report (FR-19, FR-20) |
| AC-13.5 | X | The form has content that was not submitted | The Resident leaves New Report | A warning says the content will be lost, and the Resident can stay (DP-06) |
| AC-13.6 | H | A complete form on the reference network | The Resident presses Submit | The report is stored once and Report Submitted appears within the NFR-P2 time |
| AC-13.7 | E | The report was sent and stored, and the connection is lost before the confirmation arrives | The application detects the lost connection | A message says it could not confirm whether the report was submitted, not that it failed; the form is kept; Retry, once connected, shows the confirmation and creates no second report (FR-19, FR-20) |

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
| AC-15.2 | H | A report exists | The Operator opens it | Photos, category, location, description, the reporter's display name, status and history are shown; the reporter's email address and other account details are not shown, and the description appears as the Resident wrote it (FR-44) |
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
| AC-18.3 | H | Two Operators have different reports open | Each saves an allowed status change | Both changes are saved, each with its own history entry |
| AC-18.4 | E | An Operator's change was refused because the report had changed | They review the current state and save an allowed change | The new change is saved; the earlier change by the other Operator is unchanged |

**US-19 — Keep every account within its permissions** · FR-05, FR-38, FR-51, FR-59, FR-60, FR-67 · all screens
*As a Resident, I want my reports and details to be available only to me and to Operators, so that I can report without exposing myself to other users.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-19.1 | E | A signed-in Resident | Their account requests another Resident's report beyond the public fields of FR-67 and the limited fields of FR-22 and FR-55 (photos, exact location, history, notes or name), by any means | The request is refused and none of those data is returned |
| AC-19.2 | E | A signed-in Resident | Their account requests a status change on any report, other than withdrawing their own Submitted report (FR-40, Should), by any means | The request is refused; status and history are unchanged |
| AC-19.3 | E | Any signed-in user | Their account requests a change of its own role | The request is refused |
| AC-19.4 | E | A signed-in Operator | Their account requests deletion of a report or a history entry, or a change to a photo or description | The request is refused |
| AC-19.5 | E | No user is signed in | A report photo is requested | The request is refused |
| AC-19.6 | E | No user is signed in | A report's photos, exact location, history, Operator notes or reporter's name is requested, by any means | The request is refused and no data is returned |
| AC-19.7 | E | No user is signed in | A report is created or a status is changed, by any means | The request is refused and nothing is stored |
| AC-19.8 | X | Any user, signed in or not | The data returned for City Reports is inspected in a test | It contains only the fields listed in FR-67 |
| AC-19.9 | H | A signed-in Resident | They open one of their own reports | Its photos, location, description, status and complete history are returned (FR-35) |

### 9.7 Should-have stories

**US-20 (Should) — Edit or withdraw before review starts** · FR-39, FR-40 · SCR-06, SCR-11
*As a Resident, I want to correct or withdraw my report before review starts, so that a mistake does not stay on record.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-20.1 | H | A Resident's report is Submitted | They change the description and save | The report shows the new description; the history has an entry naming the description, with its previous and new values and the date and time |
| AC-20.2 | H | A Resident's report is Submitted | They choose Withdraw and confirm | The status is Withdrawn; the report is read-only for its owner and for Operators |
| AC-20.3 | X | An Operator moved the report to In Review while the Resident had the edit form open | The Resident saves or withdraws | The action is refused with a message and the current report is shown |
| AC-20.4 | E | A Resident edits a Submitted report | They clear the location or the street or area and save | The edit is refused with a message next to the field; the report keeps its previous values (FR-17, FR-39) |

**US-21 (Should) — See whether my issue was already reported** · FR-22 · SCR-06, SCR-09
*As a Resident, I want to see whether my issue was already reported before I submit, so that I can decide whether a new report is needed.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-21.1 | H | A matching report exists nearby and the new report has coordinates | The Resident presses Submit | Possible Duplicates (SCR-09) shows category, status, street or area and date only; the Resident can still submit |
| AC-21.2 | X | The new report has only a typed location | The Resident presses Submit | No duplicate suggestions are shown |
| AC-21.3 | E | The duplicate check fails or does not answer within 5 seconds | The Resident presses Submit | Submission continues without suggestions; the check never blocks a report (FR-22) |

**US-30 (Should) — Link a duplicate to the original** · FR-55 · SCR-13, SCR-15
*As a Municipal Operator, I want to link a duplicate report to the original, so that the same issue is not handled twice.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-30.1 | H | A report is In Review | The Operator chooses Duplicate and selects an existing report | The status is Duplicate; both reports keep their content and history; the owner sees the linked report's status and category only |
| AC-30.2 | E | The Operator chose Duplicate | No report is selected | The change is refused |
| AC-30.3 | X | A report is In Progress | The Operator opens Update Status | Duplicate is not offered, because it is reachable only from In Review (FR-55) |

**US-22 (Should) — Correct, prioritise and filter** · FR-52 to FR-54 · SCR-12, SCR-13
*As a Municipal Operator, I want to correct a category, set a priority and filter the list, so that I can handle the most important reports first.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-22.1 | H | A report is In Review | The Operator corrects its category | The history records the previous and new category; the owner sees the correction in the history; the category the Resident submitted stays recorded |
| AC-22.2 | H | A report is In Progress | The Operator sets the priority to High | Operators see High; the owner sees no priority |
| AC-22.3 | X | A report is Submitted | The Operator looks for the correction and priority actions | They are not offered, and a request for them is refused |
| AC-22.4 | H | Reports exist in several statuses | The Operator filters by In Review | Only In Review reports are listed |
| AC-22.5 | E | An Operator corrects the category of a report In Review | They choose the category the report already has | The change is refused with a message; no history entry is added |

**US-23 (Should) — Get a description suggestion** · FR-33 · SCR-06
*As a Resident, I want a suggested description that I can edit, so that describing the issue takes less effort.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-23.1 | H | AI suggestions are on, the current AI explanation is accepted and a first photo is selected | The Resident presses Suggest Description | A text of at most 500 characters in the interface language is proposed, labelled as an AI suggestion, and can be edited, accepted or discarded |
| AC-23.2 | E | A request returns no usable text | The result arrives | The description field is unchanged and a message says no suggestion is available |
| AC-23.3 | X | Two requests were made for this report | The Resident looks for the action | It is not offered |
| AC-23.4 | X | AI suggestions are off | The Resident looks for the action | It is not offered |

**US-28 (Should) — See an AI-suggested priority** · FR-73, FR-54 · SCR-13
*As a Municipal Operator, I want the application to suggest how urgent a report is, so that I notice the most urgent reports first, while I still decide the priority.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-28.1 | H | A report was submitted by a Resident with AI suggestions on and the current AI explanation accepted, and its analysis returned High | The Operator opens the report | "AI Suggested priority: High" is shown, separate from the report's own priority, which is still unset |
| AC-28.2 | X | The suggestion is shown | The Operator takes no action | The priority stays unset and the status is unchanged |
| AC-28.3 | E | The analysis fails, times out or returns another value | The Operator opens the report | No suggestion is shown, nothing else changes, and the Operator can set a priority as usual once the report is In Review (FR-54) |
| AC-28.4 | X | A Resident or a Guest requests the report or City Reports, by any means | The data is returned | It contains no AI-suggested priority (FR-60, FR-67) |
| AC-28.5 | X | A report was submitted while its owner had AI suggestions off, or had not accepted the current AI explanation | The report is stored and an Operator opens it | No priority analysis request is made and no suggestion is shown; switching AI suggestions on later does not start one for this report |
| AC-28.6 | X | A Submitted report has a priority suggestion for photo A | The owner replaces photo A with photo B (FR-39), and the result for A arrives afterwards | The suggestion for A is cleared, the late result is discarded, and only a result for photo B can be shown |
| AC-28.7 | X | A report was submitted with AI suggestions on, and its owner then switched them off | The owner replaces the first photo while the report is Submitted (FR-39) | No priority analysis starts, and no suggestion is shown |
| AC-28.8 | X | A report was submitted with AI suggestions on and the AI explanation accepted; before its priority analysis is sent, the explanation wording changes and the owner has not accepted the new version | The data service is about to send the photo | No photo is sent, no suggestion is shown, and no analysis of that photo starts later (FR-73, NFR-V4) |

**US-29 (Should) — Delete my account myself** · FR-75, FR-74 · SCR-04
*As a Resident, I want to delete my account from Settings, so that my personal details are removed without having to ask anyone.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-29.1 | H | A signed-in Resident is in Settings | They choose Delete account, confirm and enter their password | The account is deleted with the effects of FR-74, and Home opens as for a Guest |
| AC-29.2 | E | A signed-in Resident chose Delete account | They enter a wrong password, or cancel | Nothing is deleted; with a wrong password a message next to the field says so |
| AC-29.3 | X | The Resident has a report In Progress | They delete their account | The report stays with Operators as "Deleted account" with its history, and stays in City Reports (FR-74) |

### 9.8 Accessibility

**US-24 — Use the application with assistive settings** · NFR-A1 to NFR-A13 (accessibility is specified only as non-functional requirements; no FR) · all Must-have screens
*As a Resident who uses large text, a screen reader or reduced motion, I want every screen to keep working, so that I can report like anyone else.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-24.1 | H | The device text size is set to 200% | Each Must-have screen is opened | No essential content is clipped or overlapped, and every action can be reached |
| AC-24.2 | H | A screen reader is on | The user moves through a screen | Every control, meaningful icon, status and report photo has a spoken label, in the visual reading order |
| AC-24.3 | H | A screen reader is on | An AI result arrives or a status changes on screen | The change is announced without moving focus |
| AC-24.4 | X | The device asks for reduced motion or reduced transparency | Any screen is shown | Non-essential animation is removed, and translucent surfaces are replaced by solid ones |
| AC-24.5 | X | Colours cannot be distinguished | A status, warning or error is shown | It is identified by text or an icon with a label, not by colour alone |
| AC-24.6 | E | A screen reader is on | A submission fails | The error message is announced, says what happened and how to correct it, and Retry can be reached (NFR-A6, NFR-A8) |

### 9.9 Guest access and City Reports

**US-25 — Look around before creating an account** · FR-65, FR-66, FR-71 · SCR-17, SCR-01, SCR-02, SCR-05
*As a Guest, I want to explore the application before creating an account, so that I can decide whether to report.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-25.1 | H | No one is signed in | The application is opened | Home appears with how reporting works, the six categories, the simulation notice and access to City Reports; no sign-in is requested |
| AC-25.2 | H | A Guest is on Home | They press New Report | Sign In opens and offers Create Account; no report form is shown |
| AC-25.3 | H | A Guest pressed New Report and is on Create Account | They create a Resident account | New Report opens, empty |
| AC-25.4 | X | A Guest pressed New Report | They sign in with an Operator account | Operator Reports opens; New Report is not offered |
| AC-25.5 | X | A Guest | They open My Reports | The screen says that signing in is needed to see their reports and offers Sign In and Create Account |
| AC-25.6 | X | A Guest | They open Settings | Only the language, the privacy contact and Sign In are offered (FR-71) |
| AC-25.7 | E | A Guest's device has no connection | They open the application | Home, the categories and the simulation notice appear; City Reports shows a connection-error state with Retry |

**US-26 — See what has been reported in the city** · FR-67, FR-68, FR-69 · SCR-18, SCR-06
*As a Guest or a Resident, I want to see what others have reported without seeing who they are, so that I know which issues are already reported and how they are being handled.*

| AC | Type | Given | When | Then |
|---|:---:|---|---|---|
| AC-26.1 | H | Reports from several Residents exist | Anyone opens City Reports | Each report shows category, status, submission date, street or area and description, newest first; no photo, exact location or reporter name is shown, and each description appears as its Resident wrote it (FR-67, FR-69) |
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
| AC-27.5 | X | A report is already hidden | The Operator opens it | Only Show in City Reports is offered, and the hiding reason is visible in the history |
| AC-27.6 | X | A Resident typed a telephone number into a public description, despite the request in FR-69 | Anyone opens City Reports, and then an Operator hides the report with a reason | Before hiding, the description is listed as written and no account detail of the Resident is shown; after hiding, the report is no longer listed and its owner sees the reason (FR-67, FR-69, FR-70) |

### 9.10 Main flows

**DG-02 — Process flowchart: creating a report, with decisions and error states**

*What it shows.* The path from opening New Report to a stored report, including the AI
branch and the failures of AI analysis, location and submission. Photo errors (FR-11, FR-12), an
ended sign-in session (FR-72) and leaving with unsaved content (DP-06) are specified in Sections 8
and 9 and are not drawn. *Why it matters.* It shows that no AI, location or
connection failure ends the flow. The order of filling the fields is free; the diagram shows
one typical order.

*Part (a): photo and category.* A failed analysis (time limit reached, service error, an answer
outside the permitted values, or "No Suggestion") follows the *No* branch of "Valid category
within 10 s?".

![DG-02 part (a) — Flowchart: from opening New Report to a set category, with the AI branch, the explanation, the second try and manual selection](diagrams/DG-02a-report-photo-category.svg)

*Part (b): location, checks and submission.* Required items: a photo, the category, the location
and the public street or area (FR-17).

![DG-02 part (b): location, checks and submission, with the missing-item loop and the Retry loop](diagrams/DG-02b-report-location-submit.svg)

**DG-03 — Status diagram: the life of a report**

*What it shows.* The seven statuses and the only allowed changes between them (FR-46, FR-49).
*Why it matters.* Any change not drawn here is refused. Withdrawn and Duplicate are reached
only when the Should-have features FR-40 and FR-55 are built; their changes are drawn dashed.
A thick outline marks a final status, which never changes again (FR-49).

![DG-03 — Status diagram: the seven statuses of a report; solid arrows are Must-have changes, dashed arrows Should-have changes, thick outlines final statuses](diagrams/DG-03-status.svg)

## 10. Screens and User Experience

### 10.1 Screen list

Screens SCR-01 to SCR-08, SCR-10 to SCR-14, SCR-17 and SCR-18 are needed for the MVP. Parts marked
*(Should)* or *(Could)* appear only when that feature is built.

| Screen | Purpose | Available actions | Goes to | Wireframe |
|---|---|---|---|---|
| **SCR-01 Sign In** | Sign in with email address and password; choose the language | Sign in · switch language · open Create Account · open Reset Password · go back | SCR-06 (a Resident who came from New Report), otherwise SCR-05 · SCR-12 (Operator) · SCR-02 · SCR-03 · SCR-17 | WF-01 |
| **SCR-02 Create Account** | Register a Resident account; shows the simulation notice (FR-71) | Enter display name, email address, password · create · go back | SCR-06 or SCR-05 · SCR-01 | WF-12 |
| **SCR-03 Reset Password** | Request a password reset | Enter email address · send · go back | SCR-01 | WF-13 |
| **SCR-04 Settings** | Personal settings | Change language (everyone) · change display name, switch AI suggestions on or off (Resident only) · Delete account *(Should, Resident)* · privacy contact · sign out · Sign In (Guest) | SCR-17 after signing out · SCR-01 | WF-14 |
| **SCR-05 My Reports** | A Resident's own reports with status and "Updated" markers; for a Guest, a prompt to sign in | Open a report · New Report · Refresh · Sign In or Create Account (Guest) | SCR-11 · SCR-06 · SCR-01 · SCR-02 | WF-02 |
| **SCR-06 New Report** | One scrolling form for a report; also used to edit a report *(Should)* | Add, remove or replace photos · accept a suggestion or choose a category · Try again · set location · write description · Suggest Description *(Should)* · Submit · leave | SCR-07 · SCR-08 · SCR-09 *(Should)* · SCR-10 · SCR-05 | WF-03<br>WF-04<br>WF-09 |
| **SCR-07 AI Explanation** | Explain AI analysis before first use | Accept · Decline | SCR-06 | WF-15 |
| **SCR-08 Set Location** | Type the location; adjust a pin on a map *(Should)* | Enter text · confirm · cancel | SCR-06 | WF-16 |
| **SCR-09 Possible Duplicates** *(Should)* | Show nearby similar reports before submitting | Submit anyway · go back | SCR-10 · SCR-06 | — |
| **SCR-10 Report Submitted** | Confirm that the report was stored | View the report · Done | SCR-11 · SCR-05 | WF-17 |
| **SCR-11 Report Detail** | One report: photos, details, status, history | View photos · read history · Edit *(Should)* · Withdraw *(Should)* · go back | SCR-06 for editing · SCR-05 | WF-05 |
| **SCR-12 Operator Reports** | Operator home: all reports in one list | Open a report · Refresh · filter *(Should)* · open City Reports · open Settings · open Summary *(Could)* | SCR-13 · SCR-18 · SCR-04 · SCR-16 | WF-06 |
| **SCR-13 Operator Report Detail** | One report as an Operator sees it | View photos and history · Update status · hide from or show in City Reports, with a reason · correct category, set priority, see an AI-suggested priority, link duplicate *(Should)* · go back | SCR-14 · SCR-15 *(Should)* · SCR-12 | WF-07 |
| **SCR-14 Update Status** | Choose the next status, add a note, give a rejection reason | Choose status · write note · write reason · Save · Cancel | SCR-13 | WF-08 |
| **SCR-15 Link Duplicate** *(Should)* | Choose the report that this one duplicates | Select a report · confirm · cancel | SCR-13 | — |
| **SCR-16 Operator Summary** *(Could)* | Counts of reports by status and category | View | SCR-12 | — |
| **SCR-17 Home** | The first screen for everyone not signed in as an Operator: how reporting works, the six categories, the simulation notice (FR-71) | Open City Reports · New Report · Sign In · switch language | SCR-18 · SCR-06 or SCR-01 · SCR-01 | WF-10 |
| **SCR-18 City Reports** | Public list of all reports, limited summary only (FR-67) | Refresh · switch to the map *(Should, FR-76)* · another tab (Guest, Resident) or go back (Operator) | SCR-17 or another tab · SCR-12 | WF-11 |

**Navigation.** A bar at the bottom of the screen follows the account's role. Guest and
Resident: Home, City Reports, a prominent New Report action, My Reports, Settings. Municipal
Operator: Operator Reports, City Reports, Settings. Hiding a screen is never the only protection: every action is also checked where
the data is held (FR-60).

**States every list and detail screen has.** Loading (a progress indication), empty (FR-34,
FR-43, FR-67), connection error with Retry (NFR-C1), and content.

**Layout rules.** Right-to-left behaviour follows FR-62 to FR-64; accessibility follows
NFR-A1 to NFR-A13. The screens are designed for phones in portrait orientation (DP-11);
landscape and tablet layouts are outside this version (Section 12, NFR-U5).

**DG-04 — User flow diagram: movement between screens**

*What it shows.* How a person moves between the screens of Section 10.1, starting at Home
without an account.
Dashed arrows lead to Should-have or Could-have screens. *Why it matters.* It checks that
every screen can be reached and left, and that Residents and Operators share only City Reports and
Settings after Sign In.

*Part (a): Guest and Resident: entering and signing in.* After signing in, a Resident returns to
the screen they came from (New Report or My Reports); an Operator continues in part (c).

![DG-04 part (a) — User flow: Home, City Reports, Settings, My Reports, Sign In, Reset Password, Create Account and New Report, with every entry and exit](diagrams/DG-04a-user-flow-entry.svg)

*Part (b): Resident: reporting and following a report.*

![DG-04 part (b): Resident screens for reporting and following a report; dashed arrows and outlines are Should-have](diagrams/DG-04b-user-flow-resident.svg)

*Part (c): Municipal Operator.* Hiding or showing a report in City Reports is an action on
SCR-13 and does not open another screen.

![DG-04 part (c): Municipal Operator screens; dashed arrows and outlines are Should-have or Could-have](diagrams/DG-04c-user-flow-operator.svg)

### 10.2 Wireframes

Seventeen low-fidelity sketches cover every Must-have screen: WF-03, WF-04 and WF-09 show New
Report in three states, so the 15 Must-have screens need 17 sketches. They show only what is on
each screen and where: no colours, no visual style. Dashed outlines mark Should-have elements, and also message areas and empty photo slots,
which are Must-have but appear only when needed.
Small italic text is an annotation for the reader, not interface text. Names, categories,
statuses and screen identifiers match the rest of this document. Sample report content and
dates are illustrative. The sketches are not drawn to scale: in the application every control
is at least 48 by 48 logical pixels (NFR-A3), whatever its size in a sketch. The last column of
the screen list (Section 10.1) names the sketch of each screen.

Should-have and Could-have screens (SCR-09, SCR-15, SCR-16) have no sketch yet; they are drawn
when the feature is scheduled.

**WF-01 — Sign In (SCR-01).** Opened from Home, from New Report when no one is signed in, and
from Settings. The language can be switched before signing in (FR-07); errors appear in a
dedicated message area (FR-02).

![WF-01: wireframe of SCR-01 Sign In](wireframes/WF-01-sign-in.svg)

**WF-02 — My Reports (SCR-05).** A Resident's own reports with status, the "Updated" marker
and its count (FR-34, FR-36), and the prominent New Report action. The bottom bar is the Guest
and Resident navigation.

![WF-02: wireframe of SCR-05 My Reports](wireframes/WF-02-my-reports.svg)

**WF-03 — New Report with an AI suggestion (SCR-06).** The single scrolling form: photos, the
labelled AI suggestion with Accept and Choose another (FR-25, FR-26), detected location, the
public street or area filled in from the position (FR-68), optional description with its
counter, the notice of what becomes public (FR-69), Submit.

![WF-03: wireframe of SCR-06 New Report with an AI suggestion](wireframes/WF-03-new-report-ai-suggestion.svg)

**WF-04 — New Report when AI is unavailable (SCR-06).** The same form after an analysis
produced no category and no position was found: manual category selection, Try again within
the two-analysis limit (FR-28, FR-29), manual location entry (FR-15) and the public street or
area entered by the Resident (FR-68). Submission is not blocked.

![WF-04: wireframe of SCR-06 New Report when AI is unavailable](wireframes/WF-04-new-report-ai-unavailable.svg)

**WF-05 — Report Detail, Resident (SCR-11).** One report with its current status and the full
history, each entry with date and time and any note (FR-35). Edit and Withdraw (Should) appear
only while the status is Submitted, so they are not shown on this In Progress report.

![WF-05: wireframe of SCR-11 Report Detail](wireframes/WF-05-report-detail.svg)

**WF-06 — Operator Reports (SCR-12).** One list with the reports of all residents (FR-43).
Filters are Should-have. Opening a report changes nothing (FR-45).

![WF-06: wireframe of SCR-12 Operator Reports](wireframes/WF-06-operator-reports.svg)

**WF-07 — Operator Report Detail (SCR-13).** What an Operator sees (FR-44): the "AI Suggested"
mark, the reporter's display name only, the location, whether the report is public, the
history, the AI-suggested priority (Should-have, dashed, FR-73), Update status, and Hide from
City Reports with its reason (FR-70).

![WF-07: wireframe of SCR-13 Operator Report Detail](wireframes/WF-07-operator-report-detail.svg)

**WF-08 — Update Status (SCR-14).** Only the allowed next statuses are offered (FR-46); a
note is optional (FR-47); a reason is required for Rejected (FR-48).

![WF-08: wireframe of SCR-14 Update Status](wireframes/WF-08-update-status.svg)

**WF-09 — New Report in Arabic, right-to-left (SCR-06).** The form of WF-03 mirrored: order,
alignment and the back indicator are reversed, while photos are not mirrored (FR-62). The
Arabic wording was checked by the team on 24 November 2026; the last sentence of the public
notice (the description is published as written) was added on 26 November.

![WF-09: wireframe of SCR-06 New Report in Arabic, right-to-left](wireframes/WF-09-new-report-arabic-rtl.svg)

**WF-10 — Home (SCR-17).** The screen the application opens on, without an account (FR-65):
the language switch (FR-07), the simulation notice (FR-71), how reporting works, the six
categories and City Reports. New Report asks a Guest to sign in or create an account (FR-66).

![WF-10: wireframe of SCR-17 Home for a Guest](wireframes/WF-10-home-guest.svg)

**WF-11 — City Reports (SCR-18).** The public list (FR-67): category, status, submission date,
street or area and description only. No photos, exact locations or reporter names; descriptions
appear as written (FR-69). The dashed Map
action is Should-have (FR-76). Street and neighbourhood names are illustrative.

![WF-11: wireframe of SCR-18 City Reports](wireframes/WF-11-city-reports.svg)

**WF-12 — Create Account (SCR-02).** Display name, email address and password with their
limits (FR-01), a message next to the field to correct, and the notice required by FR-71: a
course project with a simulated municipality, which personal data is kept and why, for how long
(DP-12), and where to send privacy and deletion requests. Registration always creates a
Resident account (FR-05).

![WF-12: wireframe of SCR-02 Create Account](wireframes/WF-12-create-account.svg)

**WF-13 — Reset Password (SCR-03).** One email address field and a message area; the same
confirmation whether or not the address is registered (DP-04); the new password is set
through the message sent to that address (FR-04).

![WF-13: wireframe of SCR-03 Reset Password](wireframes/WF-13-reset-password.svg)

**WF-14 — Settings (SCR-04), Resident view.** Language (FR-07), display name (FR-06), the AI
suggestions switch (FR-08), Sign out (FR-03), dashed Delete account (Should, FR-75) and the
contact for privacy and deletion requests (FR-71, FR-74), above the Guest and Resident
navigation bar. Settings is a tab, so it has no back control. A Guest sees only the language,
the privacy contact and Sign In.

![WF-14: wireframe of SCR-04 Settings](wireframes/WF-14-settings.svg)

**WF-15 — AI Explanation (SCR-07).** Shown before the first AI analysis: what is sent (the
first photo, without its embedded metadata), what is not sent, and that the result is a
suggestion, with Accept and Decline (FR-23, FR-31).

![WF-15: wireframe of SCR-07 AI Explanation](wireframes/WF-15-ai-explanation.svg)

**WF-16 — Set Location (SCR-08).** Guidance to enter a street, an address, a landmark or a
named public place; empty text is refused (FR-15). The map with a movable pin is Should-have
(FR-21, dashed).

![WF-16: wireframe of SCR-08 Set Location](wireframes/WF-16-set-location.svg)

**WF-17 — Report Submitted (SCR-10).** The confirmation after the report is stored with the
status Submitted and its first history entry (FR-18), with View report and Done.

![WF-17: wireframe of SCR-10 Report Submitted](wireframes/WF-17-report-submitted.svg)

### 10.3 High-fidelity mockups

The seventeen mockups MK-01 to MK-17 show how the screens of Section 10.2 are intended to look.
Mockup MK-NN redraws wireframe WF-NN with the same screen text, controls and order, and adds
colour, type, icons and depth in a Liquid Glass style: a lavender background, a purple primary
action, opaque white cards and fields, and a translucent header and bottom bar. The style was
taken from a concept image the team made with ChatGPT (Appendix B, use of AI tools).

- **The wireframes remain the requirement.** The mockups illustrate the visual direction; if a
  mockup and the text or a wireframe ever differ, the text and the wireframe apply.
- **Where the concept image conflicted with this document, the mockups follow this document.**
  Cards and fields behind text are opaque, because only navigation bars, sheets and the New
  Report action may be translucent (NFR-U4). The AI suggestion shows no confidence value (FR-25).
  Each screen keeps the bottom bar of its wireframe, and statuses use the seven names of DG-03.
- **Accessibility was checked by script.** All text reaches a contrast of 4.5:1 (3:1 for large
  text) against the colour actually behind it; control outlines, meaningful icons and state
  indicators reach 3:1; every control has a touch area of at least 48 by 48 logical pixels
  (NFR-A3); every status chip has a text label and an icon, not colour alone. MK-09 is
  right-to-left, with the photos not mirrored (FR-62).
- **Illustrative content.** Sample reports, dates and street names are the wireframes'
  illustrative data. Should-have elements keep the dashed outline of the wireframes and carry a
  "Should" tag.

The mockup files and a gallery that shows each mockup beside its wireframe are in the team's
repository (`docs/design/mockups/`).

![MK-01: mockup of SCR-01 Sign In (WF-01)](../design/mockups/MK-01-sign-in.svg)
![MK-02: mockup of SCR-05 My Reports (WF-02)](../design/mockups/MK-02-my-reports.svg)
![MK-03: mockup of SCR-06 New Report with an AI suggestion (WF-03)](../design/mockups/MK-03-new-report-ai-suggestion.svg)
![MK-04: mockup of SCR-06 New Report when AI is unavailable (WF-04)](../design/mockups/MK-04-new-report-ai-unavailable.svg)
![MK-05: mockup of SCR-11 Report Detail (WF-05)](../design/mockups/MK-05-report-detail.svg)
![MK-06: mockup of SCR-12 Operator Reports (WF-06)](../design/mockups/MK-06-operator-reports.svg)
![MK-07: mockup of SCR-13 Operator Report Detail (WF-07)](../design/mockups/MK-07-operator-report-detail.svg)
![MK-08: mockup of SCR-14 Update Status (WF-08)](../design/mockups/MK-08-update-status.svg)
![MK-09: mockup of SCR-06 New Report in Arabic, right-to-left (WF-09)](../design/mockups/MK-09-new-report-arabic-rtl.svg)
![MK-10: mockup of SCR-17 Home for a Guest (WF-10)](../design/mockups/MK-10-home-guest.svg)
![MK-11: mockup of SCR-18 City Reports (WF-11)](../design/mockups/MK-11-city-reports.svg)
![MK-12: mockup of SCR-02 Create Account (WF-12)](../design/mockups/MK-12-create-account.svg)
![MK-13: mockup of SCR-03 Reset Password (WF-13)](../design/mockups/MK-13-reset-password.svg)
![MK-14: mockup of SCR-04 Settings (WF-14)](../design/mockups/MK-14-settings.svg)
![MK-15: mockup of SCR-07 AI Explanation (WF-15)](../design/mockups/MK-15-ai-explanation.svg)
![MK-16: mockup of SCR-08 Set Location (WF-16)](../design/mockups/MK-16-set-location.svg)
![MK-17: mockup of SCR-10 Report Submitted (WF-17)](../design/mockups/MK-17-report-submitted.svg)

## 11. Data and External Interfaces

This section describes data and interfaces logically. Section 11.3 lists candidate services
that are under evaluation; none has been chosen (Section 15, OQ-04 and OQ-05).

### 11.1 What the application stores

| Data | Why it is stored | Who can see it |
|---|---|---|
| Account credentials (email address, password in protected form) | Sign-in and password reset | Held by the account service; never shown to other users; the password is never stored in the profile |
| User Profile: role, display name, preferred language, AI suggestions on or off, which version of the AI explanation was accepted, the last sign-in time (for the 24-month rule), and when the account was deleted (FR-74) | Role-based access, personal settings, FR-23 | The user; Operators see a reporter's display name only |
| Report: category, the category as submitted, optional description, location text, coordinates when available, location source, public street or area, status, whether it is hidden from City Reports, AI-suggested category with its time and outcome, whether a priority analysis is allowed, the AI-suggested priority with its time and the Operator's priority *(Should)*, the duplicate link *(Should)*, when the owner last viewed it, dates and times | The report itself, its follow-up and City Reports | The owner and Operators, except the two priorities, which only Operators see (FR-54, FR-73). Everyone sees only category, status, submission date, street or area and description, in City Reports (FR-67) |
| Report Photo: one to three photos per report, without embedded metadata | Evidence of the issue | The owner and Operators; never public |
| Report History Entry: actor, action, previous and new values, note or reason, date and time | Visible follow-up and traceability (FR-58) | The owner and Operators |
| On the device: the sign-in session and the selected language | Staying signed in; language before sign-in | The device user only |

**Retention (DP-12, confirmed 24 November 2026).** Reports, their photos and their history are
kept for 12 months after the report reaches a final status, and are then deleted or reduced to
counts that identify no one. A report that never reaches a final status is deleted with all
demonstration data at the end of the course. An account is deleted after 24 months without sign-in, or when
its owner asks; what is deleted and what is kept is defined in FR-74 (DP-14), and self-service
deletion is Should-have (FR-75). The AI-suggested category and priority are kept with their
report. All demonstration data and all accounts are deleted at the end of the course. These
periods are the team's decision, chosen to keep what is needed for follow-up and no more; they
are not a legal opinion (NFR-V9).

### 11.2 Main entities and relationships

- **User Profile** — one per account. Role is Resident or Municipal Operator. When an account
  is deleted, the profile stays only as an anonymous marker, so that its reports and history
  keep a valid owner and actor (FR-74).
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

![DG-05 — Entity relationship diagram: USER_PROFILE, REPORT, REPORT_PHOTO and REPORT_HISTORY_ENTRY with their attributes and cardinalities](diagrams/DG-05-erd.svg)

**Notes on attributes.** `role` is Resident or Municipal Operator; `preferredLanguage` is
English, Arabic or Hebrew; `aiExplanationVersion` is the version of the AI explanation the user
accepted, empty if none (FR-23); `lastSignInAt` drives the 24-month rule and `deletedAt` is set when
the account is deleted, and the name and email address are then removed (FR-74). `category` is one of the six categories and `status` one
of the seven statuses; `submittedCategory` is the category at submission and is never changed by
an Operator correction (FR-32, FR-53). `description` is optional, up to 500 characters.
`locationText` is filled when the location is typed; `latitude` and `longitude` when available;
`locationSource` is automatic, typed, or both (FR-15). `publicArea` is the street or area shown in City Reports;
`hiddenFromPublic` is set by an Operator. `aiSuggestedCategory` and `aiSuggestedAt` are filled
when a suggestion arrives; `aiSuggestionOutcome` (accepted, changed or none) and `aiOutcomeAt`
when the Resident accepts it or chooses another category; all four are cleared with the
suggestion when the first photo is replaced (FR-30, FR-32). `aiPriorityAllowed` is fixed at
submission; the owner's consent is checked again when the photo is sent (FR-73). `aiSuggestedPriority` (with its time `aiPriorityAt`), `priority` and
`duplicateOfReportId` are Should-have; the priorities are for Operators only. `ownerLastViewedAt` drives the Updated marker. In
`REPORT_PHOTO`, `position` is 1 to 3 and `storedPhotoReference` is private. In
`REPORT_HISTORY_ENTRY`, `noteOrReason` is up to 500 characters.

### 11.3 External services and interfaces

| ID | Interface | What it provides | Needed for | If it is unavailable |
|---|---|---|---|---|
| EXT-1 | Account service | Registration, sign-in, sessions, password reset, account deletion | FR-01 to FR-05, FR-74 | Sign-in fails with a message and Retry (AC-02.4) |
| EXT-2 | Email delivery | Delivers the password-reset message | FR-04 | The reset message does not arrive; the user can request it again |
| EXT-3 | Data service | Stores profiles, reports and history; enforces role and ownership on every request and returns only the public fields to City Reports (FR-60, FR-67); saves a status change and its history entry together (FR-58); starts the priority analysis after a report is stored *(Should, FR-73)* | Most requirements | Connection-error state with Retry (NFR-C1); nothing is shown as current |
| EXT-4 | Private photo storage | Stores report photos; serves them only to the owner and to Operators | FR-10, FR-35, FR-44 | Submission fails and is retried without creating a second report (FR-19, FR-20) |
| EXT-5 | AI relay (server-side) | The only path to the AI service. It runs three tasks, each with its own caller, permitted output and limit (table below). For every task it checks who is asking, accepts only the report's first photo with its metadata removed (FR-31), sends a fixed instruction for that task, enforces the 10-second limit and the daily limit per account (NFR-S9), and discards any answer outside the task's permitted output (NFR-S4). Holds the AI service's access key, which is never in the application | FR-23 to FR-33, FR-73 | Treated as "no suggestion" (FR-29, FR-33, FR-73) |
| EXT-6 | External AI vision service | Analyses one photo and answers the task the relay sends | FR-24, FR-25, FR-33, FR-73 | Treated as "no suggestion" (FR-29) |
| EXT-7 | Device services | Camera, photo library, position, language and accessibility settings | Section 12 | Section 12 |
| EXT-8 | Map service *(Should)* | A map for adjusting the position, and for the City Reports map | FR-21, FR-76 | Manual entry remains (FR-15); the City Reports list remains |
| EXT-9 | Notification service *(Could)* | Delivers status-change notifications | FR-41 | In-app markers remain (FR-36) |
| EXT-10 | Address lookup (geocoding) | Returns the street name for a position (reverse lookup), so that the public street or area can be filled in; for the City Reports map, the position of the centre of a street or area from its name (forward lookup, *Should*). It receives only coordinates or a street or area name, never account data, photos or descriptions | FR-68, FR-76 | The Resident enters the street or area (FR-68); a report is never blocked |

**The three AI relay tasks (EXT-5).**

| Task | Who starts it | Permitted output | Limit per report |
|---|---|---|---|
| Category (Must, FR-24 to FR-30) | The signed-in Resident who is creating the report, with AI suggestions on and the current explanation accepted | One of the six categories, or "No Suggestion" | Two analyses (FR-28) |
| Description *(Should, FR-33)* | The signed-in Resident who is creating the report, on request, with AI suggestions on and the current explanation accepted | Plain text of 1 to 500 characters in the requested interface language | Two requests |
| Priority *(Should, FR-73)* | The data service, after the report is stored, only when the report's `aiPriorityAllowed` is true and, when the photo is sent, its owner still has AI suggestions on and has accepted the AI explanation in force | Low, Medium or High | One per first photo |

The AI service must be replaceable without changing the reporting flow.

**Candidate services (under evaluation; none is chosen).** The candidates below are the
options the team will compare; listing a name is not a decision and not an endorsement. The
choice is recorded in the project's architecture document before stage I-1 (Section 15.1).

| Interface | Candidates | Compared on | Decision |
|---|---|---|---|
| EXT-1 to EXT-4: accounts, data, photo storage | Firebase; Supabase | Cost and free-tier limits; enforcement of role and ownership on every request (FR-60); data location; ease of use in Flutter | OQ-04, before stage I-1 |
| EXT-5, EXT-6: AI relay and vision service | The relay is the team's own thin server-side function; vision models from Google (Gemini), OpenAI and Anthropic (Claude) | Result on the Section 11.5 evaluation set; published data terms (NFR-V5); price; response time (NFR-P6) | OQ-05, OQ-06, before stage I-1 |
| EXT-8: map | Google Maps; an OpenStreetMap-based map | Cost; accessibility of the pin without dragging (NFR-A11) | OQ-16, only if FR-21 or FR-76 is built |
| EXT-9: notifications | Firebase Cloud Messaging; Apple Push Notification service | Platform support; permission handling (Section 12) | Only if FR-41 is built |
| EXT-10: address lookup | Google Geocoding API; Nominatim (OpenStreetMap); Mapbox Geocoding | Quality of Hebrew and Arabic street names; cost and limits; terms for storing the result; privacy of the position sent | OQ-04, before stage I-3 |

### 11.4 The AI component

| Question | Answer |
|---|---|
| **What does it receive?** | One photo: the first photo of the report, with embedded metadata (including any location data) removed. Nothing else: no name, email address, telephone number, account identifier, location or description (FR-31). The photo itself may still show identifying details such as faces or number plates; whether further redaction is needed is open (OQ-09). |
| **What does it return?** | For the category task, exactly one of seven values: one of the six categories, or "No Suggestion". No confidence value is shown to anyone (FR-25). The Should-have description and priority tasks have their own permitted outputs (Section 11.3, EXT-5). |
| **How is the result used?** | It is shown to the Resident as an "AI Suggestion". The Resident accepts it or chooses another category (FR-26). It never submits a report. |
| **What happens when it is wrong?** | The Resident chooses the right category instead; the report records that the suggestion was changed (FR-32). An Operator can later correct a category *(Should, FR-53)*. The share of wrong suggestions is measured as described in Section 11.5. |
| **What happens when it is unavailable, slow or returns something else?** | After at most 10 seconds the analysis ends. The application says that no suggestion is available, leaves the form and photos unchanged, and the Resident selects a category and submits (FR-29). One more analysis may be requested, up to two per report (FR-28). |
| **What control does the user have?** | An explanation with Accept and Decline before first use, shown again when its wording changes (FR-23), and a switch in Settings (FR-08). With AI off, no photo of the Resident's reports is sent for any AI task, and the application works fully with manual selection. |
| **What is treated as untrusted?** | Every answer from the AI service. Anything outside the permitted output of its task is discarded (NFR-S4). |

The optional description suggestion *(Should, FR-33)* follows the same rules: first photo
only, on request only, labelled, editable, never required.

The optional priority suggestion *(Should, FR-73)* also uses the first photo only, with its
metadata removed, and runs only for reports whose owner had AI suggestions on and had accepted
the current explanation at submission, and who, when the photo is sent, still has AI suggestions on and has
accepted the explanation in force. It returns exactly Low, Medium, High or nothing, is
shown only to Operators and is never a decision: the Operator sets the priority (FR-54). No
accuracy target is set for it in this version; how it would be evaluated is OQ-26.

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

**Platforms and minimum versions.** Android and iOS, from one shared application. iOS 15.0 is
the minimum, as set in the project's current configuration. On Android the minimum is the one
set by the Flutter version the project uses; its number is recorded when implementation starts
(OQ-07). Either minimum changes only for an approved technical reason.

**Screen sizes and orientation (DP-11, confirmed).** The application is for phones only.
Portrait is the only supported orientation: the application does not rotate on either
platform. Screens are designed and tested at portrait widths from 320 to 430 logical pixels.
Tablet and landscape layouts are outside this version and are not evaluated. Every Must-have
screen must work across those widths without horizontal scrolling and at 200% text size
(NFR-A4, NFR-U5).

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
download and 2 Mbps upload**, with photos of about 1 MB each as stored (NFR-P7) unless a
requirement says otherwise. For each measurement the device or emulator, operating system,
application build, network conditions, amount of data and photo sizes are recorded;
measurements are repeated, and successful responses are reported separately from timeouts
and failures.

### 13.1 Performance

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-P1 | Within 3 seconds of signing in, My Reports shows the account's reports and any of them can be opened, for an account with 20 reports | Timed runs on the reference network | Provisional |
| NFR-P2 | Submitting a report with one photo completes within 10 seconds, from pressing Submit to the confirmation (any AI wait excluded) | Timed runs | Provisional |
| NFR-P3 | Submitting a report with three photos completes within 20 seconds; with three photos at the maximum size of NFR-P7 (2 MB each), within 40 seconds | Timed runs | Provisional |
| NFR-P4 | Every press shows visible feedback within 300 milliseconds | Timed runs and screen recording | Provisional |
| NFR-P5 | The latest status is visible within 5 seconds of opening or refreshing My Reports | Timed runs after an Operator change | Provisional |
| NFR-P6 | An AI analysis ends within 10 seconds, with or without a result | Test with a delayed AI answer | Approved |
| NFR-P7 | A stored photo is at most 1,600 pixels on its longest side and at most 2 MB, in one standard photo format | Inspection of stored photos; the values are confirmed with representative photos first (OQ-11) | Provisional |
| NFR-P8 | City Reports and Operator Reports show their first 20 reports within 3 seconds of opening, and load the next 20 when the end of the list is reached, for a list of 500 reports | Timed runs with seeded data | Provisional |

### 13.2 Reliability

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-R1 | No crash in five consecutive runs of the scripted end-to-end scenario on each platform | Scripted runs on the emulator and the simulator | Provisional |
| NFR-R2 | A status change and its history entry are saved together or not at all | Test with a forced failure between the two (AC-16.5) | Approved |
| NFR-R3 | A repeated or retried submission creates exactly one report | AC-13.2 and AC-13.3 | Approved |
| NFR-R4 | A request that receives no response for 15 seconds ends with an error and Retry. A photo upload is not stopped only because 15 seconds have passed: it ends with an error and Retry after 30 seconds without progress or 120 seconds in total (*provisional*, OQ-13) | Test with a blocked and a throttled connection | Provisional |
| NFR-R5 | With the AI service switched off in a test, 100% of scripted report submissions still succeed | Scripted runs | Approved |

**Availability and backup.** No uptime, recovery-time or backup target is set. The demonstration
runs on free-tier or local services with sample data, and nobody depends on it; a real
deployment would need such targets and would define them with the municipality.

### 13.3 Weak or no internet connection

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-C1 | Without a connection, every screen that needs stored data shows a connection-error state with Retry, and never presents data as current | AC-14.5, AC-15.6 with the connection off | Approved |
| NFR-C2 | A submission that fails keeps the entered data and photos while the application stays open, and can be retried without creating a second report; the only exception is an ended sign-in session (FR-72) | AC-13.1 to AC-13.4, AC-13.7, AC-02.6 | Approved |
| NFR-C3 | On a connection slower than the reference network the time targets NFR-P1 to NFR-P5 do not apply, but NFR-P6, NFR-R4, NFR-C1 and NFR-C2 still hold | One scripted run on a slowed connection; the settings used are recorded with the result | Approved (26 November 2026) |
| NFR-C4 | This version has no offline reporting: a report is sent only while connected, and a form that was not submitted is lost if the application is closed. The Resident is warned before leaving such a form (DP-06) | AC-13.5 | Approved; warning confirmed (DP-06) |
| NFR-C5 | Without a connection, AI analysis is treated as "no suggestion" and manual reporting continues | AC-11.5 | Approved |

### 13.4 Information security

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-S1 | 100% of the forbidden requests in AC-19.1 to AC-19.7, AC-27.4 and AC-28.4 are refused where the data is held, not only hidden in the interface | Automated authorisation tests that send the requests directly | Approved |
| NFR-S2 | No user can change their own role; Operator accounts exist only when the team provides them | AC-19.3; review of the registration flow | Approved |
| NFR-S3 | The access key of the AI service is not present in the application package or in any data sent to the device | Inspection of the built package and of network traffic | Approved |
| NFR-S4 | 100% of AI answers outside the permitted output of their task (EXT-5) are discarded before they are stored or shown | Test with invalid answers for each task (AC-11.3, AC-23.2, AC-28.3) | Approved |
| NFR-S5 | A report photo is served only to its owner and to Operators; it has no public address | AC-19.5 | Approved |
| NFR-S6 | The AI relay accepts category and description requests only from signed-in Residents, and priority requests only from the data service, and enforces the per-report limits of EXT-5 itself: two category analyses and two description requests for each report being created (identified before it is submitted), and one priority analysis per first photo. A request beyond a limit is refused even if the application asks | Direct requests to the relay | Approved; mechanism TBD (OQ-24) |
| NFR-S7 | All data exchanged between the application and its services is protected in transit | Inspection of network traffic | Approved (DP-08) |
| NFR-S8 | Every value received is checked where the data is held, not only in the application: one to three photos within the NFR-P7 limits, a category from the six, a location and a street or area that are not empty, a description and notes of at most 500 characters, a rejection or hiding reason, and only the allowed status changes | Automated tests that send invalid values directly | Approved |
| NFR-S9 | The AI relay accepts at most 20 analyses per account per day, across all tasks, counting a priority analysis against the report's owner (*provisional*; confirmed against the chosen service's limits, OQ-24); requests beyond the limit are treated as "no suggestion" | Direct requests beyond the limit are refused | Provisional |

### 13.5 Privacy

| ID | Requirement | How it is verified | Status |
|---|---|---|---|
| NFR-V1 | Embedded metadata, including location data, is absent from 100% of stored photos and of photos sent for AI analysis | Test with sample photos that contain location metadata | Approved |
| NFR-V2 | An AI request contains the first photo and nothing that identifies the Resident | AC-09.6 | Approved |
| NFR-V3 | No screen and no data returned to an Operator account contains a Resident's email address or any other account detail except the display name. Text and photos that a Resident adds to a report are shown as provided; the application does not inspect them (FR-69, RISK-11) | AC-15.2; inspection of returned data | Approved |
| NFR-V4 | No photo is sent for any AI task unless its owner has AI suggestions on and has accepted the current AI explanation; with AI suggestions off, zero AI requests are made for that Resident's reports, including after submission (FR-73) | AC-09.3, AC-09.4, AC-28.5 and AC-28.8 with request counting | Approved |
| NFR-V5 | The AI service is used only on terms under which submitted photos are not used to train models; this is checked against the service's published terms for the tier actually used | Written check of the terms before the service is chosen (OQ-05) | Approved |
| NFR-V6 | The device keeps only the sign-in session and the selected language; no report is saved on the device for later sending in this version | Inspection of device storage after use | Approved |
| NFR-V7 | Reports, photos and history are deleted or made anonymous 12 months after a final status; an account after 24 months without sign-in or when its owner asks, with the effects of FR-74; all demonstration data at the end of the course (DP-12, Section 11.1) | A test with shortened periods that checks what is deleted and what is kept (AC-01.7, AC-01.8) | Approved (DP-12) |
| NFR-V8 | 100% of the data returned for City Reports, and of any data returned to a request without an account, contains only the public fields of FR-67 | AC-19.8; inspection of returned data | Approved |
| NFR-V9 | The handling of personal data (email address, display name, photos, positions, reports) is designed to follow Israel's Protection of Privacy Law, 5741-1981, as amended by Amendment No. 13 (in force since 14 August 2025) [S25]: only the data needed for reporting is collected, users are told what is collected and why, and a privacy review is done before any real deployment. This is a design goal and not legal advice; a real deployment's legal duties belong to its operator and are outside this course project | Written check of NFR-V1 to NFR-V8 and of the Create Account and AI explanation texts before the final demonstration | Approved |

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
| NFR-U5 | Every Must-have screen is usable in portrait at widths from 320 to 430 logical pixels, without horizontal scrolling, in each of the three languages; the application does not rotate (DP-11) | Screen review at 320 and 430 pixels width on the emulator and the simulator | Approved (DP-11) |
| NFR-U6 | At least 4 of 5 test users submit a report without help (G-7) | The usability session of Section 6 | Provisional |
| NFR-U7 | The mean SUS score of the same five test users is at least 68 (G-8) | The usability session of Section 6 | Provisional |
| NFR-L1 | 100% of interface texts on Must-have screens exist in English, Arabic and Hebrew (G-4) | Check of the translation files; screen review by both team members | Approved |
| NFR-Q1 | Automated tests cover at least 80% of the testable business-logic code; the tool and the calculation are fixed at implementation planning | Coverage report | Provisional |
| NFR-Q2 | Tests exist at five levels: logic, screens (three languages, both directions, 200% text), end-to-end on both platforms, authorisation, and privacy | Test report | Approved |

## 14. Assumptions, Constraints, Dependencies and Risks

### 14.1 Constraints

| Kind | Constraint |
|---|---|
| Time | The PRD is due at 00:00 on 28 November 2026. The dates of the final project and its demonstration are not known (OQ-21), so later work is planned by stage and by week counted from the start of implementation (13 weeks, Section 15.1). |
| Team | Two students: Fdl leads the Resident side, Saeed the Municipal Operator side; both share testing and translations (Section 1). |
| Knowledge and access | No access to a real municipality, its staff or its systems. No interviews or surveys (Section 3.2). |
| Budget | No budget for paid services has been approved. "Not decided" means neither zero nor unlimited. No paid service is set up without the team's explicit approval, and the product is not described as free to run until the services and their limits are confirmed. |
| Technology | The assignment states that development is in Flutter with Dart [S1]. Whether the course restricts other technology choices is not known (OQ-22). |
| Testing equipment | Only the Android emulator and the iOS simulator are confirmed (OQ-23). |
| Academic | The project proposal is not yet approved (OQ-19). |

### 14.2 Assumptions (believed, not yet verified)

| ID | Assumption | How it will be checked |
|---|---|---|
| ASM-1 | Residents have a smartphone with a camera and a connection at the moment they report | Not checked; observed in the usability session (G-7) |
| ASM-2 | Residents accept creating an account with an email address in order to report | Watched in the usability session (G-7) |
| ASM-3 | An external AI service can name the right category within 10 seconds for at least 80 of the 100 evaluation photographs | The evaluation of Section 11.5 |
| ASM-4 | An AI service whose terms satisfy NFR-V5 fits a budget the team is willing to approve | Check of terms and prices before choosing (OQ-05, OQ-06) |
| ASM-5 | The services needed can carry the small volume of a course demonstration | Check of each service's limits before choosing (OQ-04) |
| ASM-6 | A simulated municipality and public-source evidence are acceptable for the course | The lecturer's answer (OQ-19) |
| ASM-7 | The two team members can review the Arabic and Hebrew translations themselves | Screen review in both languages |
| ASM-8 | Testing on the emulator and the simulator is acceptable where physical devices are unavailable | The lecturer's answer; OQ-23 |
| ASM-9 | Five volunteers who are not team members can be found for the usability session (G-7, G-8) | Volunteers are arranged before stage I-10; if fewer are found, the number is reported and G-7 and G-8 are not claimed as met |

### 14.3 Dependencies

- The external interfaces EXT-1 to EXT-10 of Section 11.3. EXT-1 to EXT-6 are needed for the
  MVP; EXT-10 is used when available and manual entry replaces it otherwise (FR-68). If any of
  them is unavailable during a demonstration, the behaviour in Section 11.3 applies.
- The device capabilities of Section 12.
- The lecturer's answers to OQ-19, OQ-21 and OQ-22.
- A set of 120 suitable photographs with usable rights for the AI evaluation.

### 14.4 Risks

| ID | Risk: what could go wrong | Proposed response |
|---|---|---|
| RISK-1 | Sixteen Must-have features are too much for two students in the time available | Finish and verify the Must-have flow end to end before any Should-have work; cut Should-have features first |
| RISK-2 | The proposal is not approved, or changes are requested | Keep the open academic questions visible; ask early; adjust this document if scope changes |
| RISK-3 | Without interviews, the problem or the design may not match real users | Rely on cited public evidence and say so; use the optional guide in Appendix C if the lecturer asks for interviews or time allows, inventing nothing |
| RISK-4 | No AI service meets both the privacy requirement (NFR-V5) and an approved budget | Check terms and prices first; approve a budget; manual reporting always works without AI |
| RISK-5 | The data and account services are chosen late and delay the work | Decide before the first implementation stage; build against stand-ins only where that is safe |
| RISK-6 | Emulators do not show real camera or screen-reader behaviour | List what was not verified; look for physical devices |
| RISK-7 | Three languages and two layout directions multiply interface and testing work | Build languages in from the first screen; test every Must-have screen in every language |
| RISK-8 | An external service is unavailable, paused or limited during the demonstration | Check readiness beforehand; rely on the defined failure behaviour; keep a recording as a fallback |
| RISK-9 | Report photos show people, number plates or homes | Photos are private to the owner and Operators; the AI explanation says a photo is sent out; decide on further redaction (OQ-09) |
| RISK-10 | The AI suggestion scores below the G-6 target | Report the measured result as it is; compare services; the Resident always decides the category, so reporting still works |
| RISK-11 | A public description names a person, gives contact details or is offensive | The form asks Residents not to include such details (FR-69); Operators can hide a report (FR-70); photos and exact locations are never public |
| RISK-12 | The address lookup returns a wrong street, a house number or nothing | The Resident sees and corrects the public street or area before submitting (FR-68); the form asks for no house number; manual entry always works |
| RISK-13 | Fewer than five volunteers take part in the usability session | Report the real number; do not claim G-7 or G-8 as met without a valid session (ASM-9) |

Listing these risks does not make the product ready for real use.

## 15. Milestones and Open Questions

### 15.1 Milestones

**This document**

| Stage | What is done | Expected output |
|---|---|---|
| P-1 · 12 November 2026 | Requirements baseline approved by the team; first complete draft in the lecturer's 15-section structure | Version 0.9 |
| P-2 · 13 to 23 November | Team decisions of 17 November (responsibility split, guest access, City Reports); corrections | Version 1.0 (23 November) |
| P-3 · 24 November | Wireframes for every Must-have screen; goals, existing-solutions review and Section 15 revised | Version 1.1 (24 November) |
| P-4 · 25 to 26 November | Independent review of version 1.1; consistency corrections (Section 15.4); PDF produced and checked | Version 1.2 (26 November) |
| P-4a · 27 November | High-fidelity mockups for the seventeen wireframes (Section 10.3) | Version 1.3 (this document) |
| P-5 · 27 November | Team read-through; submission through Moodle before midnight | Submitted PDF |
| 28 November 2026, 00:00 | Submission closes (OQ-02) | — |

**The product.** Order and weeks proposed by the team. Weeks are counted from the start of
implementation (13 weeks, provisional); calendar dates follow when the course dates are known (OQ-21).

| Stage | Planned weeks | What is done | Expected output |
|---|---|---|---|
| I-1 Foundation | 1 | Choose the services and libraries (OQ-04 to OQ-07); set up three languages and both layout directions; divide the shared work (Section 1); compare AI services on the evaluation set (Section 11.5) | Recorded decisions; application skeleton |
| I-2 Accounts and roles | 2–3 | FR-01 to FR-08, FR-60, FR-65, FR-66, FR-71, FR-72, FR-74 | Sign-in for both roles; account deletion with its effects; authorisation tests pass |
| I-3 Creating a report | 3–4 | FR-09 to FR-20, FR-68, FR-69 | A Resident submits a complete report, including its public street or area |
| I-4 Operator workflow and history | 5–6 | FR-43 to FR-51, FR-58, FR-59 | An Operator moves a report through its statuses |
| I-5 Following reports and City Reports | 6–7 | FR-34 to FR-38, FR-67, FR-70 | The Resident sees every change with its date and time; City Reports lists the public summary |
| I-6 AI suggestion | 7–8 | FR-23 to FR-32; the evaluation of Section 11.5 | Suggestion with manual fallback; evaluation report (G-6) |
| I-7 Languages and accessibility | 9 | FR-61 to FR-64; NFR-A1 to NFR-A13 | Evidence for G-4 and G-5 |
| I-8 Hardening | 10 | Section 13; end-to-end tests on both platforms | **MVP complete** (Section 7.2) |
| I-9 Should-have features | 11–12 | The Should-have features of Section 7.3 (among them FR-73, FR-75 and FR-76), in the order the team chooses, if time remains | Each feature with its tests |
| I-10 Final demonstration | 13 | A usability session with five volunteers (G-7, G-8), then the demonstration (date not known, OQ-21) | Demonstration and measured results for G-1 to G-8 |

### 15.2 Open questions

Each question shows when it must be answered. Resolved questions stay listed, struck through,
so that their numbers are not reused.

**To answer before this document is submitted**

| ID | Question |
|---|---|
| OQ-01 | ~~How is responsibility divided between the two team members?~~ **Resolved 17 November 2026:** see Section 1. |
| OQ-02 | ~~At what time on 28 November 2026 does submission close?~~ **Resolved 26 November 2026:** at 00:00, that is, at midnight between 27 and 28 November. |
| OQ-03 | ~~Does the team confirm the design decisions DP-01 to DP-10?~~ **Resolved 23 November 2026:** all confirmed (Section 15.3). |
| OQ-25 | ~~Does the team confirm the new design decisions DP-11 to DP-13 and the wireframe wording?~~ **Resolved 24 November 2026:** DP-11, DP-12 and DP-13 confirmed; the Arabic wording of the wireframes checked by the team. |

**To answer before implementation starts**

| ID | Question |
|---|---|
| OQ-04 | Which services provide accounts, data storage and photo storage (EXT-1, EXT-3, EXT-4), and the address lookup (EXT-10)? |
| OQ-05 | Which AI service and model, and do its published terms satisfy NFR-V5 for the tier used? |
| OQ-06 | What budget, if any, is approved for the AI service, and what happens when it is used up? |
| OQ-07 | Which application libraries are used for state handling, navigation and data access, and which Android minimum version does the chosen Flutter version set (Section 12)? |
| OQ-08 | ~~Does the team confirm the retention periods proposed in DP-12?~~ **Resolved 24 November 2026:** confirmed (12 months after a final status; accounts 24 months without sign-in). |
| OQ-09 | Must faces, number plates or similar details be hidden before a photo is sent for analysis or stored? |
| OQ-10 | Which city and neighbourhood does the demonstration use? |
| OQ-11 | Which photo formats are accepted, and are the NFR-P7 limits confirmed by tests with real photos? |
| OQ-12 | Email verification is not part of this version (Section 7.5). Are the password length (8) and display-name length (2 to 40) confirmed against the chosen account service and security guidance? |
| OQ-13 | Are the upload limits of NFR-R4 (30 seconds without progress, 120 seconds in total) confirmed by tests with real photos and networks? |
| OQ-14 | ~~How does the application behave in landscape and on tablets; is orientation locked?~~ **Answered by DP-11 (confirmed 24 November 2026):** phones only, portrait locked. |
| OQ-23 | Are physical Android and iOS devices available for testing? |
| OQ-24 | Technical design: how the AI relay enforces its limits (including whether 20 analyses per day, NFR-S9, suits the chosen service) and identifies a report before it is submitted, how conflicting updates are detected, how an interrupted photo upload recovers. |

**To answer before a specific Should-have or Could-have feature is built**

| ID | Question | Feature |
|---|---|---|
| OQ-15 | Self-service account deletion: how completion is confirmed to the Resident, and whether a deleted account's reports should be hidden from City Reports earlier than their retention period. The effects of deletion are defined in FR-74. | C-14 |
| OQ-16 | Which map service is used? | C-07, C-31 |
| OQ-17 | Duplicate suggestions: distance, statuses considered, number shown. Duplicate linking: which reports may be selected, and whether chains are allowed. | C-12, C-22 |
| OQ-18 | What is kept of a photo that a Resident replaces while editing; privacy rules for AI comparison of reports. (The time limit and over-length handling of description suggestions are set in EXT-5: 10 seconds, and any other answer is discarded.) | C-09, C-26 |
| OQ-26 | How is the AI-suggested priority evaluated, and what exactly do Low, Medium and High mean for an Operator? | C-27 |

**Waiting for the lecturer**

| ID | Question |
|---|---|
| OQ-19 | Is the FixMyCity proposal approved, and with what changes? |
| OQ-20 | ~~Does the "interview three users" exercise apply to this assignment?~~ **Resolved 24 November 2026:** the assignment brief does not ask for interviews; the team decided not to hold them in this version. |
| OQ-21 | What are the dates of the final project submission and the demonstration? |
| OQ-22 | Does the course restrict the choice of services or libraries, and is an AI feature required in the first version? |

### 15.3 Design decisions

These details were not decided during requirements discovery. They were set so that
requirements could be written testably. The team confirmed DP-01 to DP-10 on 23 November 2026
(OQ-03) and DP-11 to DP-13 on 24 November 2026 (OQ-25). DP-14 and DP-15 are new in version
1.2; they define behaviour that confirmed decisions already require (DP-12 and DP-13), and the
team confirmed them on 26 November 2026.

| ID | Decision | Used in | Status |
|---|---|---|---|
| DP-01 | An AI suggestion is not pre-selected: it becomes the category only when the Resident presses Accept | FR-26, AC-10.4 | Confirmed |
| DP-02 | A category that was set by accepting a suggestion is cleared, like the suggestion itself, when the first photo is replaced; a manually selected category is kept | FR-30 | Confirmed |
| DP-03 | My Reports and Operator Reports are ordered by submission time, newest first | FR-34, FR-43 | Confirmed |
| DP-04 | Reset Password shows the same confirmation whether or not the address has an account, so that the screen does not reveal who is registered. Create Account does reveal that an address is registered (DP-10); the team accepts this for the first version, because hiding it would need email verification, which is not part of this version | AC-03.3 | Confirmed |
| DP-05 | Both lists have an empty state; the Resident's offers New Report | FR-34, FR-43 | Confirmed |
| DP-06 | Leaving New Report with content that was not submitted asks for confirmation that it will be lost | AC-13.5, NFR-C4 | Confirmed |
| DP-07 | If the sign-in session ends while the application is open, the user is returned to Sign In with a message; a form that was not submitted is lost. Written as FR-72 | FR-72 | Confirmed |
| DP-08 | All data between the application and its services is protected in transit | NFR-S7 | Confirmed |
| DP-09 | Withdrawing a report requires a confirmation step | FR-40 | Confirmed |
| DP-10 | Create Account says that an account cannot be created with an address that is already registered, and offers Sign In and Reset Password | AC-01.3 | Confirmed |
| DP-11 | The application is for phones only and locked to portrait; tablets and landscape are outside this version | Section 12, NFR-U5 | Confirmed |
| DP-12 | Retention: reports, photos and history 12 months after a final status; accounts 24 months without sign-in or on request; all demonstration data at the end of the course | Section 11.1, NFR-V7 | Confirmed |
| DP-13 | An AI-suggested priority for Operators is a Should-have feature (C-27, FR-73) and the Operator always decides; AI finding the same problem photographed from different angles stays Could-have (C-26, FR-57) | FR-73, FR-57, US-28 | Confirmed |
| DP-14 | Deleting an account removes the person's sign-in, email address and display name at once, but keeps their reports, photos and history, shown as "Deleted account", until the reports' own retention period ends. Deleting the reports at once would erase records that Operators are handling and break the history that FR-58 and FR-59 keep | FR-74, FR-75, NFR-V7 | Confirmed |
| DP-15 | The AI priority suggestion needs the Resident's consent twice: at submission (AI suggestions on and the current AI explanation, which names this use, accepted; recorded with the report) and again immediately before the photo is sent (AI suggestions still on and the explanation in force accepted). If either check fails, no analysis of that photo is made, including after a photo is replaced | FR-23, FR-73, NFR-V4, AC-28.8 | Confirmed 26 November 2026; the second check was added the same day after review, to match NFR-V4 |

### 15.4 Changes in version 1.2

Version 1.2 corrects inconsistencies found when version 1.1 was checked against the assignment
brief. No Must-have feature was added; the MVP is still the 16 features of Section 7.2.

| Change | Where |
|---|---|
| The AI priority suggestion follows the Resident's consent at submission, runs through its own relay task with its own permitted output, and is cleared when the first photo changes | FR-23, FR-28, FR-73, EXT-5, NFR-S4, NFR-S6, NFR-V4, AC-28.5, AC-28.6, DP-15 |
| The outcome of deleting an account is defined, and scheduled in stage I-2 | FR-74, AC-01.7, AC-01.8, Sections 11.1 and 11.2, NFR-V7, DP-14 |
| Requirements written for the two Should-have features that had none | FR-75 (C-14) with US-29; FR-76 (C-31) |
| A submission whose outcome is unknown is reported as unconfirmed, and Retry never duplicates it | FR-20, AC-13.4, DG-02 |
| Access criteria refuse only private data and unauthorised status changes | AC-19.1, AC-19.2 |
| The data model records the time of each AI decision and the category as submitted | FR-32, DG-05 |
| Wireframes completed: the Must-have Hide action on WF-07 and the language switch on WF-10 | WF-07, WF-10 |
| Cross-references corrected: Android minimum version, address-lookup choice, stage contents | OQ-04, OQ-07, Section 15.1 |
| The New Report sketches show the public street or area and the notice of what becomes public; the privacy notice and contact are specified and drawn | WF-03, WF-04, WF-09, FR-71, WF-12, WF-14 |
| Every user story has a happy-path, an error and an edge-case criterion; US-21 split into a Resident story and an Operator story (US-30) | Section 9 |
| Planned weeks for every implementation stage, so each goal has a time frame | Sections 6 and 15.1 |
| Testable values set: list loading (NFR-P8), upload limits (NFR-R4) and the daily AI limit (NFR-S9), all provisional | Section 13 |
| Consent for the AI priority suggestion is checked again immediately before the photo is sent | FR-73, EXT-5, AC-28.8, DP-15 |
| A connection lost after a report was sent is reported as unconfirmed, not as a failure | FR-20, AC-13.1, AC-13.7 |
| Privacy promises name the protected fields; text and photos are published or shown as provided, with a warning and hiding | Section 5, FR-44, FR-67, FR-69, NFR-V3, AC-15.2, AC-26.1, AC-27.6, WF-03, WF-04, WF-09, WF-11 |
| Time targets state the photo sizes they assume | Section 13, NFR-P3 |
| Owners proposed for the shared foundations; the MVP definition names the NFRs it needs; DG-01 shows the AI review as an optional «extend»; DG-02(b), DG-03 and DG-04(b) and (c) redrawn as SVG in the style of the other figures, with Should-have changes dashed; the four longest requirements split into numbered clauses; the screen list names the wireframe of each screen; Section 5 opens with a positioning statement; week 1 of the plan is defined; wireframe annotations enlarged; the privacy and deletion contact is defined; DG-04(b) shows leaving New Report and returning from Possible Duplicates | Sections 1, 5, 6, 7.2 and 10.1, DG-01 to DG-04, FR-20, FR-23, FR-73, FR-74, WF-01 to WF-17 |

### 15.5 Changes in version 1.3

Version 1.3 adds the high-fidelity mockups MK-01 to MK-17 (Section 10.3). No functional or
non-functional requirement, user story, acceptance criterion, wireframe, diagram or decision
changed.

| Change | Where |
|---|---|
| Seventeen high-fidelity mockups, one for each wireframe, with the same screen text; where the concept image conflicted with this document, the mockups follow this document | Section 10.3, MK-01 to MK-17 |
| The overview tables, version history, milestones and the note on AI tools mention the mockups | At a glance, diagram list, Section 15.1, Appendix B |

---

## Appendix A — Traceability

Each row links a goal to the features, requirements, user stories, screens, entities and
acceptance tests that serve it. An acceptance test is the acceptance criterion with the same
number in Section 9.

| Goal | Feature | Requirements | User stories | Screens | Entities | Acceptance tests |
|---|---|---|---|---|---|---|
| G-4, G-7 | C-01, C-02 | FR-01 to FR-06, FR-71, FR-72, FR-74 | US-01, US-02, US-03 | SCR-01 to SCR-04 | User Profile, Report, Report History Entry | AC-01.1 to AC-03.4 |
| G-4 | C-28 | FR-07, FR-61 to FR-64 | US-04 | All Must-have screens | User Profile | AC-04.1 to AC-04.8 |
| G-1, G-2 | C-03, C-04 | FR-09 to FR-13, FR-16 to FR-18 | US-05, US-06, US-08 | SCR-06, SCR-10 | Report, Report Photo, Report History Entry | AC-05.1 to AC-06.5, AC-08.1 to AC-08.5 |
| G-1, G-2 | C-05, C-06 | FR-14, FR-15 | US-07 | SCR-06, SCR-08 | Report | AC-07.1 to AC-07.5 |
| G-2 | C-03 | FR-19, FR-20 | US-13 | SCR-06 | Report, Report History Entry | AC-13.1 to AC-13.7 |
| G-1, G-6 | C-24 | FR-08, FR-23 to FR-32 | US-09, US-10, US-11, US-12 | SCR-04, SCR-06, SCR-07 | User Profile, Report, Report Photo | AC-09.1 to AC-12.5 |
| G-3 | C-08, C-10 | FR-34 to FR-38 | US-14 | SCR-05, SCR-11 | Report, Report History Entry | AC-14.1 to AC-14.6 |
| G-3 | C-15, C-17 | FR-43 to FR-45 | US-15 | SCR-12, SCR-13 | Report, Report Photo, User Profile | AC-15.1 to AC-15.6 |
| G-3 | C-18, C-19 | FR-46 to FR-51 | US-16, US-17, US-18 | SCR-13, SCR-14 | Report, Report History Entry | AC-16.1 to AC-18.4 |
| G-3 | C-29 | FR-58, FR-59, FR-60 | US-16, US-19 | All | Report History Entry, User Profile | AC-16.1, AC-16.5, AC-19.1 to AC-19.9 |
| G-3 | C-13 | FR-65 to FR-70 | US-25, US-26, US-27 | SCR-17, SCR-18, SCR-06, SCR-13 | Report, Report History Entry | AC-25.1 to AC-27.6 |
| G-7, G-8 | The reporting flow (C-03, C-04, C-24) | NFR-U6, NFR-U7 | US-05 | SCR-06, SCR-10 | — | The usability session of Section 6 |
| G-5 | Accessibility (all features) | NFR-A1 to NFR-A13 | US-24 | All Must-have screens | — | AC-24.1 to AC-24.6 |
| — (Should) | C-09 | FR-39, FR-40 | US-20 | SCR-06, SCR-11 | Report, Report History Entry | AC-20.1 to AC-20.4 |
| — (Should) | C-12 | FR-22 | US-21 | SCR-06, SCR-09 | Report | AC-21.1 to AC-21.3 |
| — (Should) | C-22 | FR-55 | US-30 | SCR-13, SCR-15 | Report, Report History Entry | AC-30.1 to AC-30.3 |
| — (Should) | C-16, C-20, C-21 | FR-52 to FR-54 | US-22 | SCR-12, SCR-13 | Report, Report History Entry | AC-22.1 to AC-22.5 |
| — (Should) | C-25 | FR-33 | US-23 | SCR-06 | Report | AC-23.1 to AC-23.4 |
| — (Should) | C-27 | FR-73, FR-54 | US-28 | SCR-13 | Report | AC-28.1 to AC-28.8 |
| — (Should) | C-14 | FR-75, FR-74 | US-29 | SCR-04 | User Profile | AC-29.1 to AC-29.3 |
| — (Should) | C-31 | FR-76 | None yet | SCR-18 | Report | None yet |
| — (Should) | C-32 | NFR-U4 | None yet | All screens | — | None yet |
| — (Should) | C-07 | FR-21 | None yet | SCR-08 | Report | None yet |
| — (Could) | C-11, C-23, C-26, C-30 | FR-41, FR-42, FR-56, FR-57 | None yet | SCR-16 | — | None yet |

## Appendix B — References

Web sources [S1] to [S16] were read on 12 November 2026 and [S17] to [S25] on 24 November 2026;
[S26] and [S27] are printed publications. Hebrew titles are given with an English translation
by the authors of this document.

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
| [S17] | Apple App Store listing, "My City", published by C4MUNI LTD. https://apps.apple.com/pa/app/my-city/id1496577237 |
| [S18] | CivicPlus. *Language Preferences*, SeeClickFix 311 CRM help. https://www.civicplus.help/seeclickfix/docs/language-preferences |
| [S19] | Apple App Store listing, "106+ תל אביב-יפו", Tel Aviv-Yafo Municipality (languages: English and Hebrew). https://apps.apple.com/us/app/id1139774362 |
| [S20] | City and County of San Francisco. *SF311 mobile app*. https://sf.gov/sf311-mobile-app |
| [S21] | City and County of San Francisco. *SF311 mobile app frequently asked questions*. https://www.sf.gov/sf311-mobile-app-frequently-asked-questions |
| [S22] | City and County of San Francisco. *SF311 launches mobile app in Chinese, Spanish, and Filipino*, 5 September 2024. https://sf.gov/es/node/14875 |
| [S23] | Apple App Store listing, "SeeClickFix", SeeClickFix, Inc. https://apps.apple.com/app/id322000552 |
| [S24] | Apple App Store listing, "Alameda SeeClickFix" (update note on AI category suggestions). https://apps.apple.com/app/id1029070634 |
| [S25] | Ruth Levush. *Israel: Amendment to Privacy Protection Law Goes into Effect*. Library of Congress, Global Legal Monitor, 17 November 2025. https://www.loc.gov/item/global-legal-monitor/2025-11-17/israel-amendment-to-privacy-protection-law-goes-into-effect/ |
| [S26] | John Brooke. "SUS: A quick and dirty usability scale." In P. W. Jordan et al. (eds.), *Usability Evaluation in Industry*, Taylor & Francis, 1996, pp. 189–194. |
| [S27] | Jeff Sauro. *A Practical Guide to the System Usability Scale: Background, Benchmarks & Best Practices*. Measuring Usability LLC, 2011. |

**Use of AI tools.** The team used Claude, an AI assistant, to help draft and revise this
document and to produce its diagrams and wireframes, working from the team's own requirements
and decisions, and with AI-assisted checks of consistency between sections. The scope,
priorities and decisions are the team's; the team read the result and is responsible for its
content. Versions 1.1 and 1.2 were revised with Claude's help after independent reviews of the
previous version against the assignment's checklist; the reviews were made with a second AI
model (OpenAI Codex) and, for version 1.2, also with a separate Claude reviewer. For version 1.3 the visual style of the
mockups was taken from a concept image the team made with ChatGPT; Claude generated the mockups
as vector drawings from the wireframes (they are not traced from the image), and Codex checked the
plan and the result. AI did not produce any interview, test result or lecturer
answer, and none is claimed here. The product itself uses an external AI service only for the
suggestions described in Section 11.4. A log of significant AI assistance is kept in the team's
repository and is available on request.

## Appendix C — Optional interview guide

**Status: optional, not carried out; no results** (Section 3.2). It is kept as a plan for the three short interviews mentioned in Section 3.2 and in RISK-3, in case
the lecturer asks for them or time allows. When they are held, their notes and the changes they
cause are recorded in a later version of this document, with nothing invented.

**Who.** Three people: (1) a resident who has reported a municipal problem before; (2) a
resident who has not, preferably one who reads Arabic; (3) a person who handles resident
inquiries for a municipality, if one can be reached. Each interview takes about 15 minutes.

**Consent and privacy.** Each person is told what the interview is for and that FixMyCity is a
course project. Notes are written without names or contact details, and the person may stop at
any time.

| # | Question | Informs |
|---|---|---|
| 1 | Tell me about the last time you noticed a problem in a public place. What did you do? | Section 3.1, ASM-1 |
| 2 | Have you reported one to your municipality? How, and what happened afterwards? | Section 3.2 |
| 3 | What would make you not bother reporting? | Sections 3.1 and 6 |
| 4 | Would you create an account with your email address to report? What would worry you? | ASM-2, FR-01 |
| 5 | Which language would you want the application in? Would you use it in another? | Sections 5 and 6 (G-4) |
| 6 | What do you expect to see after you submit? How would you want to hear about progress? | FR-34 to FR-36 |
| 7 | How do you feel about a suggested category from a photo that you can change? | Section 11.4, FR-25, FR-26 |
| 8 | (Municipal staff) What makes a report easy or hard to act on? What do you need in it? | Sections 3.1 and 8.5 |
  