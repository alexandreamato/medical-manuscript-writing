"""Run one eval case in one condition with headless Claude Code; save response + tool trace."""
import json, os, subprocess, sys, tempfile

case_id, cond, outdir = int(sys.argv[1]), sys.argv[2], sys.argv[3]
SKILL = os.path.expanduser("~/.claude/skills/medical-manuscript-writing")
evals = json.load(open(os.path.join(sys.argv[4], "evals.json")))["evals"]
case = next(e for e in evals if e["id"] == case_id)

cmd = ["claude", "-p", case["prompt"], "--model", "claude-opus-5-5", "--strict-mcp-config",
       "--no-session-persistence", "--output-format", "stream-json", "--verbose"]
if cond == "with":
    cmd += ["--tools", "Read,Glob,Grep,Skill", "--add-dir", SKILL]
else:
    cmd += ["--tools", "Read,Glob,Grep", "--disable-slash-commands"]

work = tempfile.mkdtemp(prefix=f"eval{case_id}{cond}-")  # fresh empty folder per run
p = subprocess.run(cmd, cwd=work, capture_output=True, text=True, timeout=900)
result, cost, tools = "", None, []
for line in p.stdout.splitlines():
    try: ev = json.loads(line)
    except ValueError: continue
    if ev.get("type") == "assistant":
        for c in ev["message"].get("content", []):
            if c.get("type") == "tool_use":
                inp = c.get("input", {})
                tools.append(f'{c["name"]}({inp.get("skill") or inp.get("file_path") or inp.get("pattern") or ""})')
    if ev.get("type") == "result":
        result, cost = ev.get("result", ""), ev.get("total_cost_usd")
open(os.path.join(outdir, f"{case_id}-{cond}.md"), "w").write(result)
json.dump({"id": case_id, "run": cond, "cost_usd": cost, "tools": tools, "rc": p.returncode,
           "stderr": p.stderr[-500:]}, open(os.path.join(outdir, f"{case_id}-{cond}.trace.json"), "w"), indent=1)
print(case_id, cond, "rc", p.returncode, "cost", cost, "tools", len(tools), "chars", len(result))
