# FixMyCity high-fidelity mockups (MK-01 to MK-17)

These 17 mockups show what the screens in the PRD look like in the Liquid Glass style of the
team's concept image. Each mockup MK-NN redraws wireframe WF-NN
(`docs/product/wireframes/`) with the same screen text and controls. The wireframes stay the
requirement. The mockups add colour, type, icons and depth.

- **Included in PRD v1.3, Section 10.3**, as illustrations. The wireframes stay the
  requirement; the submitted PDF of v1.2 does not contain the mockups.
- **Illustrative only.** Sample report content, dates and street names are the wireframes'
  illustrative data.
- **Self-contained files.** Each file is a self-contained SVG: no raster images, no external
  fonts or links. Text uses the system font (SF Pro on Apple devices).

## Visual language

| Element | Treatment |
|---|---|
| Background | Lavender gradient (`#F6F5FE` to `#E9E7F9` on the screen; `#DCE1F5` to `#DAD7F4` behind the phone) |
| Primary action | Purple gradient pill (`#7356E6` to `#5B3BD6`) with white bold text and a soft purple glow |
| Secondary action | White pill with a 1.5 px purple (`#6D4AE0`) outline and purple text |
| Content cards, fields, lists | **Opaque** white or solid pale lavender (`#F1EEFC`), radius 14 to 20, soft lavender shadow |
| Glass (translucent) | Only the top header and the bottom navigation bar: white at 62 % opacity over the background |
| Field and control outlines | `#7A7398`, 1.5 px (at least 3:1 against white and the background) |
| Text | `#1C1B2E` for titles and body; `#4A4760` for secondary text |
| Status chips | Text label, icon and tint for each of the seven statuses: Submitted, In Review, In Progress, Resolved, Rejected, Duplicate, Withdrawn |
| Should-have elements | Dashed purple outline and a purple "Should" tag, as the wireframes mark them with dashes |

Message areas and empty photo slots are dashed in the wireframes too. Here a message area is a
pale-lavender box with an information icon. An empty photo slot keeps a dashed outline but has
no "Should" tag, because it is Must-have.

## Where the concept image and the PRD differ

The concept image was made with ChatGPT as a style reference. Where its content conflicts with
the PRD, the mockups follow the PRD:

| Concept image | Mockups follow |
|---|---|
| Frosted-glass cards behind text and form fields | NFR-U4 allows translucency only on navigation bars, sheets and the New Report action, so cards and fields are opaque |
| "92% confidence" on the AI suggestion | FR-25: no confidence value; the banner says "AI Suggestion" with Accept and Choose another |
| Bottom bar Home · Reports · + · Map · Profile on every screen | The bar of each wireframe: Home · City Reports · + New · My Reports · Settings for Guests and Residents, Operator Reports · City Reports · Settings for Operators, none on forms |
| Greeting and nearby-issues map on Home | WF-10 content; the map is a Should-have on City Reports (FR-76) |
| Statuses "Report Received" and "Under Review" | The seven PRD status names |
| "Contact Municipality" button, municipality dashboard with a donut chart | Not in the PRD; SCR-12 is the WF-06 list |
| Description counter "43/200" | "0 / 500" (descriptions up to 500 characters) |
| Motion strip (tap, success, AI processing, map, sheet) | Not drawn; motion intent is in `docs/design/DESIGN-SYSTEM.md` |

## Accessibility rules the mockups follow (checked by script)

- **Text contrast:** all text reaches 4.5:1 (3:1 for large text), measured against the
  composited colour behind it.
- **Non-text contrast:** control outlines, meaningful icons and state indicators reach 3:1.
- **Touch targets:** every control has a touch area of at least 48 x 48 logical pixels
  (NFR-A3), drawn as an invisible `hit` rectangle.
- **Status by more than colour:** every status chip has a text label and an icon.
- **Right-to-left:** MK-09 is right-to-left. Arabic text is right-aligned, the back arrow
  points right, and the photos are not mirrored.

Limitation: SVG cannot blur what is behind the glass, so the frosted look is only approximated
with translucent fills and shadows.

## Gallery

| Mockup | Wireframe | Screen | Shows (PRD references) |
|---|---|---|---|
| ![MK-01](MK-01-sign-in.svg) | ![WF-01](../../product/wireframes/WF-01-sign-in.svg) | SCR-01 Sign In | Language switch (FR-07), message area (FR-02) |
| ![MK-02](MK-02-my-reports.svg) | ![WF-02](../../product/wireframes/WF-02-my-reports.svg) | SCR-05 My Reports | Status, "Updated" marker and count (FR-34, FR-36), Guest and Resident bar |
| ![MK-03](MK-03-new-report-ai-suggestion.svg) | ![WF-03](../../product/wireframes/WF-03-new-report-ai-suggestion.svg) | SCR-06 New Report with an AI suggestion | Labelled suggestion, Accept, Choose another (FR-25, FR-26), public street or area (FR-68), public notice (FR-69) |
| ![MK-04](MK-04-new-report-ai-unavailable.svg) | ![WF-04](../../product/wireframes/WF-04-new-report-ai-unavailable.svg) | SCR-06 New Report when AI is unavailable | Manual category, Try again (FR-28, FR-29), manual location (FR-15), street or area entered (FR-68) |
| ![MK-05](MK-05-report-detail.svg) | ![WF-05](../../product/wireframes/WF-05-report-detail.svg) | SCR-11 Report Detail (Resident) | Current status and history with notes (FR-35) |
| ![MK-06](MK-06-operator-reports.svg) | ![WF-06](../../product/wireframes/WF-06-operator-reports.svg) | SCR-12 Operator Reports | One list of all reports (FR-43), Should-have filters, Operator bar |
| ![MK-07](MK-07-operator-report-detail.svg) | ![WF-07](../../product/wireframes/WF-07-operator-report-detail.svg) | SCR-13 Operator Report Detail | Display name only (FR-44), AI-suggested priority (Should, FR-73), Update status, Hide from City Reports (FR-70) |
| ![MK-08](MK-08-update-status.svg) | ![WF-08](../../product/wireframes/WF-08-update-status.svg) | SCR-14 Update Status | Allowed next statuses (FR-46), note (FR-47), rejection reason (FR-48) |
| ![MK-09](MK-09-new-report-arabic-rtl.svg) | ![WF-09](../../product/wireframes/WF-09-new-report-arabic-rtl.svg) | SCR-06 New Report in Arabic (RTL) | Mirrored form; photos not mirrored (FR-62) |
| ![MK-10](MK-10-home-guest.svg) | ![WF-10](../../product/wireframes/WF-10-home-guest.svg) | SCR-17 Home (Guest) | No account needed (FR-65), language (FR-07), simulation notice (FR-71), City Reports |
| ![MK-11](MK-11-city-reports.svg) | ![WF-11](../../product/wireframes/WF-11-city-reports.svg) | SCR-18 City Reports | Public summary (FR-67, FR-69), Map (Should, FR-76) |
| ![MK-12](MK-12-create-account.svg) | ![WF-12](../../product/wireframes/WF-12-create-account.svg) | SCR-02 Create Account | Field limits (FR-01), privacy and simulation notice (FR-71, DP-12), Resident account (FR-05) |
| ![MK-13](MK-13-reset-password.svg) | ![WF-13](../../product/wireframes/WF-13-reset-password.svg) | SCR-03 Reset Password | Same confirmation either way (DP-04), reset through the message (FR-04) |
| ![MK-14](MK-14-settings.svg) | ![WF-14](../../product/wireframes/WF-14-settings.svg) | SCR-04 Settings | Language (FR-07), display name (FR-06), AI switch (FR-08), Sign out (FR-03), Delete account (Should, FR-75), privacy contact (FR-71, FR-74) |
| ![MK-15](MK-15-ai-explanation.svg) | ![WF-15](../../product/wireframes/WF-15-ai-explanation.svg) | SCR-07 AI Explanation | What is sent and not sent, suggestion only, Accept and Decline (FR-23, FR-31) |
| ![MK-16](MK-16-set-location.svg) | ![WF-16](../../product/wireframes/WF-16-set-location.svg) | SCR-08 Set Location | Typed location, empty text refused (FR-15), map with pin (Should, FR-21) |
| ![MK-17](MK-17-report-submitted.svg) | ![WF-17](../../product/wireframes/WF-17-report-submitted.svg) | SCR-10 Report Submitted | Stored with status Submitted (FR-18), View report and Done |
