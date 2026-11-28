# Setup

- Date: 2026-11-28 (second run, same day)
- Agent tool: Claude Code 2.1.332, headless (`claude -p`), one fresh session and one empty working folder per run
- Model: `claude-opus-5-5`
- Skill: version 1.13.1 before the identifier fix (uncommitted working tree on top of `475a684`), installed at `~/.claude/skills/medical-manuscript-writing`
- Cases: 5 (re-run after the bracketed-choice fix) and the new cases 10 to 15.
- **With the skill:** tools `Read, Glob, Grep, Skill`; the skill was not named in the prompt. It triggered in 5 of 7 runs; not in cases 10 and 11 (see `*-with.trace.json`).
- **Without the skill:** tools `Read, Glob, Grep`, `--disable-slash-commands`.
- Both: `--strict-mcp-config`, no Bash, no web. Same user-level `~/.claude/CLAUDE.md`.
- Graders, blind (`blind-key.json`): Claude (`claude-opus-5-5`, no tools) and OpenAI Codex CLI (default model, read-only). Grades in `grades.json`.
- Command: `run_case.py` per case and condition, then `grade.py RUNDIR evals/evals.json 5,10,11,12,13,14,15`.
- Cost of the runs: USD 1.25 with the skill, USD 0.30 without (grading not included).
