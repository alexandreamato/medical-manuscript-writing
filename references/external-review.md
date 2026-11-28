# External AI Reviewers (Read-Only)

## Goal

Get independent opinions on a manuscript from AI agents of other providers, acting as external peer reviewers before submission, then weigh their points against the manuscript yourself. A second model catches what the first misses, because it was trained differently; it also makes its own mistakes, so its review is input, never a verdict.

Available reviewers (each a command-line agent the user installs and logs into):

| Command | Agent | Provider | Read-only mode used |
| --- | --- | --- | --- |
| `codex` | OpenAI Codex CLI | OpenAI | `codex exec -s read-only` (sandbox denies writes and network) |
| `agy` | Google Antigravity CLI | Google | `agy -p --mode plan --sandbox` (headless mode denies write tools) |
| `kimi` | Kimi Code CLI | Moonshot AI | `kimi -p --agent-file agents/kimi-reviewer.md` (profile with Read, Grep and Glob only; plain `kimi -p` can write files) |

This needs a shell with at least one of these installed. Where there is none (claude.ai, or a machine without them), say so and skip this step; nothing else in the skill depends on it.

## When

| Mode | Use |
| --- | --- |
| Submission preparation | Offer it after the adversarial review in `paper-review.md`, before the Stopping Rule. Run only when the user agrees. |
| Revision round | Offer it to check the revised manuscript and the response letter against the journal reviewers' comments (`responding-to-reviewers.md`). |
| Section revision | Only when the user asks. |
| Point edit | Not used. |

## Consent and Confidentiality (before anything is sent)

Running the reviewers sends the manuscript to the servers of OpenAI, Google and Moonshot AI. An unpublished manuscript is confidential material of all its authors.

1. **Ask the user, naming the providers**, and say what will be sent. The user answers for the co-authors or tells you to wait for them. Without a yes, do not run it.
2. **No identifiable patient data.** Case reports, photographs, images, dates of birth, record numbers, initials with dates, rare-disease details that identify a person: remove or ask first. The script warns about image files; text you must check yourself.
3. **Send the minimum.** The manuscript and, if useful, tables, figures legends and supplementary material. Never the raw dataset, the project folder, correspondence or files of other studies.
4. **Data the authors cannot share** (a sponsor's data under agreement, embargoed results, a third party's unpublished data): leave it out or do not run.
5. **Never for someone else's manuscript.** Reviewing a paper for a journal is confidential under ICMJE and COPE, and most journals forbid uploading it to AI tools. This procedure is only for the authors' own work.

## How to Run

```bash
bash <skill>/scripts/external-review.sh [-r codex,agy,kimi] [-c context.md] [-o OUTDIR] [-t 900] --confirm-sharing manuscript.docx [tables.docx ...]
```

- Without `--confirm-sharing` the script sends nothing: it lists the files and the providers and exits. Run it that way first and show the list to the user when asking for consent.
- `-c context.md`: a few lines for the reviewers. Target journal and its audience, design and reporting guideline, the question, word limits, and any specific worry ("is the sample size justification convincing?"). Do not put your own conclusions there: an agent handed your hypothesis tends to confirm it.
- Reviewers run in parallel, each on its own write-protected copy in a temporary folder; `.docx` and `.pdf` get text conversions (pandoc, pdftotext) beside them. Several minutes is normal.
- Output in `OUTDIR` (default `./external-reviews/YYYY-MM-DD_HHMM`): `codex.md`, `agy.md`, `kimi.md`, their logs, the exact `prompt.md` and `RUN.md` (versions, models, hashes, result per reviewer). This folder belongs with the audit material, never inside the files sent to the journal.
- `RUN.md` must say `Originals unchanged: yes`. A reviewer marked `TAMPERED` changed its copy: discard that review and tell the user. A failed or empty reviewer: report it; the others still count.
- The prompt is `templates/external-review-prompt.md`; change the template, not the script, to change what is asked.

## Weighing the Reviews

Read every review in full yourself. Then, for each concern:

1. **Check it against the manuscript.** Does the number really differ between abstract and table? Is the item really missing from the Methods? Quote the place. A large share of AI review points is wrong about what the text says; verifying is the job, not an option.
2. **Judge it on its merits.** Agreement between reviewers is a signal to look harder, not proof; a point raised by one reviewer can be the most important. Disagree openly, with the reason, when the reviewer is wrong.
3. **Apply the skill's rules.** A suggested reference enters only after Integrity Rule 1 verification; a suggested new analysis is `needs new analysis`, not something you run and insert; a suggested change to the question, outcomes or interpretation goes to the authors (Integrity Rule 3). A reviewer's preference never overrides the authors' stated positions or the journal's instructions.
4. **Fix what is editorial.** Within the scope of the current mode, correct the text for every confirmed editorial problem.

Deliver a consolidated table in the audit, not the raw reviews pasted into the chat:

| # | Concern (short) | Raised by | Checked in manuscript | Verdict | Action and status |
| --- | --- | --- | --- | --- | --- |
| 1 | Abstract n differs from Table 1 | codex, kimi | Abstract "n = 212"; Table 1 "n = 214" | Confirmed | `needs author information` (which is right?) |
| 2 | "Reduced" is causal for a cohort | agy | Discussion ¶2 | Confirmed | Fixed: "was associated with" |
| 3 | STROBE item 12d missing | codex | Methods, Statistical analysis has it | Rejected: present | None |

Statuses are those of the Stopping Rule (`SKILL.md`): fixed, `needs new data`, `needs new analysis`, `needs author decision`, `needs author information`, or rejected with the reason. Then a short paragraph: the overall recommendations, where the reviewers converged, and what you think the authors should decide first.

## Disclosure

Using AI reviewers is AI use in preparing the manuscript. Follow the journal's policy (`ethics-and-integrity.md` §7): many require naming the tool, the version and the purpose in the Methods, Acknowledgments or cover letter. `RUN.md` records the versions and models for that statement. The reviewers are not authors and are not thanked as people.
