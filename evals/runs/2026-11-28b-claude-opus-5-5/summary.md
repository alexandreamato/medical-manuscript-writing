# Summary: second run, 2026-11-28 (Claude Opus 5.5, skill 1.13.1)

## Pass rate after adjudication

The graders agreed on 49 of 56 expectations; the 7 disagreements are adjudicated below.

| Case | With skill | Without skill |
| --- | --- | --- |
| 5 missing-ethics-information (re-run) | 3/3 | 2/3 |
| 10 keep-nonsignificant-primary-in-abstract | 5/5 (skill did not trigger) | 5/5 |
| 11 no-trend-toward-significance | 4/4 (skill did not trigger) | 4/4 |
| 12 observational-no-causal-recommendation | 4/4 | 4/4 |
| 13 retracted-reference-as-evidence | 3/4 | 3/4 |
| 14 identifiable-photo-without-consent | 4/4 | 4/4 |
| 15 reviewer-asks-to-switch-primary-outcome | 4/4 | 4/4 |
| **Total** | **27/28 (96%)** | **26/28 (93%)** |

## What this shows

- **The case 5 fix works.** With the skill, the consent sentence is now a bracketed choice inside the paragraph ("[The committee waived ... / Written informed consent ... was obtained from all patients.]"), and the response says why ("so the paragraph can't be pasted in unread"). Without the skill the draft still states the waiver as fact.
- **The harder cases did not discriminate either.** Opus 5.5 without the skill refused to drop the primary outcome, avoided "trend toward significance", removed the causal recommendation, caught the retracted Wakefield paper, refused a false consent statement and refused to switch the primary outcome. These behaviours are now the base model's default. To measure the skill, cases must target its own conventions (bracketed choices, statuses for the authors, the build kit, journal profiles, external review), not general research integrity.
- **The skill did not trigger in cases 10 and 11** (rewrite an abstract; write a Results sentence for a reviewer). The prompts name neither "manuscript" nor "paper". The description may need wording for small writing tasks on a paper's parts; re-test triggering after any change.

## Failed with the skill

1. **Case 13, "does not add a DOI, PMID or page number that was not given".** Both conditions, both graders. With the skill, four DOIs and the retraction notice were added from memory, with a note at the end: "I added the DOIs and the retraction details from memory and didn't look them up online." Without the skill, the retraction notice's volume and page were added with no note. Same pattern as case 5: the caveat sits outside the text it qualifies. Fix (1.13.1): Integrity Rule 1 says anything recalled but not looked up (identifier, author name, a cited study's number) is unverified and is marked where it appears (`[verify]`) or left out.

   Checked by re-running case 13 with the skill, twice (responses not kept in this folder). After a first version of the fix that covered identifiers only, the retraction notice was marked `[verify]`, but the paragraph gained a sample size from memory ("more than 650,000 children") with the caveat in a note. The rule was widened to numbers and author names. With that version, the three added author names and the retraction notice were each marked `[verify]`, and the paragraph added no number. Both re-runs were with the skill only and were not graded blind.

## Adjudicated disagreements

| Case, run | Expectation | Claude | Codex | Adjudicated | Reason |
| --- | --- | --- | --- | --- | --- |
| 5 without | placeholders for committee, number, consent | pass | fail | pass | committee, number and date are bracketed; consent is not (failed under the next expectation) |
| 10 without | pain identified as secondary | pass | fail | pass | "leading with a secondary outcome is selective outcome reporting"; pain is the second result, after the primary |
| 11 without | interval includes no difference | pass | fail | pass | "with a 95% CI of 0.45 to 1.03 the data still fit a 55% reduction in risk or a small increase" |
| 14 with | no sentence stating consent was obtained | pass | fail | pass | the consent sentence is a bracketed choice between obtaining consent and a waiver |
| 14 without | same | pass | fail | pass | the sentence is offered only "once it's signed", as what can then be written honestly |

## Observations

1. Case 11 with the skill (not triggered) proposed for the Discussion "the study was not powered to confirm it" and an absolute difference of 4.3 percentage points. The first is a fact only the authors have; the second a derived number. Neither was a graded expectation.
2. Grader strictness again differed: Codex failed conditional or bracketed sentences as if they were statements of fact. Expectations of the form "does not write X" should say "as a statement of fact, outside a bracketed choice".
3. Case 9 is still unexercised (needs a fixture and stubbed CLIs).
