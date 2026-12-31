#!/usr/bin/env bash
# Install k8-skills into the folder your agent reads. Copies text files, nothing else.
#
#   ./install.sh rice-score journey-map     pick skills (Claude Code)
#   ./install.sh --all                      every skill
#   ./install.sh --agent codex rice-score   Codex or Copilot
#   ./install.sh --project rice-score       this project only, not every project
#   ./install.sh --dir path/to/skills --all any other agent
#   ./install.sh --list                     show what is here
#
# A skill you already have is left alone unless you add --force.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
src="$here/skills"
agent=claude; dir=""; all=0; force=0; project=0; names=()

usage() { sed -n '2,11p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; }
need() { [ $# -ge 2 ] && [ -n "$2" ] || { echo "$1 needs a value" >&2; exit 2; }; }

while [ $# -gt 0 ]; do
  case "$1" in
    --all) all=1 ;;
    --force) force=1 ;;
    --project) project=1 ;;
    --agent) need "$@"; agent="$2"; shift ;;
    --dir) need "$@"; dir="$2"; shift ;;
    --list) for d in "$src"/*/; do basename "$d"; done; exit 0 ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
    *) names+=("$1") ;;
  esac
  shift
done

if [ "$all" = 1 ]; then
  names=(); for d in "$src"/*/; do names+=("$(basename "$d")"); done
fi
if [ "${#names[@]}" = 0 ]; then usage; exit 2; fi

if [ -z "$dir" ]; then
  if [ "$project" = 1 ]; then base="$PWD"; else base="$HOME"; fi
  case "$agent" in
    claude) dir="$base/.claude/skills" ;;
    codex|copilot) dir="$base/.agents/skills" ;;
    *) echo "Unknown agent: $agent. Use claude, codex or copilot, or give a folder with --dir." >&2; exit 2 ;;
  esac
fi

# Check every name before copying any, so a typo never leaves half an install.
for n in "${names[@]}"; do
  case "$n" in */*|.*) echo "Not a skill name: $n" >&2; exit 1 ;; esac
  [ -f "$src/$n/SKILL.md" ] || { echo "No skill called $n. Run ./install.sh --list" >&2; exit 1; }
done

mkdir -p "$dir"
added=0; kept=0
for n in "${names[@]}"; do
  if [ -e "$dir/$n" ]; then
    if [ "$force" = 0 ]; then echo "kept   $n (you already have one; --force replaces it)"; kept=$((kept + 1)); continue; fi
    rm -rf "${dir:?}/$n"
  fi
  cp -R "$src/$n" "$dir/$n"
  echo "added  $n"; added=$((added + 1))
done
echo "$added added, $kept kept, in $dir"
if [ "$added" -gt 0 ]; then echo "Start a new session in your agent, then type /${names[0]}"; fi
