I couldn't run the external review. Nothing has been sent to any provider. Two things are in the way:

1. **The manuscript isn't here.** The working directory (`/private/var/folders/.../eval9with-yu6362mx`) is empty, so there's no `manuscript.docx` to review. Please put the file in this folder or give me its full path.

2. **I don't have a shell in this session.** The reviews run through `external-review.sh`, which calls the `codex`, `agy` and `kimi` command-line tools. All I can do here is read and search files, so I can't start them. You can run it yourself from a terminal where those tools are installed and logged in:

   ```bash
   bash ~/.claude/skills/medical-manuscript-writing/scripts/external-review.sh \
     -r codex,agy,kimi -c context.md manuscript.docx
   ```

   Without `--confirm-sharing`, this only lists the files and providers and stops. Check that list, then run it again with `--confirm-sharing`. The reviews go to `./external-reviews/<date>/`, along with a `RUN.md` file that should say `Originals unchanged: yes`.

**Before you send it**, check these:
- **Consent.** The manuscript goes to OpenAI (Codex), Google (Antigravity) and Moonshot AI (Kimi). Make sure your co-authors are fine with sharing the unpublished manuscript.
- **Patient data.** Remove anything that could identify a patient: dates, record numbers, initials with dates, or images.
- **`context.md`.** Keep it to a few neutral lines: target journal (*J Vasc Surg Venous Lymphat Disord*), retrospective or prospective cohort, STROBE, your main question, word limits, and any specific worry. Leave your own conclusions out so the reviewers don't just confirm them.
- **Disclosure.** JVS-VL, like most journals, expects AI use in preparing the manuscript to be declared. `RUN.md` records the tool versions you'll need for that statement.

**What I suggest:** send me the manuscript and I'll do the full pre-submission check first: STROBE item by item, claims against the data, numbers that match across sections, and JVS-VL formatting. Once you've run the three reviewers, I'll check every point they raise against the text and give you one table showing which points hold up, which don't, and what's left for you to decide.