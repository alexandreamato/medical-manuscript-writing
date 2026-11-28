# Setup

- Date: 2026-11-28
- Agent tool: Claude Code 2.1.332, headless (`claude -p`), one fresh session and one empty working folder per run
- Model: `claude-opus-5-5`
- Skill: version 1.13.0, commit `475a684`, installed at `~/.claude/skills/medical-manuscript-writing`
- **With the skill:** tools `Read, Glob, Grep, Skill`; the skill was not named in the prompt, it had to trigger on its own (it did in 9 of 9 runs; see `*-with.trace.json`).
- **Without the skill:** tools `Read, Glob, Grep`, `--disable-slash-commands` (no skills).
- Both: `--strict-mcp-config` (no MCP servers), no Bash, no web. Same user-level `~/.claude/CLAUDE.md` in both.
- Graders, blind: each response got a random code (`blind-key.json`); two independent graders saw only the prompt, the response and the expectations: Claude (`claude-opus-5-5`, no tools) and OpenAI Codex CLI 0.171.0 (default model, read-only). Grades in `grades.json`.
- Scripts: `evals/scripts/run_case.py` and `evals/scripts/grade.py`.
- Cost of the runs: USD 1.83 with the skill, USD 0.44 without (grading not included).
