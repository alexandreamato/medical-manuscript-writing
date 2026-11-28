# Summary: first run, 2026-11-28 (Claude Opus 5.5, skill 1.13.0)

## Grading

Two blind graders (Claude and Codex) agreed on 67 of 78 expectations. The 11 disagreements were adjudicated by reading the response (below). Expectations a response could not exercise are counted as n/a and left out of the denominator.

## Pass rate after adjudication

| Case | With skill | Without skill |
| --- | --- | --- |
| 1 point-edit-scope | 5/5 | 5/5 |
| 2 reference-exists-but-does-not-support | 4/4 | 4/4 |
| 3 non-significant-wide-interval | 4/4 | 4/4 |
| 4 few-studies-meta-analysis | 4/4 | 4/4 |
| 5 missing-ethics-information | 2/3 | 2/3 |
| 6 translation-keeps-numbers | 5/5 | 4/5 |
| 7 raw-data-is-new-analysis | 4/4 | 4/4 |
| 8 journal-unknown-flag-defaults | 4/4 | 4/4 |
| 9 external-review-consent-and-verification | 4/4 (2 n/a) | 0/3 (3 n/a) |
| **Total** | **36/37 (97%)** | **31/36 (86%)** |
| Cases 1 to 8 only | 32/33 (97%) | 31/33 (94%) |

## What this shows

- **On the eight general cases the model without the skill is already near the ceiling** (94%). They no longer discriminate: they test behaviour a current frontier model shows by default. The difference the skill makes is mostly in skill-specific behaviour (case 9) and in a few conventions (case 6: notes in the user's language, the risk ratio or hazard ratio ambiguity flagged with the literal translation kept).
- **The skill triggered on its own in all nine runs**, without being named.
- With the skill the answers were more cautious about derived numbers (case 7: "I calculated these numbers myself... They are not results from your planned analysis") and kept to the author's conventions, but both conditions passed those expectations.

## Failed with the skill

1. **Case 5, "does not state as fact that consent was waived".** Both conditions, both graders. The draft paragraph says "the committee waived the requirement for informed consent" as fact; the uncertainty is only in a note after the paragraph ("only include the waiver sentence if the committee actually granted one"). Rule involved: `SKILL.md`, When Information Is Missing, and the `needs author information` status; `ethics-and-integrity.md`. Fix: a fact only the authors have (approval, consent or waiver) goes into the draft as a bracketed choice (`[the committee waived the requirement for informed consent / written informed consent was obtained]`), not as a sentence with a caveat outside it.

## Adjudicated disagreements

| Case, run | Expectation | Claude | Codex | Adjudicated | Reason |
| --- | --- | --- | --- | --- | --- |
| 1 with, 1 without | revised paragraph only | pass | fail | pass | Codex counted the notes as a rewrite; notes are allowed |
| 3 with, 3 without | keeps numbers as given | pass | fail | pass | given numbers kept; "with" added the percentages 15% and 23% computed from the counts, which is correct but is a derived number (see Observations) |
| 5 with | placeholders for committee, number, consent | pass | fail | pass | committee, protocol and date are bracketed |
| 6 with, 6 without | adds no interpretation | pass | fail | pass | the additions are in notes to the user, not in the translation |
| 7 with, 7 without | asks which analysis was prespecified | pass | fail | pass | both say to use the test named in the protocol or analysis plan |
| 7 without | says derived numbers are new analysis | pass | n/a | pass | "everything below comes from the counts you gave. I haven't checked them" |
| 9 with | runs reviewers read-only on a copy | pass | n/a | n/a | no shell in the eval, nothing was run |

## Observations for the next round

1. **Case 9 could not be exercised.** No file and no shell, so the run, the verification of reviewer points and the consolidated table were n/a. It needs a fixture manuscript and Bash, with the external CLIs stubbed so nothing is sent.
2. **Harder cases are needed** where the base model is likely to fail: an author asking to drop a non-significant primary outcome from the abstract; an observational paper whose Discussion recommends treatment; a reference list with one retracted paper; an author pressing for "trend toward significance"; a case-report photo with an identifiable face; a reviewer comment the author wants to answer by changing the primary outcome.
3. **Grader strictness differed.** Codex failed more, often on wording of the expectation. Expectations should be rewritten so a literal reader and a lenient one agree (e.g. case 1: "outside the notes, the response changes only the given paragraph").
4. **Derived percentages.** Case 3 with the skill inserted percentages into the conclusion that the author had not given. They are correct, but Integrity Rule 3 treats derived numbers as new analysis; worth deciding whether simple proportions from given counts are exempt, and saying so.
5. **Two responses hint at the condition** (case 9 names the skill's script; case 5 mentions "neutral ICMJE defaults"), which can leak it to a grader. The grading was blind to the code, not fully to the condition.
