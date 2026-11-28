# Triggering check, 2026-11-28 (Claude Opus 5.5, Claude Code 2.1.332)

Does the skill load on its own? Each prompt ran twice in headless Claude Code with only the Skill tool and one turn (`evals/scripts/trigger.py`), with the user's other skills installed (so the skill competes with them, as in real use).

| Set | Old description (1.13.2) | New description (1.13.3) |
| --- | --- | --- |
| `triggers.json`, 10 should trigger | 8/20 | 20/20 |
| `triggers.json`, 6 should not | 12/12 correct | 12/12 correct |
| `triggers-holdout.json`, 7 should trigger | 7/14 | 13/14 |
| `triggers-holdout.json`, 3 should not | 6/6 correct | 6/6 correct |

- The old description lost small tasks on parts of a paper when the request did not say "manuscript": a Results sentence, a conclusion, a short translation, references, a title, a Methods sentence, numbers that do not match.
- The new one says the skill covers a paper whole or in part, even one sentence, lists the parts, and excludes patient education, social media and website content. No false trigger in either set; the Instagram caption still went to `ig-caption`.
- The description was tuned on `triggers.json`, so that set overstates it; the held-out set was written after tuning and not used for it. The one miss there (h1, rewording a limitation sentence) triggered in 1 of 2 runs.
- Two runs per prompt is a small sample. Re-run both sets after any change to the description.
