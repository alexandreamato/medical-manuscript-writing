#!/usr/bin/env bash
# External AI reviewers, read-only: send a manuscript to other AI command-line agents
# (OpenAI Codex, Google Antigravity, Moonshot Kimi) and collect their opinions.
# Procedure, consent and how to use the reviews: references/external-review.md.
#
#   bash scripts/external-review.sh [options] --confirm-sharing FILE_OR_DIR...
#
# Options
#   -r LIST              reviewers, comma-separated: codex,agy,kimi (default: every one installed)
#   -c FILE              context for the reviewers (journal, design, guideline, what to focus on)
#   -o DIR               where the reviews go (default: ./external-reviews/YYYY-MM-DD_HHMM)
#   -t SECONDS           time limit per reviewer (default 900)
#   --confirm-sharing    required: the authors agreed to send this text to the reviewers'
#                        providers (OpenAI, Google, Moonshot). Without it the script only
#                        prints what it would send, to whom, and exits.
#   Model overrides by environment: CODEX_MODEL, AGY_MODEL, KIMI_MODEL.
#
# How read-only is guaranteed (three layers; the third does not depend on the reviewers):
#   1. Each reviewer runs in its own read-only mode: codex `-s read-only`; agy `--sandbox`
#      with deny rules for commands, writes, browser and MCP; kimi with agents/kimi-reviewer.md, a
#      profile whose only tools are Read, Grep and Glob (kimi -p alone CAN write files).
#   2. Each reviewer sees only a private, write-protected copy of the files given, in a
#      temporary folder outside the project. It never sees the project folder itself.
#   3. The originals and each copy are hashed before and after. A changed original aborts
#      with an error; a changed copy marks that review as TAMPERED in the run log.
#
# Compatible with the bash 3.2 that ships with macOS.
set -uo pipefail

HERE="$(cd "$(dirname "$0")/.." && pwd)"
PROMPT_TEMPLATE="$HERE/templates/external-review-prompt.md"
KIMI_AGENT="$HERE/agents/kimi-reviewer.md"

REVIEWERS=""
CONTEXT_FILE=""
OUT=""
TLIMIT=900
CONFIRM=0
INPUTS=()

die() { echo "ERROR: $*" >&2; exit 1; }

while [ $# -gt 0 ]; do
  case "$1" in
    -r) REVIEWERS="$2"; shift 2 ;;
    -c) CONTEXT_FILE="$2"; shift 2 ;;
    -o) OUT="$2"; shift 2 ;;
    -t) TLIMIT="$2"; shift 2 ;;
    --confirm-sharing) CONFIRM=1; shift ;;
    -h|--help) sed -n '2,30p' "$0"; exit 0 ;;
    -*) die "unknown option $1" ;;
    *) INPUTS+=("$1"); shift ;;
  esac
done

[ ${#INPUTS[@]} -gt 0 ] || die "give at least one manuscript file or folder (see --help)"
for f in "${INPUTS[@]}"; do [ -e "$f" ] || die "not found: $f"; done
[ -f "$PROMPT_TEMPLATE" ] || die "missing $PROMPT_TEMPLATE"
[ -z "$CONTEXT_FILE" ] || [ -f "$CONTEXT_FILE" ] || die "context file not found: $CONTEXT_FILE"
case "$TLIMIT" in ''|*[!0-9]*) die "-t needs a number of seconds" ;; esac

# Reviewers: the requested ones, or every one installed.
if [ -z "$REVIEWERS" ]; then
  for r in codex agy kimi; do command -v "$r" >/dev/null 2>&1 && REVIEWERS="$REVIEWERS,$r"; done
  REVIEWERS="${REVIEWERS#,}"
fi
[ -n "$REVIEWERS" ] || die "none of codex, agy, kimi is installed"
LIST=""
for r in $(echo "$REVIEWERS" | tr ',' ' '); do
  case "$r" in codex|agy|kimi) ;; *) die "unknown reviewer '$r' (use codex, agy, kimi)" ;; esac
  if command -v "$r" >/dev/null 2>&1; then LIST="$LIST $r"; else echo "skip: $r is not installed" >&2; fi
done
[ -n "$LIST" ] || die "no requested reviewer is installed"
case " $LIST " in *" kimi "*) [ -f "$KIMI_AGENT" ] || die "missing $KIMI_AGENT (kimi would run with write tools)";; esac

provider() { case "$1" in codex) echo "OpenAI";; agy) echo "Google";; kimi) echo "Moonshot AI";; esac; }

# Snapshot: only the files given, nothing else from the project.
SNAP="$(mktemp -d "${TMPDIR:-/tmp}/ext-review.XXXXXX")"
cleanup() { chmod -R u+w "$SNAP" 2>/dev/null; rm -rf "$SNAP"; }
trap cleanup EXIT
mkdir -p "$SNAP/base"
for f in "${INPUTS[@]}"; do cp -R "$f" "$SNAP/base/"; done
find "$SNAP/base" \( -name '.DS_Store' -o -name '._*' -o -name '~$*' \) -exec rm -rf {} + 2>/dev/null

# Readable text for reviewers that cannot open Word or PDF files.
find "$SNAP/base" -type f \( -iname '*.docx' -o -iname '*.pdf' \) | while read -r f; do
  case "$f" in
    *.docx|*.DOCX) command -v pandoc >/dev/null && pandoc -t gfm --wrap=none "$f" -o "${f%.*}.docx.md" 2>/dev/null ;;
    *.pdf|*.PDF) command -v pdftotext >/dev/null && pdftotext -layout "$f" "${f%.*}.pdf.txt" 2>/dev/null ;;
  esac
done

FILES="$(cd "$SNAP/base" && find . -type f | sed 's|^\./||' | sort)"
IMAGES="$(echo "$FILES" | grep -iE '\.(png|jpe?g|tiff?|heic|bmp|gif|dcm)$' || true)"

echo "Files the reviewers will read:"; echo "$FILES" | sed 's/^/  /'
echo "Reviewers and where the text goes:"
for r in $LIST; do echo "  $r -> $(provider "$r") servers"; done
[ -z "$IMAGES" ] || { echo "WARNING: images included. Confirm none shows a patient or identifiable data:"; echo "$IMAGES" | sed 's/^/  /'; }
if [ "$CONFIRM" -ne 1 ]; then
  echo
  echo "Nothing sent. Re-run with --confirm-sharing once the authors agree to send this text"
  echo "to the providers above (see references/external-review.md, Consent and confidentiality)."
  exit 2
fi

hash_tree() { (cd "$1" && find . -type f -print0 | LC_ALL=C sort -z | xargs -0 shasum -a 256) | shasum -a 256 | cut -d' ' -f1; }
hash_inputs() { for f in "${INPUTS[@]}"; do if [ -d "$f" ]; then hash_tree "$f"; else shasum -a 256 "$f" | cut -d' ' -f1; fi; done | shasum -a 256 | cut -d' ' -f1; }

ORIG_BEFORE="$(hash_inputs)"
BASE_HASH="$(hash_tree "$SNAP/base")"

[ -n "$OUT" ] || OUT="./external-reviews/$(date +%Y-%m-%d_%H%M)"
mkdir -p "$OUT" || die "cannot create $OUT"
OUT="$(cd "$OUT" && pwd)"

# The prompt: template + file list + optional context.
PROMPT="$SNAP/prompt.md"
{
  cat "$PROMPT_TEMPLATE"
  echo; echo "## Files in your working directory"; echo
  echo "$FILES" | sed 's/^/- /'
  echo; echo "## Context from the authors"; echo
  if [ -n "$CONTEXT_FILE" ]; then cat "$CONTEXT_FILE"; else echo "None given. Infer the design and state your inference."; fi
} > "$PROMPT"
cp "$PROMPT" "$OUT/prompt.md"

# Time limit without GNU timeout (absent on macOS).
run_limited() {
  "$@" & local pid=$!
  ( sleep "$TLIMIT"; kill -TERM "$pid" 2>/dev/null; sleep 5; kill -KILL "$pid" 2>/dev/null ) &
  local w=$!
  wait "$pid"; local rc=$?
  kill "$w" 2>/dev/null; wait "$w" 2>/dev/null
  return $rc
}

review() {
  local r="$1" dir="$SNAP/$1"
  cp -R "$SNAP/base" "$dir"
  chmod -R a-w "$dir"
  local out="$OUT/$r.md" log="$OUT/$r.log" rc
  local text; text="$(cat "$PROMPT")"
  case "$r" in
    codex)
      # Prompt as an argument: a background job's stdin is /dev/null.
      run_limited codex exec -s read-only --skip-git-repo-check --ephemeral -C "$dir" \
        ${CODEX_MODEL:+-m "$CODEX_MODEL"} -o "$out" "$text" > "$log" 2>&1 ;;
    agy)
      # Explicit deny rules: headless agy aborts the whole turn on a tool it would have to
      # ask about, but a denied tool comes back to the model as an error and it carries on.
      (cd "$dir" && run_limited agy -p "$text" --sandbox --print-timeout "${TLIMIT}s" \
        --settings '{"permissions":{"deny":["command(*)","write_file(*)","execute_url(*)","mcp(*)"]}}' \
        ${AGY_MODEL:+--model "$AGY_MODEL"} < /dev/null > "$out" 2> "$log") ;;
    kimi)
      (cd "$dir" && run_limited kimi --agent-file "$KIMI_AGENT" -p "$text" \
        ${KIMI_MODEL:+-m "$KIMI_MODEL"} < /dev/null > "$out" 2> "$log") ;;
  esac
  rc=$?
  local after; after="$(hash_tree "$dir")"
  local state="ok"
  [ "$rc" -eq 0 ] || state="failed (exit $rc; see $r.log)"
  [ -s "$out" ] || state="no output (see $r.log)"
  [ "$after" = "$BASE_HASH" ] || state="TAMPERED: changed its copy of the files; discard this review"
  echo "$state" > "$OUT/.$r.state"
}

START="$(date '+%Y-%m-%d %H:%M:%S %z')"
for r in $LIST; do echo "running $r..."; review "$r" & done
wait

ORIG_AFTER="$(hash_inputs)"
{
  echo "# External review run"
  echo
  echo "- Started: $START; finished: $(date '+%Y-%m-%d %H:%M:%S %z')"
  echo "- Files: $(echo "$FILES" | tr '\n' ' ')"
  echo "- Snapshot hash: $BASE_HASH"
  echo "- Originals unchanged: $([ "$ORIG_BEFORE" = "$ORIG_AFTER" ] && echo yes || echo NO)"
  echo
  echo "| Reviewer | Provider | Version | Model | Result |"
  echo "| --- | --- | --- | --- | --- |"
  for r in $LIST; do
    v="$("$r" --version 2>/dev/null | head -1)"
    case "$r" in codex) m="${CODEX_MODEL:-default}";; agy) m="${AGY_MODEL:-default}";; kimi) m="${KIMI_MODEL:-default}";; esac
    echo "| $r | $(provider "$r") | $v | $m | $(cat "$OUT/.$r.state" 2>/dev/null || echo unknown) |"
  done
} > "$OUT/RUN.md"
rm -f "$OUT"/.*.state
cat "$OUT/RUN.md"
echo; echo "Reviews in: $OUT"
[ "$ORIG_BEFORE" = "$ORIG_AFTER" ] || die "the original files changed during the run; check them"
exit 0
