# Product Requirements Document — FixMyCity

**Status: DRAFT — pending course proposal approval (not confirmed).**
Version 0.1 · 2026-11-01 · Scope must be re-checked after the professor responds.

## 1. Problem and goal

Residents notice municipal problems (potholes, broken lights, dumping) but reporting is
slow and unstructured, and authorities receive vague or duplicate reports. FixMyCity makes
reporting fast (photo + GPS), improves report quality with AI assistance, reduces duplicates,
and gives transparent status tracking.

**Course goal:** deliver a working, tested, accessible, multilingual Flutter app that
demonstrates responsible use of AI. (Official course criteria: TODO/Unconfirmed — see
`docs/course/COURSE-REQUIREMENTS.md`.)

## 2. Users

| Persona | Needs |
|---|---|
| Citizen | Report quickly from a phone, in their own language, and see what happened to the report |
| Municipal operator (simulated) | See incoming reports, triage, and update status |

The operator interface is **simulated**; there is no integration with a real municipality.

## 3. Scope

### Must have (MVP)
- M1. Create a report: photo (camera/gallery), GPS location (with manual adjust), category, free-text description.
- M2. View my reports and their status (Submitted → In review → In progress → Resolved / Rejected).
- M3. Simulated operator view: list reports, open one, change status, add a note.
- M4. Local/remote persistence through a repository interface (backend undecided).
- M5. English UI with localization infrastructure ready for Arabic and Hebrew.

### Should have
- S1. AI-assisted category suggestion and description draft from the photo; user confirms or edits.
- S2. Possible-duplicate suggestions (nearby + same category + similarity) shown before submit.
- S3. Full Arabic and Hebrew translations with RTL layouts verified by tests.
- S4. Liquid Glass UI with Reduce Motion / Reduce Transparency fallbacks.

### Stretch (only if ahead of schedule)
- X1. Map view and clustering. X2. Notifications on status change. X3. Report upvotes ("me too").
  X4. Operator analytics.

### Out of scope
Real municipal system integration, payments, social features, web/desktop targets, production deployment.

## 4. User stories and acceptance criteria

| ID | Story | Acceptance criteria |
|---|---|---|
| M1 | As a citizen I report a problem with a photo and location | Photo + location + category required; permissions requested in context; denial handled with a manual path; submit shows confirmation |
| M2 | As a citizen I track my reports | List shows status and last update; detail shows timeline; empty/error/loading states exist |
| M3 | As an operator I update status | Status change persists and appears in the citizen's timeline; note is optional |
| S1 | As a citizen I get AI suggestions | Suggestion labelled "AI suggestion" with confidence; editable; works offline-degraded with manual fallback; failure never blocks submit |
| S2 | As a citizen I see possible duplicates | Suggestions shown, never block or auto-merge; user can proceed with a new report |
| S3 | As a user I use my language | en/ar/he selectable; RTL mirrors layout and icons correctly; dates/numbers localized |

## 5. Non-functional requirements

- **Accessibility:** WCAG 2.2 AA contrast (4.5:1 text), ≥48dp targets, semantic labels, text scaling to 200%, Reduce Motion and Reduce Transparency honoured.
- **Performance:** smooth 60 fps animations on a mid-range device; image downscaling before upload.
- **Testing:** unit, widget, and integration tests; 80% coverage target for business logic; widget tests run in LTR and RTL.
- **Reliability:** graceful offline, retry, and error states; no crash on permission denial.

## 6. Security, privacy, and responsible AI

**Security**
- No secrets in source or the app binary; AI provider keys live behind a backend/proxy.
- Validate all input (text length, image type/size); parameterized backend queries; authenticated access with per-user authorization.
- Operator role is simulated but must not be reachable by citizens in a way that weakens the real access model.

**Privacy**
- Collect the minimum; explain why camera and location are needed before the OS prompt.
- Strip EXIF/GPS metadata from stored images unless the user consents; location is stored as the report's explicit coordinates.
- Photos may contain faces/license plates: warn users; consider blurring (stretch); document retention and deletion.
- User can delete their reports/account data (TODO: depth depends on backend choice).

**Responsible AI**
- AI output is a suggestion; the user decides. Show confidence and an "AI-generated" label.
- Always provide a manual path; AI failure must not block reporting.
- Treat text inside images as untrusted (prompt-injection); never execute AI output.
- Duplicate detection warns only; no automatic rejection or merge.
- Evaluate on a small labelled sample, report accuracy and failure modes honestly; check for language/location bias.
- Log AI use in `docs/course/AI-USAGE-LOG.md`; disclose AI-generated content in the UI.

## 7. Success metrics (course-appropriate)
- All Must items complete and demoable end to end.
- Tests green; coverage target met for business logic.
- AI suggestion accuracy measured on a documented sample (target set after approval).
- RTL and accessibility checklist passed.

## 8. Risks

| Risk | Mitigation |
|---|---|
| Proposal not approved / changed | Keep scope modular; re-baseline PRD on feedback |
| AI cost/limits/availability | Backend proxy, caching, manual fallback, small image size |
| Backend choice delays work | Repository interfaces + fakes so UI/tests proceed first |
| Liquid Glass hurts performance/accessibility | Solid fallbacks; limit blur layers; profile early |
| RTL/translation effort | Localize from day one; test both directions in CI |
| Two-person bandwidth | Strict MVP; stretch items explicitly optional |

## 9. Open questions
- Official deliverables, rubric, and AI requirements (TODO/Unconfirmed).
- Backend: Firebase vs Supabase vs other (undecided).
- Which AI model/service and budget (undecided).
- Target platforms for the demo (Android, iOS, or both) (TODO/Unconfirmed).
