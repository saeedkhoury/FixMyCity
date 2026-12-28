# ADR-0003: AI provider for the category suggestion

- **Status:** Proposed (drafted 2026-12-27). **No provider is chosen.** This record fixes how the
  choice is made; the choice itself is added after the test.
- **To be decided by:** Fdl Abo Shaheen and Saeed Khoury, after the test in the
  [evaluation plan](../../process/AI-EVALUATION-PLAN.md)
- **Feature:** C-24 (AI category suggestion)
- **Requirements:** PRD v1.2 FR-23 to FR-32, NFR-P6, NFR-S4, NFR-S9, NFR-V5, Section 11.5; open
  questions OQ-05 and OQ-06; register D-056, D-068, D-095, O-16, O-28

> **Who wrote this.** The comparison was drafted with Claude, a model made by Anthropic, which is one
> of the three candidates. Every fact below comes from the provider's own page, with a link, so that
> it can be checked. The test, not this page, decides.

## Context

The app sends one photo to an external service, which answers with one of six categories or
"No Suggestion". Today this is simulated. PRD Section 11.3 names three candidates: Google (Gemini),
OpenAI and Anthropic (Claude). The PRD requires three things of the service:

1. **Photos are not used to train models** (NFR-V5), on the plan really used.
2. **An answer within 10 seconds** (NFR-P6).
3. **At least 80 of 100 correct** on our own photos (G-6). Nobody can know this without the test.

## What the providers publish (read on 2026-12-27)

| | Google Gemini | OpenAI | Anthropic Claude |
|---|---|---|---|
| Low-cost models that read images | Gemini 3.1 Flash-Lite, Gemini 3.5 Flash-Lite | GPT-6 Luna | Claude Haiku 5.5 |
| Price per 1M tokens, in / out | $0.25 / $1.50 and $0.30 / $2.50 [1] | $0.10 / $0.50 [2] | $0.10 / $0.50 [3] |
| Free plan | Yes, but it **fails NFR-V5** (below) | None found on the pages read | None; minimum purchase $5 [3] |
| Photos used for training | Free plan: yes, and people may read them. Paid plan: no [4] | No, unless the customer agrees [5] | No [6][7] |
| How long data is kept | Paid plan: "a limited period", for abuse checks [4] | Up to 30 days, for abuse checks [5] | Deleted within 30 days; up to 2 years if flagged as misuse [8] |
| People under 18 | **Not allowed** in an app directed at them or likely to be used by them [4] | Only with a parent's or guardian's consent [9] | Allowed with extra safeguards [10] |
| Available in Israel | Yes [11] | Yes [12] | Yes [13] |
| Answer limited to a fixed list | Yes, structured output [14] | Yes, structured output [15] | Yes, structured output [16] |

Speed is not published by any of them, so it is measured in the test.

## What it would cost

An estimate, not a quote. Assumptions: a photo reduced to 1024×768, 500 tokens of instruction and
100 tokens of answer.

| Model | Tokens for the photo | One photo | The 120 test photos | 1,000 photos |
|---|---|---|---|---|
| Claude Haiku 5.5 | 1,036 | $0.0002 | $0.02 | $0.20 |
| GPT-6 Luna | 922 (*) | $0.0002 | $0.02 | $0.19 |
| Gemini 3.1 Flash-Lite | 1,032 (**) | $0.0005 | $0.06 | $0.53 |
| Gemini 3.5 Flash-Lite | 1,032 (**) | $0.0007 | $0.09 | $0.71 |

(*) OpenAI's image page gives the rule for GPT-5.6 Luna; GPT-6 Luna is assumed to be the same.
(**) By Google's general rule; the `media_resolution` setting of Gemini 3 can change it.

If a model "thinks" before it answers, those tokens are paid as output and the cost is higher. Even
ten times higher, the price is too small to decide between them. The smallest amount that can be
paid in advance matters more.

## Decision (proposed)

1. **No free plan that trains on photos.** This excludes the free plan of Gemini.
2. **Test Claude Haiku 5.5 and GPT-6 Luna first.** Both meet NFR-V5 on the published terms and cost
   about the same. D-068 listed only Gemini and Claude; PRD Section 11.3, which is newer, adds OpenAI.
3. **Test Gemini only if the team first answers the age question.** Residents of any age may report a
   pothole, and the PRD sets no minimum age. Google's terms would need the app to be for adults only.
4. **The best result on the test wins.** If two are equal within the limits of 120 photos, take the
   faster one, then the cheaper one.
5. **The key stays on a server.** The app never holds it (D-095).

### Where the server part runs

| Option | Good | Not good |
|---|---|---|
| The demo server on the laptop, key in an environment variable | Works now, no Firebase, no monthly bill | Works only while the laptop is on; the demo server has no real sign-in, so its daily limit protects little |
| A Firebase Cloud Function, key in Secret Manager | The real solution: checks who is asking and counts per account | Needs the Firebase project and the Blaze plan first (ADR-0001) |

**Proposed:** test with a small script on the laptop, show it through the demo server, and move it to a
Cloud Function when Firebase exists. The app does not change, because it only knows the interface.

## Consequences

- **Positive:** the choice rests on our own photos; a provider can be replaced without changing the app.
- **Negative:** somebody must open an account and pay a small amount; 120 photos must be collected
  and labelled by hand by both team members.
- **Not changed:** PRD v1.2. No key, account, package or real AI call is added by this record.

## Still open

- Is real AI required by the course, and is a paid service allowed? `TODO/Unconfirmed`: ask the lecturer.
- Should the app ask for a minimum age? For every provider, under-18 use needs a rule.
- Faces and number plates that may be visible in a photo (OQ-09).
- Prices and terms change: check them again on the day the account is opened.

## References

Read on 2026-12-27.

1. [Gemini API pricing](https://ai.google.dev/gemini-api/docs/pricing)
2. [OpenAI API pricing](https://developers.openai.com/api/docs/pricing)
3. [Claude pricing](https://platform.claude.com/docs/en/about-claude/pricing)
4. [Gemini API additional terms](https://ai.google.dev/gemini-api/terms)
5. [OpenAI: your data](https://developers.openai.com/api/docs/guides/your-data)
6. [Anthropic commercial terms](https://www.anthropic.com/legal/commercial-terms)
7. [Claude vision guide](https://platform.claude.com/docs/en/build-with-claude/vision) (also the image token rule)
8. [How long Anthropic stores an organisation's data](https://privacy.claude.com/en/articles/7996866-how-long-do-you-store-my-organization-s-data)
9. [OpenAI services agreement](https://openai.com/policies/services-agreement/)
10. [Anthropic: organisations serving minors](https://support.claude.com/en/articles/9307344-responsible-use-of-anthropic-s-models-guidelines-for-organizations-serving-minors)
11. [Gemini available regions](https://ai.google.dev/gemini-api/docs/available-regions)
12. [OpenAI supported countries](https://developers.openai.com/api/docs/supported-countries)
13. [Claude supported regions](https://platform.claude.com/docs/en/api/supported-regions)
14. [Gemini structured output](https://ai.google.dev/gemini-api/docs/structured-output)
15. [OpenAI structured outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
16. [Claude structured outputs](https://platform.claude.com/docs/en/build-with-claude/structured-outputs)
