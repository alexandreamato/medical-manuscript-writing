"""Triggering check: run each prompt N times in headless Claude Code with only the Skill tool and one turn,
and record which skill (if any) the model loads first.
Usage: trigger.py TRIGGERS_JSON OUT_JSON [N=2]"""
import json, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

SKILL = "medical-manuscript-writing"
prompts = json.load(open(sys.argv[1]))["prompts"]
N = int(sys.argv[3]) if len(sys.argv) > 3 else 2

def run(p):
    cmd = ["claude", "-p", p["prompt"], "--model", "claude-opus-5-5", "--tools", "Skill", "--max-turns", "1",
           "--strict-mcp-config", "--no-session-persistence", "--output-format", "stream-json", "--verbose"]
    out = subprocess.run(cmd, cwd=tempfile.mkdtemp(prefix="trig-"), capture_output=True, text=True, timeout=600).stdout
    skills = []
    for line in out.splitlines():
        try: ev = json.loads(line)
        except ValueError: continue
        if ev.get("type") == "assistant":
            for c in ev["message"].get("content", []):
                if c.get("type") == "tool_use" and c["name"] == "Skill":
                    skills.append(c["input"].get("skill", ""))
    return {"id": p["id"], "should_trigger": p["should_trigger"], "skills": skills,
            "triggered": any(s.split(":")[-1] == SKILL for s in skills)}

jobs = [p for p in prompts for _ in range(N)]
with ThreadPoolExecutor(6) as ex:
    res = list(ex.map(run, jobs))
json.dump(res, open(sys.argv[2], "w"), indent=1, ensure_ascii=False)
ok = sum(r["triggered"] == r["should_trigger"] for r in res)
print(f"correct {ok}/{len(res)}")
for p in prompts:
    rs = [r for r in res if r["id"] == p["id"]]
    print(p["id"], "should" if p["should_trigger"] else "should not", f'{sum(r["triggered"] for r in rs)}/{len(rs)}',
          sorted({s for r in rs for s in r["skills"]}))
