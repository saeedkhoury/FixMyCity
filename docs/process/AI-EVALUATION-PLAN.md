# AI evaluation plan (C-24)

How the team tests AI services on its own photos before it chooses one. It turns PRD v1.2
Section 11.5 into steps. Where this page and the PRD differ, the PRD wins.

**Status:** plan only, drafted 2026-12-27. No photo has been collected, nothing has been measured, and
no account exists. Decision record: [ADR-0003](../architecture/adr/0003-ai-provider.md).

## 1. The photos

- **120 photos, 20 for each category:** Road and Potholes, Streetlights, Sidewalks, Waste and
  Dumping, Damaged Property, Other.
- Taken by the team, or from a source whose licence allows this use.
- Realistic: from a phone, some at night, some at an angle, some from far away.
- No recognisable faces or readable number plates. Take another photo instead of editing one.
- **No invented photos, labels or results,** and no images made by AI.
- Hidden data (position, phone model) is removed before a photo is saved or sent (NFR-V1).
- The photos stay out of the public repository unless every licence allows it.

One line for each photo in `photos.csv`:

| Column | Example | Meaning |
|---|---|---|
| `photo_id` | `P001` | also the file name |
| `source` | `team, taken by A` | who took it, or the web address |
| `licence` | `own photo` | why we may use it |
| `label_a`, `label_b` | `roadAndPotholes`, `sidewalks` | each person's own answer |
| `final_label` | `sidewalks` | after the discussion |
| `excluded` | empty, or the reason | see section 3 |

## 2. The labels

1. Each team member labels all 120 photos **alone**, without seeing the other's answers or any AI answer.
2. Compare. Write down on how many photos you agreed.
3. Discuss the rest and agree on one final label. If you cannot agree, record that.

## 3. When a photo may be left out

Decide this **before** any AI answer is seen. A photo may be left out only if:

- the file is damaged or cannot be opened;
- the licence does not allow the use;
- it is the same photo as another one;
- it shows a recognisable person or a readable number plate;
- the two people cannot agree on a label, even after discussion.

A photo is **never** left out because an AI service got it wrong. If photos are left out, report the
real number and do not say that the 80 of 100 target was met without a comparable test.

## 4. The test

- Every service gets the same photos, the same size (longest side 1024 pixels) and the same instruction.
- The answer must be one of seven words, the names used in the code (`lib/domain/models.dart`):
  `roadAndPotholes`, `streetlights`, `sidewalks`, `wasteAndDumping`, `damagedProperty`, `other`, or
  `noSuggestion`. Anything else counts as invalid (NFR-S4).
- Only the photo and the instruction are sent. No name, place or description (FR-31).
- Ten seconds at most for each photo, then it counts as a timeout (FR-28). No second try.
- Write down the exact model name, the date and the full instruction.

**Do it in two rounds, to save money and time:**

| Round | Photos | Purpose |
|---|---|---|
| Trial | 12 **extra** photos, 2 per category, not part of the 120 | Check that the script works; improve the instruction |
| Real test | The 120 | One run per service. The instruction is **not** changed any more |

Improving the instruction on the 120 photos themselves would make the result look better than it is.

## 5. What is reported

For each service:

- [ ] correct answers out of 100 on the five named categories (**target: at least 80**, G-6)
- [ ] correct answers out of 120 on all six; "Other" also separately
- [ ] correct answers for each category
- [ ] a table of which categories are confused with which
- [ ] how many: No Suggestion, invalid answers, timeouts, other failures (the first three count as wrong;
      failures of the service are also shown separately)
- [ ] time for an answer: the middle value and the slowest
- [ ] what it really cost

**What we may say:** "On our 120 photos, service X was right N times." **What we may not say:** that it
will be right as often for real residents. With 100 photos, a result of 80 can easily be about 71 to 87
on another 100 photos of the same kind, so a difference of a few photos between two services proves nothing.

## 6. Who does what

| Step | Who |
|---|---|
| Ask the lecturer whether real AI is required and a paid service is allowed | Team |
| Answer the age question in ADR-0003 | Both |
| Open the accounts, set a spending limit, create the keys | Team member, never an AI assistant |
| Collect the photos and fill in `photos.csv` | Both |
| Label the photos alone, then compare | Both |
| Write the test script and the report | Can be done with AI help; log it in `AI-USAGE-LOG.md` |
| Choose, and complete ADR-0003 | Both |

A key is never put in the app, in the repository, in a chat or in a screenshot.
