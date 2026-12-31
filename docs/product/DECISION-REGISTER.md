# Decision Register — FixMyCity PRD

Working record of requirements-discovery decisions for the PRD assignment.
The PRD (`docs/product/PRD.md`) is written only from entries marked VERIFIED, and lists
UNCONFIRMED entries as open questions.

**Status key**
- **VERIFIED** — confirmed by the lecturer's assignment PDF, by repository evidence, or by the team's explicit answer.
- **PROPOSED** — a recommendation awaiting the team's approval.
- **UNCONFIRMED** — no answer yet; must not be presented as a requirement.
- **OUT OF SCOPE** — explicitly excluded from the stated release.
- **RESOLVED** — an open question, or an earlier provisional entry, later settled by the decision cited next to it.

Last updated: 2026-11-12 · Rounds A to G complete. The consolidated requirements baseline was approved for PRD drafting, with corrections (see "Baseline approval" at the end, which takes precedence over earlier PROPOSED answers). The PRD draft is in progress and is not yet approved.

## Assignment facts (source: `מטלת-PRD.pdf`, 6 pages)

| ID | Fact | Status |
|---|---|---|
| A-01 | Deliverable: one full PRD per team, one PDF file, submitted via Moodle | VERIFIED |
| A-02 | 15 sections in the lecturer's fixed order; a non-relevant section is kept and marked with a short explanation | VERIFIED |
| A-03 | Functional requirements: ID, description, user type, priority; testable; no vague words; no technology names | VERIFIED |
| A-04 | User stories with Given/When/Then criteria; cover happy path, error states, edge cases; each references its FR | VERIFIED |
| A-05 | Wireframes of the main screens are mandatory; simple sketches without colours or styling | VERIFIED |
| A-06 | Each diagram needs a title, a short explanation, and names/IDs consistent with the text | VERIFIED |
| A-07 | AI component: describe what it receives, what it returns, what happens when it is wrong or unavailable | VERIFIED |
| A-08 | NFRs need a number, time or condition; must address weak/no connection where relevant | VERIFIED |
| A-09 | Sources used (including exercise examples and templates) must be cited | VERIFIED |
| A-10 | The PDF states no deadline, page limit, document language, or grading rubric | VERIFIED |

## Round A — Project and strategy (answered 2026-11-12)

| ID | Topic | Decision | Status |
|---|---|---|---|
| D-001 | Team member 1 | Saeed Khoury | VERIFIED |
| D-002 | Team member 2 | Fadel Abu Shaen | VERIFIED |
| D-003 | Initial responsibility split | Not decided | UNCONFIRMED |
| D-004 | PRD assignment author | Khalid Zoabi | VERIFIED |
| D-005 | Dr. Adnan Agbaria's role | Course lecturer | VERIFIED |
| D-006 | FixMyCity proposal approval | Pending | UNCONFIRMED |
| D-007 | PRD deadline | 28 November 2026; submission time not stated | VERIFIED (time UNCONFIRMED) |
| D-008 | Required length | None stated in the assignment | VERIFIED |
| D-009 | PRD language | English; lecturer's permission confirmed by the team | VERIFIED |
| D-010 | Primary user research | None. No residents or municipal staff interviewed. Only input: an in-class client role-play (Lesson 2), to be treated as role-play, not research | VERIFIED |
| D-011 | Whether Exercise 1's "interview 3 users" homework applies to this assignment | Unknown | UNCONFIRMED |
| D-012 | Target market | Israeli municipalities | VERIFIED |
| D-013 | First-version setting | One simulated Israeli municipality, starting with a single neighbourhood | VERIFIED |
| D-014 | Specific city / neighbourhood | Not chosen | UNCONFIRMED |
| D-015 | Core value 1 — easy, complete reporting | A resident reports a local issue in one short form with photo, location and category, so the municipality receives a report it can act on without a follow-up call | VERIFIED |
| D-016 | Core value 2 — visible follow-up | Every report shows its current status with a timestamp on each status change | VERIFIED |
| D-017 | First status update target | Within 48 hours (working target; final number to be approved with the other metrics) | RESOLVED by D-110 (future real-world objective, not a course target) |
| D-018 | Repair time | Not promised; recorded as an observation, not a commitment | VERIFIED |
| D-019 | Municipality integration | Simulated; no live municipal integration | VERIFIED |
| D-020 | Technology in the PRD | Functional requirements are technology-neutral; technology choices are evaluated separately (architecture document / decision records) | VERIFIED |

## Rules for the PRD that follow from the above

- No interview findings, survey results, or user quotes may appear (D-010). Evidence for
  the problem must come from cited public sources, and the PRD must say that no primary
  user research was done.
- The role-play may be mentioned only as a role-play.
- Approval stays "Pending" until the team reports otherwise (D-006).

## Open items carried forward

| ID | Question | Needed for |
|---|---|---|
| O-01 | Initial responsibility split between the two students | Section 1 |
| O-02 | Does the "interview 3 users" requirement apply? (ask the lecturer) | Section 3 |
| O-03 | Submission time on 28 November 2026 | Delivery plan |
| O-04 | Specific city / neighbourhood for the simulated municipality | Sections 2, 5, 6 |
| O-05 | Course milestones after the PRD, including the final project deadline and the demonstration date (no dates may be invented; the roadmap stays milestone-based until they are known) | Section 15 |
| O-06 | Account deletion: Must-have or Should-have in the first version | Sections 7, 8 |
| O-07 | Account deletion: what happens to the deleted account's existing reports | Sections 8, 11, 13 |
| O-08 | Account deletion: which personal information is removed or anonymised | Sections 11, 13 |
| O-09 | Account deletion: what, if anything, is retained for report integrity (no retention periods or legal obligations may be invented) | Sections 11, 13 |
| O-10 | Maximum length of the optional description (TBD; no value may be assumed) | RESOLVED by D-119 |
| O-11 | Photos: accepted source formats; final compression quality and limits (the D-093 values are provisional until tested on representative photos); retention and deletion rules; whether unprocessed originals are ever held temporarily | Sections 8, 11, 13 |
| O-12 | Status transitions: which changes are allowed, and by which role | RESOLVED by D-078 |
| O-13 | Reopening a Resolved or Rejected report | RESOLVED by D-079 |
| O-14 | Behaviour of a Duplicate-linked report when the report it is linked to changes status | RESOLVED by D-080 |
| O-15 | How reports accepted from anywhere are organised geographically for operators | RESOLVED by D-097 |
| O-16 | Final AI provider, model and version, chosen from the D-068 shortlist; prompts and response format (Round F, together with the backend) | Section 11; architecture document |
| O-17 | Backend, data-storage providers, hosting, and the server-side AI relay architecture (Round F; recorded outside the PRD's requirements) | Architecture document |
| O-18 | Exact behaviour of the in-app status-change indication (C-10) | RESOLVED by D-076 |
| O-19 | Numeric performance and success targets (Round G) | RESOLVED by D-108 and D-111 (provisional targets, pending measurement) |
| O-20 | Academic constraints not verified from the lecturer's materials, including whether an AI feature is required in the first version, whether the course restricts backend or other technologies (unrestricted choice must not be assumed), and the course milestones | Sections 14, 15 |
| O-21 | Manual location entry (C-06): is typed text enough, or must it resolve to map coordinates? Affects duplicate suggestions (C-12), which compare locations | RESOLVED by D-077 (typed text; validation thresholds moved to O-31) |
| O-22 | "Me too" upvotes and the Liquid Glass visual treatment appear in the old draft PRD but were not part of Round C; confirm how each is treated | RESOLVED by D-084, D-085 |
| O-23 | If the resident removes or replaces the first photo after classification: is the new first photo classified, and how does that count against the two-attempt limit (D-061)? | RESOLVED by D-121 |
| O-24 | Is embedded photo metadata also removed from the photos as stored, or only from the copy sent to the AI service (D-065)? | RESOLVED by D-094 |
| O-25 | AI description (C-25): which photo is used when there are several; any limit on requests per report; behaviour when AI suggestions are switched off; whether the one-time AI explanation (D-064) also covers it | RESOLVED by D-122 |
| O-26 | AI evaluation: dataset size; images per category; image source and licensing; labelling and disagreement-resolution process; accuracy target; whether targets apply to all categories; acceptance thresholds; additional metrics | RESOLVED by D-114 to D-117. Still to do before testing: write down the exact calculation rules (D-117) |
| O-27 | AI service budget; paid versus free tier; expected request volume; actual image-processing cost. "TBD" means neither zero nor unlimited; the prerequisites for any paid integration are in D-096 | Section 14; architecture document |
| O-28 | Data-use and retention terms of each shortlisted AI provider and tier, verified from the official terms | Sections 11, 13, 14 |
| O-29 | Whether further image redaction (for example faces or number plates) is required before external processing (security and privacy review) | Sections 11, 13 |
| O-30 | Exact AI metadata stored per report, and retention periods | Sections 11, 13 |
| O-31 | Manual location: the exact algorithmic criteria for "insufficiently descriptive" text, and whether any automated validation beyond rejecting empty input is required (D-120 fixes the behaviour; a minimum character count was not accepted as a validity test) | Sections 8, 9 |
| O-32 | Where the selected language is remembered: on the device, in the account, or both (D-074 leaves this to the preferences design) | RESOLVED by D-091 (the preferred language is part of the user profile; behaviour before sign-in is a design detail) |
| O-33 | Application libraries: state management (Riverpod and BLoC both remain candidates), routing, repository pattern, dependency injection, networking, data-model generation, third-party interface packages | Architecture document; decision records |
| O-34 | Maps provider for the Should-have map pin (C-07) | Architecture document |
| O-35 | Availability of physical Android or iOS test devices (only the Android emulator and iOS simulator are confirmed) | Sections 12, 14 |
| O-36 | AI relay design: how an unsent report is identified; abuse prevention; trustworthy enforcement of the attempt limit (client-side counters alone are not enough); interrupted requests | Architecture document |
| O-37 | Technical design details: concurrency-control mechanism; photo-upload and partially completed submission recovery; final schema, constraints, indexes and migration strategy | Architecture document |
| O-38 | Retention periods for user records, photos and reports (AI metadata: O-30). Neither indefinite retention nor automatic deletion at course end is approved | Sections 11, 13 |
| O-39 | Account rules: password policy; whether the email address must be verified before a resident can submit; display-name rules | Sections 8, 9 |
| O-40 | Operator text limits (note, rejection reason) and the set of priority values (low / medium / high was proposed in Round C but never confirmed) | Sections 8, 11 |
| O-41 | Duplicates: parameters of the suggestions (C-12: distance, statuses considered, time window, fields shown) and linking rules (C-22: which reports may be link targets; whether chains are allowed) | Sections 8, 9 |
| O-42 | Operator actions other than status changes (category correction, priority, duplicate linking): in which statuses they are allowed; whether they count as "processing begins"; what the resident sees; whether they trigger the Updated marker | Sections 8, 9, 10 |
| O-43 | Resident edits while Submitted (C-09, D-034) versus "original submissions are preserved" (D-091): are edits recorded in the history, or do they replace the earlier values? | Sections 8, 11 |
| O-44 | What the application stores on the device (needed for the lecturer's Section 12 item on local storage) | Section 12 |

O-39 to O-44 were found in the consistency check of Rounds A to G (2026-11-12), not raised by the team.

## Round B — Users, authentication, permissions, visibility (answered 2026-11-12)

| ID | Topic | Decision | Status |
|---|---|---|---|
| D-021 | User roles in the first version | Resident and Municipal Operator; no separate Administrator role | VERIFIED |
| D-022 | Operator interface | Both roles use the same mobile application; the account's role determines the available screens and actions | VERIFIED |
| D-023 | Separate web dashboard for operators | May be considered for a later release | OUT OF SCOPE (first version) |
| D-024 | Account needed to report | A resident must have an account to submit and track reports | VERIFIED |
| D-025 | Sign-in method | Email and password | VERIFIED |
| D-026 | Google, Apple and phone-based sign-in | Not required in the first version | OUT OF SCOPE (first version) |
| D-027 | Reporter information shown to operators | Report information and the reporter's display name only; residents' contact details are never exposed through the operator interface | VERIFIED |
| D-028 | Report visibility | A resident has full access to their own reports; other residents' reports are not publicly browsable | VERIFIED |
| D-029 | Duplicate suggestions during report creation | The application may show limited information about nearby possible duplicates, without the other reporter's identity or unnecessary personal information | VERIFIED |
| D-030 | Who operates the simulated municipality | Team members, signed in to operator accounts, during testing and demonstrations | VERIFIED |
| D-031 | Operator permissions | View submitted reports; update status; add resident-visible notes; correct the category; assign a priority; link a report to an existing report as a duplicate; reject a report only with a reason | VERIFIED |
| D-032 | Operator restrictions | Cannot alter the original submitted photo or description; cannot arbitrarily delete reports | VERIFIED |
| D-033 | Duplicate linking | Preserves each report's original submission and tracking history | VERIFIED |
| D-034 | Editing by the resident | Edit or withdraw only while the status is Submitted and before operator processing begins; no resident edits afterwards | VERIFIED |
| D-035 | Account self-service | Sign out; reset password; update display name; change application language | VERIFIED |
| D-036 | Account deletion | Proposed as a first-version privacy requirement; details unresolved (see O-06 to O-09) | PROPOSED |

### Cross-cutting requirements set by the team in Round B

| ID | Requirement | Status |
|---|---|---|
| R-01 | Role-based authorisation is enforced on the data operations themselves, not only by hiding screens | VERIFIED |
| R-02 | Report history and operator actions are preserved for traceability | VERIFIED |
| R-03 | Failure cases and permission-denied behaviour must be defined | VERIFIED |
| R-04 | Requirements stay technology-neutral; the PRD is in professional English and follows the lecturer's 15-section structure | VERIFIED |

## Round C — Features, first-version scope, prioritisation (answered 2026-11-12)

### Feature matrix (confirmed MoSCoW priorities)

| ID | Feature | Role | Priority | Status |
|---|---|---|---|---|
| C-01 | Registration, sign-in, sign-out, password reset | Resident | Must | VERIFIED |
| C-02 | Profile: display name and language preference | Resident | Must | VERIFIED |
| C-03 | Create a report: category, photo, location, optional description | Resident | Must | VERIFIED |
| C-04 | Capture photos with the camera or select them from the gallery | Resident | Must | VERIFIED |
| C-05 | Automatic location detection when permission is granted | Resident | Must | VERIFIED |
| C-06 | Manual location entry when location is denied, unavailable or inaccurate | Resident | Must | VERIFIED |
| C-07 | Adjust the report location with a draggable map pin | Resident | Should | VERIFIED |
| C-08 | My Reports list and report detail with timestamped status history | Resident | Must | VERIFIED |
| C-09 | Edit or withdraw a report before operator processing begins | Resident | Should | VERIFIED |
| C-10 | In-app indication of report status changes | Resident | Must | VERIFIED |
| C-11 | Push notifications on status changes | Resident | Could | VERIFIED |
| C-12 | Possible-duplicate suggestions during report creation | Resident | Should | VERIFIED |
| C-13 | Public map of all residents' reports | Resident | Won't (first version) | OUT OF SCOPE |
| C-14 | Self-service account deletion | Resident | Not assigned | PROPOSED (O-06 to O-09) |
| C-15 | Operator report list | Operator | Must | VERIFIED |
| C-16 | Operator filtering by status and category | Operator | Should | VERIFIED |
| C-17 | Operator report detail | Operator | Must | VERIFIED |
| C-18 | Operator status updates with optional resident-visible notes | Operator | Must | VERIFIED |
| C-19 | Rejection with a mandatory reason | Operator | Must | VERIFIED |
| C-20 | Operator correction of the category | Operator | Should | VERIFIED |
| C-21 | Operator priority assignment | Operator | Should | VERIFIED |
| C-22 | Link duplicate reports, preserving original records and histories | Operator | Should | VERIFIED |
| C-23 | Operator summary statistics by status and category | Operator | Could | VERIFIED |
| C-24 | AI-assisted category suggestion from the photo, with user confirmation and manual fallback | Resident | Must | VERIFIED |
| C-25 | AI-suggested description, editable and confirmable by the resident | Resident | Should | VERIFIED |
| C-26 | AI similarity analysis to improve duplicate detection | Resident / Operator | Could | VERIFIED |
| C-27 | AI-generated priority recommendations for operators | Operator | Won't (first version) | OUT OF SCOPE |
| C-28 | English, Arabic and Hebrew interfaces with full RTL/LTR support | All | Must | VERIFIED |
| C-29 | Audit history of status changes and operator actions | All | Must | VERIFIED |
| C-30 | Offline report drafts, submitted when connectivity returns | Resident | Could | VERIFIED |

### Round C decisions

| ID | Topic | Decision | Status |
|---|---|---|---|
| D-037 | AI in the first version | C-24 is Must. The resident reviews the suggested category, may accept it or change it manually, and can continue reporting when the AI service fails or is unavailable | VERIFIED |
| D-038 | Other AI features | C-25 Should; C-26 Could; C-27 excluded from the first version | VERIFIED |
| D-039 | Interface languages | English (LTR), Arabic (RTL), Hebrew (RTL); users can switch language; navigation, spacing, typography and directional components behave correctly in both directions | VERIFIED |
| D-040 | Translation review | The two team members review the Arabic and Hebrew translations | VERIFIED |
| D-041 | User-written text | Not automatically translated in the first version | VERIFIED |
| D-042 | Report categories | 1 Road and potholes · 2 Streetlights · 3 Sidewalks · 4 Waste and illegal dumping · 5 Damaged public property (including benches, signs, playgrounds) · 6 Other. Labels must be identical across the PRD, the AI specification, user stories and screens | VERIFIED |
| D-043 | Report statuses | Submitted · In Review · In Progress · Resolved · Rejected · Duplicate · Withdrawn | VERIFIED |
| D-044 | Start of processing | Opening or viewing a report does not change its status; the operator must explicitly start processing (move it to In Review) | VERIFIED |
| D-045 | Audit of status changes | Every status-changing action is recorded in the report's audit history | VERIFIED |
| D-046 | Duplicate linking | Preserves the original report, its ownership and its history; duplicates are never silently deleted or merged | VERIFIED |
| D-047 | Photos per report | At least one, at most three; from camera or gallery; the resident can review the selected photos before submitting | VERIFIED |
| D-048 | Description | Optional; maximum length set later to 500 characters (D-119) | VERIFIED |
| D-049 | AI-suggested description | If implemented, stays an editable suggestion; a report can always be submitted without it | VERIFIED |
| D-050 | Geographic acceptance | Reports are accepted from anywhere; no geographic boundary is enforced. The demonstration may focus on one neighbourhood or municipality using sample data. The product must not claim that reports outside the demonstration area reach their real municipalities | VERIFIED |
| D-051 | Notifications | The core tracking workflow works without push notifications. No paid notification service or developer subscription is assumed | VERIFIED |
| D-052 | First-version exclusions | Public map of all reports; AI priority recommendations; separate municipal web dashboard; Administrator role; Google, Apple or phone-number sign-in; integration with real municipal systems; guaranteed repair or response times; automatic translation of user-written text; payments and subscriptions; resident-to-operator chat or comments | OUT OF SCOPE (first version) |
| D-053 | Location fallback | Denying location permission must never prevent report submission; manual entry stays available | VERIFIED |
| D-054 | AI resilience and human control | AI failure never blocks manual reporting; AI suggestions are always editable or rejectable | VERIFIED |
| D-055 | Visual design | Motion, translucency and the Liquid Glass style must not compromise accessibility or performance | VERIFIED |

Note on D-013 and D-050: the demonstration focuses on one simulated municipality and
neighbourhood, but the reporting function itself enforces no boundary. These are
consistent; how operators organise reports from different areas was settled in D-097.

## Round D — AI requirements and behaviour (answered 2026-11-12)

| ID | Topic | Decision | Status |
|---|---|---|---|
| D-056 | AI approach for C-24 | An externally hosted, vision-capable AI model analyses images of municipal issues. It is reached through a secure server-side interface; AI provider keys are never in the mobile application; the provider can be replaced later without changing the core reporting workflow; service errors, network failures and invalid responses are handled; manual reporting is always preserved | VERIFIED |
| D-057 | AI output | Exactly one of the six approved categories (D-042), or "No Suggestion" when the image is ambiguous, irrelevant or cannot be classified | VERIFIED |
| D-058 | Presentation | The suggested category is shown with an "AI Suggestion" label and no confidence percentage. The resident can accept or change it. AI output never submits a report automatically and never prevents manual reporting | VERIFIED |
| D-059 | Ownership of the category | The final selected category is the resident's until an authorised operator performs a permitted category correction | VERIFIED |
| D-060 | When classification runs | Automatically after the resident adds the first photo; only the first photo is analysed; one automatic request; the second and third photos are never sent automatically; no repeated classification without user action; one explicit manual retry is allowed | VERIFIED |
| D-061 | Limits | At most 10 seconds' wait per classification attempt; at most 2 attempts per report (attempt 1 automatic, attempt 2 user-initiated). This is a product requirement; how counting and timeouts are enforced belongs to architecture design | VERIFIED |
| D-062 | Failure handling | If no usable result arrives in time: end the attempt; show a short, understandable message; keep the form and uploaded photos intact; allow manual category selection; allow submission without a successful AI response. The same applies when the provider is unavailable, the network fails, the response cannot be parsed, the category is unsupported, or the model returns No Suggestion. The product never claims a classification succeeded without a valid category | VERIFIED |
| D-063 | Evaluation and audit data | Per report, where applicable: AI-suggested category; resident-confirmed final category; any later operator correction; whether the suggestion was accepted or changed; relevant timestamps. Operators may see an "AI Suggested" indicator and the recorded suggestion. The original submitted category and the correction history are preserved. No AI credentials, private diagnostic information or unnecessary personal data are exposed | VERIFIED |
| D-064 | Explanation and opt-out | Before a resident's first AI-assisted classification, the application explains that the selected photo will be sent to an external AI service, why, and that the result is a suggestion, not a verified decision, and offers a way to decline and continue manually. A setting lets residents disable future AI suggestions | VERIFIED |
| D-065 | Data minimisation | Only the first selected photo is sent. Not transmitted: reporter name, email address, telephone number, precise location coordinates, the written description, unnecessary account identifiers. Embedded image metadata, including location data, is removed before sending. Removing metadata does not remove all privacy risk: faces, number plates, addresses and other identifying details may be visible in the image | VERIFIED |
| D-066 | Provider privacy requirements | For each candidate provider: review the current official data-use and retention terms; check whether submitted content can be used for model training; identify available retention controls; document the trade-offs; never assume a free tier has the same protections as a paid tier. The preferred provider must offer suitable restrictions on training use of submitted images, verified against the applicable terms | VERIFIED |
| D-067 | Accuracy evaluation approach | Classification is evaluated on a labelled collection of municipal-issue images. Results must distinguish: predictions matching the reference labels; invalid or unsupported outputs; No Suggestion responses; resident acceptance or correction; category-specific errors. A small dataset is never described as proof of production-level accuracy. All numeric values are open (O-26); the earlier proposal of 60 images and 80% was not accepted and is not a requirement. The numbers were set later, in Round G (D-114 to D-116) | VERIFIED (method; numbers: see D-114 to D-116) |
| D-068 | Provider shortlist | (1) Google Gemini API with a suitable vision-capable model; (2) Anthropic Claude API with a suitable Haiku-family vision-capable model. A shortlist, not a decision. Before recommending one: verify image-analysis support; verify official current pricing; verify tier-specific data-use and retention terms; estimate usage from documented image and token accounting; compare structured-output reliability; evaluate latency and error handling; compare on the same approved evaluation dataset; present trade-offs with a justified recommendation. Unverified price estimates are never presented as costs. No credits are bought, no billable resources created and no paid services configured without explicit approval. Final decision in Round F | VERIFIED (shortlist) · UNCONFIRMED (provider, model, tier, budget — O-16, O-27, O-28) |
| D-069 | AI description (C-25, Should) | The resident may choose an action such as "Suggest Description". The suggestion is based on the selected report photo, written in the application's current language (English, Arabic or Hebrew), labelled as an AI suggestion, and can be reviewed, edited, accepted or rejected. It is never submitted automatically; manual entry is preserved; it must not invent details the photo does not support; on failure the resident continues with an empty or manual description. It must not delay C-24 | VERIFIED |
| D-070 | Cross-cutting AI requirements | Security: AI requests are validated and protected against unauthorised use; AI responses are treated as untrusted input. Reliability: previously entered report information survives AI errors; the resident gets understandable feedback when AI is unavailable. Human oversight: residents confirm classifications and control whether AI is used; operators correct categories within their permissions. Localisation: AI labels and error messages exist in all three languages and work in RTL. Quality: AI functionality has testable acceptance criteria; failure cases appear in user stories; evaluation method and results are documented; accuracy claims rest only on actual measurements | VERIFIED |

## Round E — UX, screens, navigation, accessibility, localisation (answered 2026-11-12)

### Approved screen inventory

| ID | Screen | Role | Purpose | Needed for |
|---|---|---|---|---|
| SCR-01 | Sign In | Both | Enter email and password; switch language | Must |
| SCR-02 | Create Account | Resident | Register with display name, email, password | Must |
| SCR-03 | Reset Password | Both | Request a password reset | Must |
| SCR-04 | Settings | Both | Display name, language, AI suggestions on/off (resident), sign out | Must |
| SCR-05 | My Reports | Resident | Home screen: own reports with status and Updated markers; New Report action | Must |
| SCR-06 | New Report | Resident | One scrolling form: photos, category with AI suggestion, location, description, submit. Also used for editing (C-09) | Must |
| SCR-07 | AI Explanation | Resident | One-time notice before the first AI analysis; accept or decline | Must |
| SCR-08 | Set Location | Resident | Manual location entry; map pin if C-07 is built | Must (pin: Should) |
| SCR-09 | Possible Duplicates | Resident | Limited details of nearby similar reports before submitting | Should |
| SCR-10 | Report Submitted | Resident | Confirmation with a link to the report | Must |
| SCR-11 | Report Detail | Resident | Photos, details, current status, timestamped history; edit or withdraw | Must (edit/withdraw: Should) |
| SCR-12 | Operator Reports | Operator | List of all reports; filters | Must (filters: Should) |
| SCR-13 | Operator Report Detail | Operator | Photos, details, AI Suggested mark, reporter's display name, history | Must |
| SCR-14 | Update Status | Operator | Choose the next status, add a note, give a rejection reason | Must |
| SCR-15 | Link Duplicate | Operator | Choose the report this one duplicates | Should |
| SCR-16 | Operator Summary | Operator | Counts by status and category | Could |

### Round E decisions

| ID | Topic | Decision | Status |
|---|---|---|---|
| D-071 | Resident home (E1) | My Reports is the home screen, showing the resident's reports and statuses with a prominent New Report action. No separate resident dashboard in the first version | VERIFIED |
| D-072 | New Report layout (E2) | One scrolling form supporting one to three photos (at least one required), AI category suggestion, manual selection and correction, automatic location, manual location, optional description, and submission. The resident can review the required information before submitting. Usable and accessible on all supported screen sizes | VERIFIED |
| D-073 | Navigation (E3) | Bottom navigation. Resident: My Reports, Settings, and a prominent New Report action. Operator: Operator Reports, Settings. Navigation follows the authenticated account's role; restrictions are enforced at the data-access level (R-01) | VERIFIED |
| D-074 | Initial language (E4) | Use the device language when it is English, Arabic or Hebrew, otherwise English. Switching is available on Sign In and in Settings and applies immediately without signing out. How the choice is remembered follows the preferences design (settled in D-091). The team reviews translations in all three languages | VERIFIED |
| D-075 | AI analysis interaction (E5) | The form stays usable during classification, with an accessible progress indication. The resident can select a category at any time. An AI suggestion never overwrites a category the resident selected; a result arriving afterwards may be shown as a separate suggestion only. Limits as in D-061; failures never block manual reporting | VERIFIED |
| D-076 | In-app status updates (E6) | An Updated marker on each report whose status changed since the resident last viewed it; a count of such reports on the Reports navigation destination; opening a report clears that report's marker; the full status history remains. No separate notifications screen in the first version | VERIFIED |
| D-077 | Manual location (E7) | When automatic location is denied, unavailable or inaccurate, the resident types a location. This never requires location permission. Typed text is never presented as verified coordinates. An empty location is rejected. Text too ambiguous to be useful gets clear feedback and can be corrected (thresholds open: O-31). Without coordinates, coordinate-based duplicate suggestions are not offered. No mandatory address-lookup infrastructure without approval. C-07 stays Should | VERIFIED |
| D-078 | Status transitions (E8) | Resident: Submitted → Withdrawn. Operator: Submitted → In Review; In Review → In Progress, Resolved, Rejected or Duplicate; In Progress → Resolved or Rejected. Any other transition is rejected | VERIFIED |
| D-079 | Final statuses | Resolved, Rejected, Duplicate and Withdrawn cannot be reopened in the first version. To raise a concern after closure, the resident submits a new report | VERIFIED |
| D-080 | Status safeguards | Opening a report never changes its status. Starting review, resolving and every other transition require an explicit authorised operator action. Resident editing locks only when processing actually begins. Rejection requires a reason. A Duplicate report keeps its own status and history and may show the linked report's current status and category, never another resident's identity or private details. Every permitted change is recorded in the audit history. Data-storage implementation and concurrency handling are architecture decisions | VERIFIED |
| D-081 | Numbers and dates (E9) | Western digits 0–9 in all three languages; dates formatted by the selected interface locale; timestamps consistent and unambiguous; correct reading direction preserved in Arabic and Hebrew | VERIFIED |
| D-082 | Accessibility requirements (E10) | Testable requirements: (1) normal text contrast ≥ 4.5:1; (2) large text and relevant interface components ≥ 3:1; (3) touch targets ≥ 48×48 logical pixels where applicable; (4) usable at 200% text scaling without clipping or overlap of essential content; (5) accessibility labels or descriptions for interactive controls, meaningful icons and report images; (6) status changes and AI results announced to assistive technologies; (7) status, warnings and errors never by colour alone; (8) error messages identify the problem and give actionable recovery steps; (9) focus order follows the visual and logical reading sequence; (10) modal dialogs manage focus and return it when dismissed; (11) dragging is never the only way to complete an action; (12) reduced-motion settings replace or remove non-essential animation; (13) reduced-transparency settings use accessible solid surfaces. Platform-specific behaviour is verified against official Flutter, Android and Apple documentation during implementation planning | VERIFIED |
| D-083 | Right-to-left rules (E11) | In Arabic and Hebrew: mirror directional layouts, alignment, navigation order, back and navigation indicators, and the status-history presentation. Keep the orientation of photos, maps and the application logo; never blindly mirror non-directional illustrations or images. Show user-entered text in its natural direction; handle mixed Arabic, Hebrew and English text and numbers correctly. Test every required screen in all three languages; long translations must not clip essential controls | VERIFIED |
| D-084 | Liquid Glass (E12) | Should-have visual direction, never at the expense of accessibility, performance or usability. Translucent treatments preferred on navigation bars, sheets and the New Report action; avoided behind dense body text and form fields; solid fallbacks where contrast or reduced-transparency settings require; reduced motion supported; touch targets and focus indicators stay accessible. A SwiftUI-specific Liquid Glass implementation is not a requirement for this Flutter application | VERIFIED |
| D-085 | "Me too" upvotes | Won't have in the first version. No public report-interaction features that contradict the visibility rules (D-028) | OUT OF SCOPE (first version) |
| D-086 | Wireframes (E13) | Greyscale low-fidelity sketches stored under `docs/product/wireframes/`. Planned set of nine: Sign In; My Reports; New Report with an AI suggestion; New Report when AI is unavailable; Resident Report Detail; Operator Reports; Operator Report Detail; Update Status; Arabic RTL New Report. Each has a title and identifier, a brief explanation, accurate navigation and control placement, PRD-consistent terminology, and a correct relationship to confirmed features. The approach and set are approved; the files are generated later, during PRD drafting, and checked against the lecturer's requirements | VERIFIED (not yet generated) |

### UX refinements required by the team

| ID | Refinement | Status |
|---|---|---|
| R-E1 | Manual location is never accepted when empty; ambiguous text receives clear feedback (criteria open: O-31) | VERIFIED |
| R-E2 | Opening a report never begins review, locks resident editing, or marks the issue Resolved; every status transition needs an explicit authorised action | VERIFIED |
| R-E3 | A delayed AI classification result never overwrites a category the resident selected manually; the PRD must include a Given/When/Then acceptance criterion for this | VERIFIED |
| R-E4 | Directional elements are tested in Arabic and Hebrew; non-directional imagery is preserved; reduced-motion and reduced-transparency behaviour is verified | VERIFIED |

## Round F — Architecture, data modelling, external integrations (answered 2026-11-12)

Round F is requirements discovery and architecture planning. It does not authorise
implementation, and no technology named below is selected unless marked VERIFIED.

| ID | Topic | Decision | Status |
|---|---|---|---|
| D-087 | Backend platform (F1) | Not selected. Firebase and Supabase both remain candidates; a custom backend is not selected either. Selection criteria: relational data and audit-history needs; secure authentication and authorisation; private photo storage; server-side AI integration; free-tier limits and billing requirements; privacy and retention; Flutter integration and developer experience; testing and maintainability; expected costs; suitability for a two-person student team; course restrictions. The earlier recommendation of Supabase is not a decision. No backend projects, databases, authentication resources, storage buckets or cloud functions are created | Superseded by D-135 (2026-12-03): Firebase |
| D-088 | Roles and authorisation (F2) | Resident and Municipal Operator roles are controlled by trusted server-side authorisation. Residents cannot give themselves operator permissions. Operator accounts are provisioned by authorised team members outside the resident registration flow. Restrictions apply to data operations, not only to navigation. Least-privilege access | VERIFIED |
| D-089 | Status-change operation | Every operator status change: (1) verifies the authenticated identity; (2) verifies authorisation; (3) validates the requested transition; (4) applies the change; (5) records the audit-history entry. The status update and the history entry succeed or fail together | VERIFIED |
| D-090 | Concurrent updates | A stale conflicting operation is rejected; the operator is told the report changed, offered a reload, and must review the latest state before retrying. No last-write-wins for status transitions. The control mechanism is an implementation decision (O-37) | VERIFIED |
| D-091 | Logical data model (F3) | **User / User Profile:** identity reference, authorised role, display name, preferred interface language, AI suggestions enabled or disabled, account timestamps; credentials and sensitive identity data are kept separate from the profile; passwords are never stored in profile records. **Report:** unique identifier, resident owner, final selected category, optional description, manual location text where applicable, coordinates when available, location source, current status, priority when supported, AI-suggested category when applicable, whether the suggestion was accepted or changed, reference to the report it duplicates, creation and update timestamps, information for the Updated marker. **Report Photo:** unique reference, associated report, order, private storage reference, timestamps; one to three per submitted report. **Report History Entry:** associated report, actor or authorised system identity, action, previous and new values where appropriate, resident-visible note or mandatory rejection reason, timestamp; append-only through authorised operations; never arbitrarily rewritten. Safeguards: referential integrity; original submissions preserved; duplicate links preserved; no unauthorised cross-user access; supports history, status tracking and the single operator queue; logical entities are distinct from any provider-specific schema. Schema details are architecture-stage (O-37). No tables are created | VERIFIED |
| D-092 | Photo privacy (F4) | Report photos are private: visible to the owning resident and to authorised operators only. No public photo bucket and no publicly accessible permanent image address in the first version | VERIFIED |
| D-093 | Photo processing baseline | At most 1,600 pixels on the longest side; normalised to JPEG; target of at most 2 MB per stored photo; one to three photos per report. These are provisional engineering targets to be validated with representative photos and compression tests before they become acceptance thresholds. If a photo exceeds the target: attempt resizing or compression; keep enough detail to identify the issue; if no acceptable image results, explain and let the resident choose another photo. Photos are never silently discarded or degraded beyond practical usefulness | PROPOSED (provisional values; O-11) |
| D-094 | Photo metadata | Embedded metadata, including location data, is removed from the stored copy and from the copy sent to the AI provider. The report's explicit location is kept separately. Identifying details may remain visible in the image; further redaction is subject to the privacy review (O-29) | VERIFIED |
| D-095 | AI relay (F5) | A provider-independent server-side relay; the application never calls the AI provider with an embedded secret key. The relay: (1) authenticates the resident; (2) authorises the request; (3) enforces the attempt limit; (4) accepts only the intended photo; (5) removes or verifies removal of embedded metadata; (6) prevents unnecessary personal information being sent; (7) sends a controlled classification instruction; (8) accepts only one of the six categories or No Suggestion; (9) enforces the 10-second timeout; (10) validates the provider response; (11) returns a safe, predictable response; (12) handles provider and network failures; (13) avoids unnecessary persistence of submitted image copies. Limits as in D-060 and D-061. Provider replacement should be reasonably straightforward. Shortlist unchanged (D-068). Neither provider is integrated or activated | VERIFIED (design) · UNCONFIRMED (provider, model, cost; mechanism details O-36) |
| D-096 | AI budget (F6) | No spending ceiling is approved. TBD is neither zero nor unlimited. Before any paid integration: verify current pricing; verify input-image accounting; estimate classification and description costs; define an approved ceiling; identify hard spending controls and their limits; decide how the application behaves when the budget is exhausted; verify provider privacy and retention terms. No billing, credits or paid requests without explicit approval. D-066 remains in force; privacy is never relaxed to avoid spending | UNCONFIRMED (O-27) |
| D-097 | Geographic scope (F7) | Reports are accepted from anywhere and all enter one simulated municipal operator queue. Each report carries its location information; operators see the location and any coordinates. The demonstration may use reports from one neighbourhood. No submission boundary is enforced. Reports are not forwarded to real municipalities. Routing by geographic area is a future-release capability | VERIFIED |
| D-098 | Maps | C-07 stays Should. The provider is not chosen (O-34). The core submission workflow needs no maps infrastructure; manual location entry stays available when permission is denied or positioning is unavailable | VERIFIED (scope) · UNCONFIRMED (provider) |
| D-099 | Application architecture (F8) | Built with Flutter and Dart, with separation between presentation, application logic, and data access and external integrations; supports role-based navigation, testing, maintainability and localisation. Libraries are not chosen (O-33). Recommendations already written in `ARCHITECTURE.md` are not decisions. A decision record is written once a selection is approved | VERIFIED (principles) · UNCONFIRMED (libraries) |
| D-100 | Network failure (F9) | Without a usable connection: a clear connection-error state with an accessible Retry; unavailable data is never shown as current. If submission fails: the entered data and selected photos stay available while the session is active; the failure is explained; the resident can retry; the form is not cleared before a confirmed submission | VERIFIED |
| D-101 | Duplicate-submission prevention | Each logical submission uses a stable client-generated identifier or equivalent. A retry after a timeout never creates a second report or duplicate initial history entries | VERIFIED |
| D-102 | Offline scope | Persistent offline drafts and queued background submission remain C-30 (Could). In the first version an unsaved form may be lost if the application is closed or terminated; this is communicated and tested. Photo-upload, partial-request and interrupted-submission behaviour is defined in technical design (O-37) | VERIFIED |
| D-103 | Account deletion and retention (F10) | No option is selected; C-14 stays pending. An approach that may be evaluated, not approved: delete or deactivate the account; remove or anonymise personal information where appropriate; preserve necessary report records and audit integrity where justified; prevent retained information from identifying the deleted user. Replacing the display name with "Deleted user" is not necessarily sufficient: photos, descriptions, locations, history and relationships may still identify a person. To evaluate first: (1) privacy requirements and legal obligations; (2) what must be deleted; (3) what may need to be retained; (4) how retained records are anonymised; (5) report photos; (6) pending and completed reports; (7) consistency of duplicate links; (8) active sessions and authentication identities; (9) how deletion is completed and verified; (10) first version or later release. Retention periods are TBD (O-30, O-38) | UNCONFIRMED (O-06 to O-09) |
| D-104 | Platforms (F11) | Android and iOS. Confirmed test environments: Android emulator and iOS simulator; physical devices are not assumed (O-35). The repository's iOS deployment target is 15.0; Android follows the existing Flutter configuration. Minimum versions change only for an approved technical reason | VERIFIED |
| D-105 | Camera testing | Gallery-based image selection is used for simulator testing. Camera-specific tests that need hardware or supported test infrastructure are documented. Physical-camera behaviour is never claimed as fully verified from simulator tests alone | VERIFIED |
| D-106 | Running costs | No zero-cost claim until services and limits are confirmed. Backend, AI, storage, notification and maps costs are evaluated separately | VERIFIED |
| D-107 | Security and engineering principles | Trusted server-side permission checks with least privilege; no self-promotion to operator; valid status transitions enforced; audit history preserved; no silent overwrites; no duplicate reports from repeated submissions; private, per-photo authorised access; metadata removed from stored and AI copies; AI secrets server-side, inputs and outputs validated, usage limits enforced, manual fallbacks kept, no unnecessary personal data sent to AI providers; network failures handled, unfinished forms preserved within the session, understandable and accessible errors; major decisions documented; maintainable by two developers; no premature enterprise infrastructure | VERIFIED |

### Decisions that need a decision record once approved (none written yet)

| Candidate record | Depends on |
|---|---|
| Backend platform | O-17, O-20 |
| AI provider and model | O-16, O-27, O-28 |
| AI relay design and attempt-limit enforcement | O-36 |
| Authorisation, status-transition enforcement and concurrency control | O-37 |
| State management, routing and supporting libraries | O-33 |
| Photo pipeline: processing, storage, metadata removal | O-11 |
| Idempotent submission and upload recovery | O-37 |
| Maps provider (only if C-07 is scheduled) | O-34 |
| Account deletion and data retention | O-06 to O-09, O-30, O-38 |

## Round G — Quality, success metrics, constraints, delivery (answered 2026-11-12)

All numeric values in this round are acceptance targets awaiting testing. None is a
measured result or a claim about existing performance.

| ID | Topic | Decision | Status |
|---|---|---|---|
| D-108 | Course-demonstration success metrics (G1) | (1) Easy reporting: time from opening New Report to the submission confirmation, median ≤ 90 seconds over 10 timed trials before the final demonstration. (2) Complete reports: 100% of successfully submitted reports contain all required fields (automated validation and test cases). (3) Visible follow-up: 100% of operator status changes are recorded and visible to the resident with timestamps (scripted end-to-end scenarios). (4) Localisation: 100% of interface strings on Must-have screens exist in English, Arabic and Hebrew (localisation checks and screen reviews). (5) Accessibility: 100% of the approved, applicable accessibility criteria verifiably tested on Must-have screens (testing with documented evidence) | VERIFIED (targets; not yet measured) |
| D-109 | Reporting-time measurement rules | Timing starts when the resident opens New Report and stops when the confirmation appears. Already signed-in resident; predefined representative issue scenario; includes category selection, location entry and form interaction; record whether camera/gallery selection and permission dialogs are included; identical conditions when comparing; record every individual duration; specify test device, network conditions and photo source. Ten controlled trials never support a claim that all users can report within 90 seconds | VERIFIED |
| D-110 | The 48-hour first status update | A proposed future real-world operational objective for a municipal deployment. Not a guaranteed service level and not a course success target. The first version records the submission time and the time of the first operator update so the elapsed time can be measured; it promises no municipal response within 48 hours. Other real-world measures (avoided follow-up calls, fewer duplicates) are future evaluation opportunities with no invented outcomes | VERIFIED |
| D-111 | Performance and reliability targets (G2) | On a documented reference network of at least 10 Mbps download and 2 Mbps upload: My Reports usable ≤ 3 seconds after sign-in; submission with one photo ≤ 10 seconds; with three photos ≤ 20 seconds; visible feedback after interaction ≤ 300 milliseconds; if automatic location gives no usable position within 10 seconds, offer manual entry; if a server request gets no response within 15 seconds, show an actionable error with Retry; latest status visible ≤ 5 seconds after opening or refreshing My Reports; no crashes in five consecutive scripted end-to-end runs | VERIFIED (provisional targets; not yet measured) |
| D-112 | Performance measurement rules | For each test record: device or emulator configuration; operating system and application build; network conditions; dataset size; photo sizes where applicable; actual results; and distinguish successful responses from timed-out or failed ones. Repeatable measurements, never a single favourable result. The PRD states how each target is evaluated | VERIFIED |
| D-113 | Timeout precedence | The AI classification limit stays 10 seconds per attempt; the 15-second general limit never overrides it. The submission target measures submission itself and excludes any separate AI wait unless the test scenario says otherwise | VERIFIED |
| D-114 | AI evaluation dataset (G3) | 120 photographs: 20 labelled photographs for each of the six categories. Photographs are taken by the team or obtained from sources with appropriate usage rights; the source and licence of each is recorded. No fabricated photographs, labels or results. Personally identifying content is avoided unless necessary, lawful and appropriately handled | VERIFIED |
| D-115 | Labelling procedure | Both students label independently; labels are compared; disagreements discussed; unresolved disagreements recorded; exclusions documented with reasons. Difficult images are never excluded because the model performs poorly on them. The same set is used when comparing providers | VERIFIED |
| D-116 | Accuracy target | Provisional: at least 80 correct classifications out of the 100 photographs in the five named categories (Road and potholes, Streetlights, Sidewalks, Waste and illegal dumping, Damaged public property). The Other category is evaluated and reported separately | VERIFIED (provisional target) |
| D-117 | Evaluation reporting | Report: overall accuracy across six categories; accuracy on the five named categories; per-category accuracy; confusion matrix; No Suggestion rate; invalid-output rate; model failure or timeout rate; resident acceptance or correction rate when suitable testing data exists. Calculation rules are defined before testing. Invalid outputs and No Suggestion responses are never silently omitted. Service reliability is reported separately from classification correctness. The benchmark is never presented as proof of production-level reliability | VERIFIED |
| D-118 | Provider comparison | Gemini API and Claude API (vision-capable Haiku model) are compared on the same approved set with comparable prompts; actual results and costs are recorded. Model versions are TBD. No provider is chosen before the evidence is reviewed and the team approves | VERIFIED (method) · UNCONFIRMED (models, provider) |
| D-119 | Description length (G4.1) | Optional; at most 500 characters; validated consistently; the limit is explained in the interface; AI-generated descriptions respect it; user-entered content is never silently truncated | VERIFIED |
| D-120 | Manual location validation (G4.2) | Manual location text must be meaningful and non-empty. Empty or whitespace-only input is rejected. A minimum character count is not treated as proof of validity. The interface guides the resident to give a recognisable location: street or address, landmark, named public place, or other sufficiently descriptive information, and shows clear instructions when the text is insufficiently descriptive. A typed location is never described as geographically verified unless a verification process exists. No address-lookup service without approval. Exact algorithmic criteria: O-31 | VERIFIED (behaviour) · UNCONFIRMED (criteria) |
| D-121 | Replacing the first photo (G4.3) | (1) The AI suggestion tied to the previous first photo is cleared. (2) Any late AI response for the previous image is ignored. (3) A category the resident selected manually is preserved. (4) The replacement is classified only if an attempt remains and the resident has not selected a category manually. (5) Never more than two classification attempts per report; replacing photos neither resets nor bypasses the limit. Each AI request is tied to the photo or form state it belongs to, so an outdated response cannot overwrite newer information | VERIFIED |
| D-122 | AI description behaviour (G4.4) | C-25 stays Should. It uses the first selected photo; is available only when AI suggestions are enabled; is covered by the AI explanation and user-control requirements (D-064); runs only on the resident's explicit request; uses the selected application language; can be reviewed, edited, accepted or rejected; never exceeds 500 characters; never invents unsupported visual details. At most two description requests per report, separate from the two classification attempts, and not bypassable by changing photos or retrying. With AI disabled or unavailable the resident can submit with an empty or manual description | VERIFIED |
| D-123 | Testing strategy (G5) | **Logic tests:** form validation; category validation; status transitions; role permissions; AI response validation; AI failure fallback; AI request limits; photo-replacement race conditions; idempotent submission; concurrent operator updates. **Screen tests:** all Must-have screens; three languages; LTR and RTL; 200% text scaling; accessible labels; error and loading states; reduced motion where testable; reduced-transparency alternatives where applicable. **End-to-end tests** on the Android emulator and iOS simulator, covering at least: authentication; report creation; photo selection; AI suggestion or manual fallback; location; submission; operator review; status change; resident history visibility; rejection with a mandatory reason. **Authorisation and security tests:** no access to other residents' reports; no operator actions by residents; no self-modification of roles; invalid transitions rejected; history not arbitrarily changeable; no unauthorised photo access; no AI credentials in the application; AI responses validated. **Privacy checks:** metadata removed from stored and AI-submitted images; AI opt-out works; no unnecessary personal data in AI requests; photos not reachable through public addresses. **Independent reviews** before PRD submission and before release readiness: an ECC security review where available and an independent requirements and architecture review, naming the skills and agents actually invoked and recording failures and unresolved findings | VERIFIED |
| D-124 | Automated coverage | Provisional target: at least 80% automated coverage of testable business-logic code. The measurement tool and calculation method are specified at implementation planning. It does not replace behavioural, integration, end-to-end, security or accessibility testing, and is never claimed before tests have run | VERIFIED (provisional target) |
| D-125 | Simulator limitations | Any test that needs physical hardware or cannot be completed reliably in simulation is documented. Simulator-based accessibility inspection is used where supported; full physical-device screen-reader verification is never claimed without evidence | VERIFIED |
| D-126 | Team responsibilities (G6) | Not assigned. The feature-based split (resident reporting; operator workflow; shared authentication, translations, testing and documentation) is only a proposal. The PRD's Section 1 table shows the allocation as TBD until the team approves one | UNCONFIRMED (O-01) |
| D-127 | PRD schedule (G7) | Deadline: Saturday 28 November 2026, submission time unconfirmed. Internal target: submit by Thursday 26 November 2026. Planning targets: 12–14 Nov finish discovery and approve the baseline; 15–19 Nov draft Sections 1–9 with cited competitor research; 18–21 Nov draft Sections 10–15, diagrams and the nine wireframes; 22–24 Nov quality gates, independent review, team review; 25–26 Nov corrections, PDF generation and verification, submission preparation; 27 Nov contingency. Schedule risks are escalated when progress differs from plan | VERIFIED |
| D-128 | Final project and demonstration dates | Unknown; not to be invented. The implementation roadmap stays milestone-based | UNCONFIRMED (O-05) |
| D-129 | Must-first strategy (G8) | A complete, tested end-to-end Must-have workflow comes before any Should-have feature. Proposed later sequence (not an authorisation to implement): architecture and foundation; authentication and role authorisation; resident report creation; photo and location handling; operator workflow; status history and tracking; AI classification with manual fallback; three-language localisation and accessibility verification; security, reliability and end-to-end testing; Should-have features if time remains | VERIFIED (strategy) · PROPOSED (sequence) |

### Risk register approved in Round G

| ID | Risk | Mitigation |
|---|---|---|
| RISK-1 | Scope and schedule: fifteen Must-have features may be challenging for two students | Complete and verify the Must-have workflow before optional functionality |
| RISK-2 | Academic approval: the FixMyCity proposal is still pending | Keep unresolved academic dependencies visible; obtain approval when possible |
| RISK-3 | Limited primary research: no interviews with potential users | Use reputable public evidence; disclose the absence of primary research; hold three short interviews if possible, inventing nothing |
| RISK-4 | AI privacy and budget: budget and provider undecided while privacy rules constrain acceptable service tiers | Verify provider terms; approve a budget; keep manual reporting as the fallback |
| RISK-5 | Unselected backend may delay implementation | Decide before backend work begins; use temporary test doubles only where appropriate |
| RISK-6 | Hardware testing gaps: simulators do not fully represent physical camera and accessibility behaviour | Document limitations; seek suitable physical devices |
| RISK-7 | Multilingual complexity: three languages and RTL increase interface and testing work | Build localisation in from the start; test every Must-have screen in every language |
| RISK-8 | External service unavailable, paused or rate-limited during the demonstration | Verify readiness before the demonstration; document recovery behaviour; keep a recorded demonstration as a contingency |

Documenting these risks does not make the system production-ready.

### Classification of open items (requested in Round G)

| Class | Meaning | Items |
|---|---|---|
| 1 | Must be resolved before the PRD is finalised for submission (the draft may show them as TBD) | O-01, O-06 (priority of C-14 only), O-31, O-39, O-40, O-42, O-43, O-44, O-45 to O-51, O-53 to O-55 |
| 2 | May stay open, disclosed in PRD Section 15 | O-04, O-07 to O-09, O-11, O-29, O-30, O-35, O-38, O-41, O-52, O-57 |
| 3 | Technology choices needed before implementation | O-16, O-17, O-27, O-28, O-33, O-34, O-36, O-37 |
| 4 | Academic clarifications needing lecturer confirmation | D-006 (proposal approval), O-02, O-03, O-05, O-20 |
| 5 | Research and wording done while drafting, not decisions | O-56 |

This table was revised on 2026-11-12 after the independent review below (O-01 wording,
O-06 and O-31 moved to class 1, O-45 to O-57 added).

## Independent consistency review (2026-11-12)

One read-only reviewer (the ECC `architect` agent) checked Rounds A to G and returned 20
findings. Those not already covered by O-39 to O-44 are recorded here as open items. The
"proposed answer" column is a recommendation awaiting the team's approval, not a decision.

| ID | Gap found | Proposed answer (PROPOSED) |
|---|---|---|
| O-45 | AI attempts: is a replacement first photo classified automatically or on request; when is the manual retry offered; first photo removed so the second becomes first; behaviour during a C-09 edit (D-060, D-061, D-075, D-121) | Attempt 1 is the automatic request for the first photo first added. Attempt 2 is always started by the resident, and is offered only when an attempt remains, the resident has not chosen a category manually, and either the first attempt gave no usable suggestion or the first photo changed. A removed first photo counts as a change. The per-report limit carries into edits |
| O-46 | Camera permission denied, or camera and photo-library access both denied, while a photo is mandatory (D-047) | Camera denied: choosing from the gallery stays available. Both unavailable: the form explains that a photo is required and how to allow access in the device settings; a report cannot be submitted without a photo |
| O-47 | Must-level statuses Duplicate and Withdrawn depend on Should-level features C-22 and C-09 (D-043, D-078) | The status model keeps seven statuses. The transitions to Duplicate and Withdrawn exist only once C-22 and C-09 are built; the Must workflow uses the other five. Marking a duplicate always requires a linked report |
| O-48 | A resident edits or withdraws a report that an operator has just moved to In Review (D-034, D-090) | The resident's stale edit or withdrawal is rejected with a message and the current report is reloaded |
| O-49 | The 15-second request limit versus the 20-second three-photo submission target (D-111, D-113) | The 15-second rule applies to a request that shows no response or progress for 15 seconds; an upload that is progressing is not cut off |
| O-50 | "Inaccurate" automatic location has no definition (C-06, D-077) | No accuracy threshold: the resident judges the detected location and can always switch to manual entry |
| O-51 | AI Explanation: effect of declining; where consent is recorded; whether it covers description suggestions (D-064, D-122) | Shown once per account before the first AI use and again whenever AI suggestions are switched back on. Declining switches AI suggestions off in Settings. The wording covers both category and description suggestions |
| O-52 | AI description (Should): no time limit; no rule for output longer than 500 characters (D-122, D-119) | 15-second limit per request. Over-length or invalid output is not shown, counts as a request, and the resident may retry if one remains |
| O-53 | Operator notes outside a status change; whether the resident sees the rejection reason; whether operators see Withdrawn reports; whether operators can delete reports at all (D-031, D-032) | Notes are added only as part of a status change. The rejection reason is shown to the resident. Withdrawn reports stay visible to operators, read-only. Operators cannot delete reports in the first version |
| O-54 | Supported screen sizes and orientation are undefined; some rules say "may" (D-029, D-063, D-072) | Phones in portrait orientation; tablets and landscape are not designed for in the first version. Each "may" becomes a definite requirement at its feature's priority |
| O-55 | Metrics: timeframe tied to an unknown date; accessibility metric counts "tested", not "passed"; timing conditions and reference data size not fixed (D-108, D-109, D-111) | Timeframe: "by the final demonstration milestone (date TBD)". Accessibility: every criterion testable in the available environments passes; untestable ones are listed. Timing run: signed-in resident, gallery photo, permissions already granted, automatic location, AI suggestion accepted. My Reports target measured with 20 reports |
| O-56 | Drafting-time work the register does not hold: vision wording; public evidence for the problem; which existing solutions to compare; email delivery for password reset as an external dependency; notification-permission denial for C-11; empty states; expired sign-in session during a form | Done during drafting with cited sources; behaviours proposed in the draft and flagged for team review |
| O-57 | C-26 (Could) would need other residents' photos or reports, against the data-minimisation and visibility rules (D-028, D-065) | Stays Could, with a note that it needs its own privacy rules before it can be scheduled |

Proposed answers for earlier open items raised by the same check:

| ID | Proposed answer (PROPOSED) |
|---|---|
| O-06 | C-14 as Should, built only after the ten evaluation points in D-103 are decided; otherwise it moves to a later release |
| O-31 | Restate as testable: empty or whitespace-only text is rejected; guidance on what to enter is always shown; no further automated judgement in the first version |
| O-39 | Password of at least 8 characters; a valid email format is required but ownership of the address is not verified before reporting; display name required, 2 to 40 characters, not unique |
| O-40 | Priority values Low, Medium, High, unset by default; operator note at most 500 characters; rejection reason required, 1 to 500 characters, not whitespace-only |
| O-41 | Suggestions: same category, within 100 metres, status Submitted, In Review or In Progress; at most three shown with category, status, distance and submission date only. Linking: the target is a different report that is not itself Duplicate or Withdrawn |
| O-42 | Category correction, priority and duplicate linking are allowed only in In Review or In Progress. Category corrections appear in the resident's history and trigger the Updated marker. Priority is internal and not shown to residents |
| O-43 | The resident owns the report until processing begins; each edit adds a history entry "Edited by resident" with its time; earlier values are not kept. "Original submission preserved" applies from the moment review starts |
| O-44 | Stored on the device: the sign-in session and the language chosen before sign-in. No report data is kept on the device in the first version |
| D-116 | Express the target as at least 80% of the retained photographs in the five named categories. No Suggestion, invalid outputs and timeouts count as incorrect and are also reported separately |

## Baseline approval (2026-11-12)

The team approved the consolidated requirements baseline for PRD drafting, subject to the
corrections below. The approval covers the PRD and its supporting diagrams and wireframes
only. It does not authorise implementation, infrastructure, billable services, commits,
pushes, deployment or Moodle submission. Where a row below differs from a PROPOSED answer
above, this section is the decision.

### Outcome of the proposed answers

| ID | Outcome | Status |
|---|---|---|
| O-45 | Approved as proposed: two-attempt limit; attempt 2 only on the resident's explicit request | VERIFIED |
| O-46 | Approved: camera denial leaves gallery selection available; a report still needs at least one photo | VERIFIED |
| O-47 | Approved: Duplicate and Withdrawn depend on C-22 and C-09 (Should); the Must lifecycle works without them | VERIFIED |
| O-48 | Approved: a resident's stale edit or withdrawal is rejected once operator processing has started | VERIFIED |
| O-50 | Approved: the resident judges the automatic location and can replace it with manual text | VERIFIED |
| O-51 | Approved: declining the AI explanation switches AI suggestions off; manual reporting continues | VERIFIED |
| O-53 | Approved: notes accompany status changes; rejection needs a reason; arbitrary deletion is prohibited | VERIFIED |
| O-55 | Approved: course targets are measured by the final demonstration milestone, whose date is unknown | VERIFIED |
| O-31 | Approved: empty manual-location text is rejected; clear guidance is shown; unverified text is never presented as geocoded | VERIFIED |
| O-40 | Approved: priority Low, Medium, High; operator notes and rejection reasons limited to 500 characters | VERIFIED |
| O-42 | Approved, conditional on the Should features: category correction, priority and duplicate linking need a report in review; priority is not shown to residents | VERIFIED |
| O-44 | Approved: the device keeps the sign-in session and the selected language as needed; no persistent offline report drafts are introduced | VERIFIED |
| O-06 | C-14 (account deletion) is Should-have; its implementation stays blocked by the open privacy and retention decisions (O-07 to O-09, O-38) | VERIFIED (priority) · UNCONFIRMED (details) |
| O-56 | Approved: drafting-time research and wording, flagged in the PRD for team review | VERIFIED |
| D-116 | Proposed rewording rejected. The target stays at least 80 correct out of the 100 photographs in the five named categories; Other is reported separately. No Suggestion, invalid outputs and timeouts count as incorrect. Valid exclusions are defined before the evaluation runs; exclusions and labelling disagreements are recorded. If exclusions change the denominator, the actual denominator is reported and the 80/100 target is not claimed without a valid comparable test. Difficult examples are never discarded because a model does badly on them | VERIFIED (provisional target) |
| O-43 | Modified. A resident's edit keeps the original submission history and adds a timestamped history entry naming the fields changed, with previous and new values for editable structured fields. Earlier values are never silently overwritten. Handling of replaced photos and historical media copies is an open technical and privacy design question | VERIFIED (rule) · UNCONFIRMED (replaced photos) |
| O-39 | Not finalised. Whether the email address must be verified is UNCONFIRMED and is decided after evaluating account ownership, verification, password recovery and misuse risks. Password of at least 8 characters and display name of 2 to 40 characters may appear in the draft as provisional requirements only, to be reviewed against the selected authentication service and security guidance | PROPOSED (password, display name) · UNCONFIRMED (email verification) |
| O-49 | Refined. Four separate limits: AI classification 10 seconds (confirmed); general server request 15 seconds (provisional); upload inactivity; upload overall duration. A progressing upload does not fail merely because 15 seconds have passed, and it cannot stay active indefinitely. Upload-specific values are UNCONFIRMED until the upload design and representative network tests exist | VERIFIED (principle) · UNCONFIRMED (upload values) |
| O-54 | Not finalised. Portrait is the primary design and evaluation orientation. Landscape behaviour and any orientation lock are UNCONFIRMED pending an accessibility and supported-device review. Portrait-only operation must not be forced silently | UNCONFIRMED |
| O-01 | Responsibility split stays TBD; the PRD shows the table with TBD; mandatory before the final PDF | UNCONFIRMED |
| O-01 (2026-11-17) | Fadel Abu Shaen: Resident side. Saeed Khoury: Municipal Operator side. Both: testing and translations | VERIFIED (team answer, 2026-11-17) |

O-41, O-52 and O-57 were not put to the team for approval and remain PROPOSED.

### Open decisions by when they must be resolved

| When | Items |
|---|---|
| Before the PRD is submitted | O-03 (submission time); the team's confirmation of the drafting proposals listed in PRD Section 15 |
| Before implementation | O-04, O-11, O-16, O-17, O-27, O-28, O-29, O-30, O-33, O-35, O-36, O-37, O-38, O-39 (email verification), O-49 (upload limits), O-54 (orientation) |
| Before a specific Should or Could feature | O-06 to O-09 (C-14); O-34 (C-07); O-41 (C-12, C-22); O-43 replaced photos (C-09); O-52 (C-25); O-57 (C-26) |
| Pending the lecturer | D-006 (proposal approval); O-02 (interviews); O-03 (submission time); O-05 (project and demonstration dates); O-20 (technology restrictions, AI requirement) |

### Stage D record

The nine wireframes approved in D-086 were generated on 2026-11-12 as greyscale SVG files
under `docs/product/wireframes/` (WF-01 to WF-09) as part of the PRD draft.

## Guest mode and public reports (team decisions, 2026-11-17)

| ID | Decision | Status |
|---|---|---|
| D-130 | The application opens without an account (guest). A guest can browse the app pages, the six categories, Settings (language) and the public report list | VERIFIED (team) |
| D-131 | Sign-up or sign-in is requested when a guest presses New Report; the report form opens only for a signed-in Resident. Operators sign in from the same entry point | VERIFIED (team) |
| D-132 | Reports become publicly visible in a "City Reports" list, to guests and signed-in users | VERIFIED (team); reverses the earlier "reports are private" rule for the fields in D-133 only |
| D-133 | Public fields: category, current status, submission date, street or area (not the exact point) and the description. Never public: photos, exact location, reporter's name or contact details, operator notes, status history | VERIFIED (team) |
| D-134 | The public list is a Must feature (MVP feature 16). The map view stays Should | VERIFIED (team) |
| O-58 | Follow-ups: public notice before Submit (PRD FR-69); street or area = street name without house number, or the neighbourhood (FR-68); Operators can hide a report from City Reports with a reason (FR-70) | VERIFIED (team, "apply all", 2026-11-23) |

## PRD version 1.0 (2026-11-23)

The team approved all recommendations ("apply all"): DP-01 to DP-10 confirmed (DP-04 accepted together with DP-10: Create Account reveals registered addresses, accepted because email verification is not part of this version); in-app simulation notice (FR-71); session end (FR-72, from DP-07); email verification listed as Won't; server-side validation (NFR-S8); daily AI limit per account (NFR-S9, number TBD); consistency fixes from the three reviews. Submission time on 28 November remains open (O-03 / PRD OQ-02).

## PRD version 1.2 (2026-11-26)

Version 1.1 (24 November; DP-11 to DP-13 confirmed, interviews not held, Arabic wireframe wording checked) existed only as a PDF; its content was restored into `PRD.md`. Saeed asked for a submission-ready version and delegated the remaining choices ("make the right decision; ask only critical questions"). Saeed decided the team member's name is written "Fdl Abo Shaheen". Decisions taken in v1.2 (confirmed by Saeed for the team on 2026-11-26, together with NFR-C3; submission closes at 00:00 on 28 November, PRD OQ-02):

- **DP-14 (VERIFIED 2026-11-26):** deleting an account removes sign-in, email address and display name at once; reports, photos and history stay, shown as "Deleted account", until their own 12-month retention ends (FR-74, Must, under C-01; FR-75 self-service deletion, Should, C-14).
- **DP-15 (VERIFIED 2026-11-26; refined the same day after review):** the AI priority suggestion (FR-73) needs the owner's consent twice: at submission (AI suggestions on and the current AI explanation, which names this use, accepted; stored as `aiPriorityAllowed`) and again immediately before the photo is sent (AI suggestions still on and the explanation in force accepted, NFR-V4). If either check fails, no analysis of that photo is made. The suggestion is cleared when the first photo is replaced (AC-28.6 to AC-28.8).
- FR-76 (Should, C-31): City Reports map at street or area level only.
- Corrections from the independent review: FR-20 (unconfirmed submission), AC-19.1/AC-19.2 scope, FR-28/FR-32 wording and data-model attributes, EXT-5 three relay tasks, WF-07/WF-10, OQ-04/OQ-07, stages I-2/I-3/I-5.

## After submission: backend and feature PRDs (2026-12-03)

PRD v1.2 was submitted on Moodle by the team (confirmed by Saeed on 2026-12-03). Course proposal approval is still pending (D-006).

| ID | Topic | Decision | Status |
|---|---|---|---|
| D-135 | Backend platform (replaces D-087) | Firebase: Authentication (email and password), Cloud Firestore, Cloud Storage and Cloud Functions. Blaze plan required; the team creates the project and billing account at setup, with a budget alert. Nothing is created or configured by this decision. Answers PRD OQ-04 for EXT-1, EXT-3 and EXT-4; the address lookup (EXT-10) stays open. PRD v1.2 is not changed. Record: `docs/architecture/adr/0001-backend-firebase.md` | VERIFIED (team, 2026-12-03) · UNCONFIRMED (region) |
| D-136 | Feature PRDs | One feature PRD (ECC PRD workflow) and one spec-kit specification for each of C-01 to C-32, Must features first; English; the spec governs implementation and the feature PRD stays aligned with it; PRD v1.2 and this register remain the source of truth; requirements only until the technical plan stage. Brief: `docs/company/00-brief.md` | VERIFIED (team, 2026-12-03) |
| D-137 | Ownership of acceptance criteria | Each of the 168 acceptance criteria of PRD v1.2 is owned by exactly one feature: the feature whose functional requirement it tests. A user story that spans several features is quoted in each of them, with the owner of each criterion shown. The ownership table is in `docs/product/features/README.md` | VERIFIED (team, 2026-12-03) |
| D-138 | Owner of FR-07 | PRD v1.2 lists FR-07 under both C-02 and C-28. C-28 (languages) owns FR-07; C-02 (profile) references it for keeping a signed-in user's choice. PRD v1.2 is not changed | VERIFIED (team, 2026-12-03) |
| D-139 | Cross-cutting requirements | US-24 and the non-functional requirements of PRD Section 13, which apply to every screen, are owned by one cross-cutting document, X-01 (`docs/product/features/X-01-cross-cutting/PRD.md` and `specs/X-01-cross-cutting/spec.md`). Each feature PRD lists the non-functional requirements that apply to it by reference | VERIFIED (team, 2026-12-03) |
| D-140 | Who may change a display name | PRD v1.2 is inconsistent: FR-06 ("Both") and the permission matrix of Section 4 let an Operator change their own display name, while the SCR-04 screen list says "(Resident only)". FR-06 and the matrix apply: Residents and Operators may change their own display name (C-02). The SCR-04 note is a slip; PRD v1.2 is not edited | VERIFIED (team, 2026-12-03) |

| D-141 | Where the language can be chosen | The language switch is offered on Sign In and in Settings, not on Home. Both use one app-wide setting, so a change in either place applies to every screen at once (FR-07, AC-04.3). This deviates from PRD v1.2 FR-07, which also lists Home; PRD v1.2 is not edited, and C-28 records the deviation. First launch still follows the device language (FR-07) | VERIFIED (team, 2026-12-07) |
| D-142 | "Updated" marker after a Resident's own change | A Resident's own Withdraw (FR-40, C-09) does not create an "Updated" marker. The marker (FR-36) is reserved for status changes made by an Operator | VERIFIED (team, 2026-12-07) |
| D-143 | Leads for C-13 | Saeed Khoury leads FR-65, FR-67 and FR-70 (Guest Home, City Reports, hiding); Fdl Abo Shaheen leads FR-66, FR-68 and FR-69 (sign-in hand-over, public street or area, public-fields notice). Confirms and completes the proposed split in PRD v1.2 Section 1 | VERIFIED (team, 2026-12-07) |

## Operator admin, area scoping and served areas (drafted 2026-12-23)

Issue [#45](https://github.com/saeedkhoury/FixMyCity/issues/45). Fdl Abo Shaheen answered every open question on 2026-12-23. Nothing here is VERIFIED until Saeed Khoury agrees as well. A **served area** is a municipality whose reports FixMyCity accepts; the issues call it a "partner area". Technical record: `docs/architecture/adr/0002-admin-app-and-area-scoping.md` (Proposed).

| ID | Topic | Decision | Status |
|---|---|---|---|
| D-144 | How a served area is defined | A named municipality with a simplified border on the map (a polygon). A report's map position belongs to the area whose border contains it. Reason: more accurate near borders than matching a municipality name from an address, and it does not depend on the address lookup, which is not chosen yet (EXT-10) | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-145 | Where the admin web app lives | Flutter Web in this repository, as its own build, separate from the resident app and the Operator console. Reason: it reuses the existing models, translations and design, and two students maintain one project | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-146 | "Notify me when this area becomes available" | Not in scope for now. The Resident sees a clear message only. Reason: it would store who asked and for which place, and it needs a way to send notifications, which is only a Could (C-11). It can be added later by a new decision | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-147 | Platform Admin role | A new role for the two team members only. It is granted by hand, by a trusted script outside every app, and no screen can grant it. A Platform Admin manages Operators, their areas and the list of served areas, and can **read** the reports of every area, with the same fields an Operator sees (FR-44; never an email address of a Resident, NFR-V3). A Platform Admin cannot change a report in any way: status, notes, hiding, category, priority and links stay with the Operators of the area. Closing an area is the only administrator action with an effect on reports, and the service applies it (D-161). The data notice of FR-71 must say that administrators can read reports | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-148 | What an Operator can see | An Operator sees and changes only the reports of the areas assigned to them, which can be one or several. This covers the list, filters, detail, photos, status changes, duplicates, counts and the Operator map, and is enforced where the data is held (FR-60), not only on the screen. City Reports stays public for everyone, with the fields of FR-67 only | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-149 | Location outside every served area | The Resident is told as soon as the location is set, and the report cannot be submitted. AI analysis does not start for that location. What was already entered stays in the form, and the Resident can choose another location. The message says the place is not available in FixMyCity yet; it does not say "partner", because no real municipality takes part (FR-71). An unrouted report is not accepted, because nobody would handle it | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-150 | Typed location without a map position | FR-15 lets a Resident type a location without any position, so a border check is impossible. In that case the Resident chooses the municipality from the list of served areas; the list includes "My municipality is not listed", which leads to the message of D-149. The choice is the Resident's own statement and is not verified. When a position exists, the position decides. Alternative not chosen: marking the place on a map, which is more accurate but needs the map pin (C-07, Should) first and is harder for some people to use | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-151 | Operator with no areas | The Operator can sign in but sees no reports, with a message that no area is assigned and to contact the team. There is no default area | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-152 | List of served areas cannot be loaded | The form says the location could not be checked and offers Retry. Entries are kept, but the report cannot be submitted until the check succeeds. The server repeats the check at submission, and its answer is final | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-153 | First served areas | Tiberias, Kefar Kanna, Nazareth and Haifa, all simulated with sample data. Kefar Kanna and Nazareth are near each other, which helps to test borders. This answers OQ-10 for the city; it does not mean that any of these municipalities takes part | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-154 | Opening an area | An area can be opened to Residents only when at least one active Operator is assigned to it, so no report waits for nobody. If its last Operator is later disabled or unassigned, the area stays open and the admin web app shows a warning | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-155 | Position wrong near a border | There is no margin around a border. A Resident whose detected position is wrongly outside removes it, types the location and chooses the municipality (D-150). Reason: a margin would let two neighbouring areas claim the same place | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-156 | Report sent to the wrong area | The Operator rejects it with a reason that names the problem (FR-48), and the Resident sends a new report. Reports are not moved between areas | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-157 | Editing a location (C-09) | An edit that would put a Submitted report in another area is refused; the Resident withdraws the report and sends a new one. An edit inside the same area is allowed as FR-39 describes. A report therefore keeps one area for its whole life | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-158 | Removing an Operator | The account is turned off, not deleted. Access ends at once, past status changes and notes stay in the history (FR-59), and the account can be turned on again | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-159 | How a border is entered | A Platform Admin uploads a border file for the area and sees it on a map before saving. Drawing a border in the admin web app is not in scope | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-160 | When this is built | C-33, C-34 and C-35 are Should features. They are built after the Must features of PRD v1.2 work on Firebase (constitution, principle VII) | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |
| D-161 | Closing an area | When a Platform Admin closes an area, it accepts no new reports, and every unfinished report in it (Submitted, In Review or In Progress) becomes Rejected with a fixed reason that its owner sees. The service makes this change, not the administrator, and the history says so. Finished reports do not change, and the area's Operators can still read all of its reports. Opening the area again does not bring rejected reports back (FR-49). An area is never deleted. Alternative not chosen: the area's Operators finish the existing reports | PROPOSED (chosen by Fdl, 2026-12-23; awaiting Saeed) |

**Deviations from PRD v1.2 (which is not edited).** If approved, these decisions change the following statements:

- Section 4: "one simulated municipality" becomes several simulated areas; "A separate Administrator role is not part of this version" is replaced by D-147.
- Section 7.5 (Won't): "A separate web dashboard, and an Administrator role". D-145 and D-147 bring an Administrator role and an admin web app into scope.
- Section 4 (Operator row and permission matrix), FR-43, FR-44, AC-15.1 and D-031: an Operator sees "all reports". D-148 limits this to the assigned areas.
- NFR-S5: a report photo is served "only to its owner and to Operators". It becomes the owner, the Operators of the report's area and Platform Admins (D-147, D-148).
- FR-71: the notice also names administrators and no longer describes one municipality (D-147, D-153).
- FR-15 and FR-17: a typed location also needs a municipality chosen from the list (D-150), and a location outside every served area is refused (D-149).
- FR-39: a location cannot be edited into another area (D-157).
- FR-46, FR-58, D-078, D-080 and D-142: closing an area moves its unfinished reports to Rejected, also from Submitted. The service makes this change, the history names the service instead of a Resident or an Operator, and the owner gets the "Updated" marker (D-161).
- FR-22, FR-52, FR-55 and FR-56: duplicate suggestions, filters, duplicate links and counts cover one area or the Operator's areas (D-148).

Unchanged: no real municipal system is connected, Operators cannot be created from the resident app (FR-05, NFR-S2), and history is never deleted (FR-59).

## Fixes and preparation after Sprint 01 (drafted 2026-12-27)

Choices made while fixing the MVP. PRD v1.2 is not edited.

| ID | Topic | Decision | Status |
|---|---|---|---|
| D-162 | Withdrawing a report that others joined | The oldest open report that joined it becomes the original, and the others move to it, so nobody's problem disappears because one person withdrew | PROPOSED (drafted with Claude Code, 2026-12-27; approving the pull request confirms it) |
| D-163 | Changes made by the service | A history entry made by the service itself, such as D-162, names "Automatic" instead of a person | PROPOSED (drafted with Claude Code, 2026-12-27; approving the pull request confirms it) |
| D-164 | Joining a problem that has just ended | If the chosen problem was finished or changed category in the meantime, the report is kept as a problem of its own. It is never lost and never joined to a finished problem | PROPOSED (drafted with Claude Code, 2026-12-27; approving the pull request confirms it) |
| D-165 | A rejected original with open duplicates | The problem stays in the Operator's list while a joined report is still open | PROPOSED (drafted with Claude Code, 2026-12-27; approving the pull request confirms it) |
| D-166 | Same street | Two street names match when their words match, ignoring words such as "street" in the three languages. House numbers must match when both have one. Names are not translated between languages | PROPOSED (drafted with Claude Code, 2026-12-27; approving the pull request confirms it) |
| D-167 | Progress of a joined report | The owner of a joined report sees the status of the original next to their own, and gets the "Updated" marker when it changes. Their own report is not closed automatically (FR-55) | PROPOSED (drafted with Claude Code, 2026-12-27; approving the pull request confirms it) |
| D-168 | Rotation of a photo | A stored JPEG keeps its rotation and no other hidden data, otherwise phone photos lie on their side. PNG and WebP keep only what is needed to draw them (NFR-V1) | PROPOSED (drafted with Claude Code, 2026-12-27; approving the pull request confirms it) |
| D-169 | Device position | The package `geolocator` 14.2.0 (MIT licence) asks for the position, only when the Resident presses the button. A phone uses its real position; a demo control in Settings answers with a place in Tiberias instead. With a real position the Resident types the street until an address lookup is chosen (OQ-04) | PROPOSED (drafted with Claude Code, 2026-12-27; approving the pull request confirms it) |
| D-170 | How the AI provider is chosen | ADR-0003: no free plan that trains on photos; Claude Haiku 5.5 and GPT-6 Luna are tested first; Gemini only after the team answers the question about users under 18; the best result on the team's own 120 photos wins. OpenAI is added to the D-068 shortlist, as in PRD Section 11.3 | PROPOSED (drafted with Claude Code, 2026-12-27; approving the pull request confirms it) |

## Second submission: editing, map pin (2026-12-29)

PRD v1.2 is not edited.

| ID | Topic | Decision | Status |
|---|---|---|---|
| D-171 | A photo replaced while editing | It is deleted from the server, unless another report still shows it. The history only says that the photos changed. Answers OQ-18 for C-09; the rules for AI comparison (C-26) stay open | VERIFIED (decided by Fdl Abo Shaheen, 2026-12-29; approved by Saeed Khoury with the pull request, 2026-12-30) |
| D-172 | Editing a report that others joined, and AI | When an edit gives a report another category or street, the reports joined to it go on without it, as in D-162; a joined report that becomes another problem leaves its group. A link that an Operator made between unlike reports stays. Editing starts no AI analysis and no duplicate question | VERIFIED (drafted with Claude Code, 2026-12-29; approved by Saeed Khoury with the pull request, 2026-12-30) |
| D-173 | Map service | OpenStreetMap, for the CRM map and for the map pin: no key and no payment. Suitable for a demonstration only; a real roll-out needs its own or a paid map server (`MAP_TILES`). The app loads the map only on Set Location; OpenStreetMap then sees the network address and the part of the map that is looked at. Answers OQ-16 for C-07 | VERIFIED (drafted with Claude Code, 2026-12-29; approved by Saeed Khoury with the pull request, 2026-12-30) |
| D-174 | Pin, street and border | A pin cannot be placed outside the served area. Moving it does not look up the street again (no address lookup yet, OQ-04): a street that was filled in stays and can be corrected. The report stores whether the device or the Resident set the position | VERIFIED (drafted with Claude Code, 2026-12-29; approved by Saeed Khoury with the pull request, 2026-12-30) |
