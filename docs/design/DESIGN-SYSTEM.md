# Design System — FixMyCity

**Status: DRAFT (Phase 0).** Direction and rules only; no tokens are implemented yet.

## 1. Direction: Apple-inspired Liquid Glass

Translucent, layered surfaces that refract what's behind them, soft depth, and fluid,
physical motion. Flutter has no native Liquid Glass, so it is approximated with
`BackdropFilter` blur, translucent fills, thin specular borders, and spring animations.

Principles: **content first, glass for chrome** (navigation, sheets, floating controls — not for
long text), **feedback on every interaction**, **restraint** (few blur layers), **accessibility
over effect**.

## 2. Tokens (proposed)

| Token group | Notes |
|---|---|
| Color | Neutral base + one accent; semantic colors for status (submitted, in review, in progress, resolved, rejected) and AI-suggestion. Define light and dark. |
| Glass | `blurSigma`, `fillOpacity`, `borderOpacity`, `highlight` (specular edge); three elevations: *thin*, *regular*, *thick*. |
| Type | System fonts with fallbacks for Arabic and Hebrew; support text scaling to 200%. |
| Spacing | 4/8-pt scale. |
| Radius | Large continuous corners (squircle-like where feasible). |
| Motion | Spring curves; durations ~150–350 ms; interruptible and reversible. |

## 3. Components (planned)
Glass app bar, glass bottom navigation, glass sheet/modal, glass card, primary/secondary
buttons, status chip, AI-suggestion banner ("AI Suggestion" label, no confidence value — PRD FR-25), photo capture tile,
location picker, empty/error/loading states, timeline.

### Location check states (C-33, proposed)

Shown on New Report next to the location, and on Set Location. The texts are in
[C-33](../../specs/C-33-partner-areas-coverage/spec.md).

| State | Look | Also |
|---|---|---|
| Checking | Small progress indicator and text | Other fields stay usable |
| Served | Check icon and the area's name | — |
| Not available | Warning icon, message and the action "See available places" | Opaque surface, not glass, because it is text the user must read |
| Municipality missing | Error icon and message under the field | Same look as other missing fields |
| Not checked | Connection icon, message and Retry | Not styled as a refusal: the place may be served |

- **Submit** stays enabled. Pressing it moves to the location and names the problem, as for any other
  missing field.
- **Motion:** the message fades in and the content below moves once, at most 250 ms. No shaking. With
  Reduce Motion it appears at once.
- **Reduce Transparency:** no change, because the surface is already opaque.
- **Colour:** text at least 4.5:1, icon at least 3:1. The icon and the text carry the meaning.
- **Screen reader:** the message is announced when it appears; the focus does not move until Submit
  is pressed.
- **RTL:** icon at the start edge and text aligned to the start. Maps and borders are not mirrored.

## 4. Motion
- Meaningful, short, spring-based; shared-element transitions for photo → detail.
- Interruptible (gestures can cancel mid-animation).
- **Reduce Motion:** replace movement with fades or instant changes (`MediaQuery.disableAnimations`).
- Never animate in a way that delays reporting.

## 5. Accessibility (required)
- Contrast ≥ 4.5:1 for text and ≥ 3:1 for UI components, **measured on the blurred background**, not just the fill.
- **Reduce Transparency / low-contrast fallback:** opaque surfaces with the same hierarchy.
- Touch targets ≥ 48×48 dp; visible focus states; full TalkBack/VoiceOver labels via `Semantics`.
- Text scale up to 200% without clipping; no information by color alone (status uses icon + label).
- Haptics and sounds are optional enhancements, never the only feedback.
- AI suggestions are announced as such to screen readers.

## 6. Localization and RTL
- Languages: English, Arabic, Hebrew. Arabic and Hebrew are **RTL**.
- Use `EdgeInsetsDirectional`, `AlignmentDirectional`, `Directionality`; never hardcode left/right.
- Mirror directional icons (back, chevrons, progress); do not mirror logos, photos, maps, or media controls.
- Verify numerals, dates, and mixed-direction text (e.g., street names, Latin numerals inside RTL).
- Allow ~30–40% text expansion; test long strings.
- Widget tests render key screens in LTR and RTL.

## 7. Performance guardrails
- Limit simultaneous `BackdropFilter` layers; avoid blur over scrolling lists; use `RepaintBoundary`.
- Profile on a mid-range device early; provide a "reduced effects" mode.
- Downscale images before display and upload.

## 8. Review checklist (per screen)
- [ ] Contrast measured over real backgrounds
- [ ] Reduce Motion and Reduce Transparency verified
- [ ] 200% text scale OK
- [ ] Semantics labels reviewed
- [ ] LTR and RTL screenshots/tests
- [ ] Dark mode OK
- [ ] Frame times acceptable on target device

## 9. Open questions
- Exact brand/accent colors and logo (TODO).
- Target devices for performance baseline (TODO).
