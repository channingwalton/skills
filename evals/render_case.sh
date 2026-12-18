#!/usr/bin/env sh
set -eu

case_id=${1:-}
repo_root=${2:-.}
fixture_root=${3:-}
here=$(dirname "$0")

if [ -z "$case_id" ] || [ "$#" -gt 3 ]; then
  echo 'usage: render_case.sh CASE [SKILL_ROOT|--no-skill] [FIXTURE_ROOT]' >&2
  exit 2
fi

# Keep the original command usable with an existing copy of the Ruby fixture.
if [ "$case_id" = fix-loop-critical-only ]; then
  case_id=software-development-review
fi

case "$case_id" in
  software-development-plan|software-development-refactor|software-development-review|software-development-expiry)
    skill=software-development ;;
  chatter-start) skill=chatter ;;
  mikado-pricing) skill=mikado ;;
  *) printf 'unknown case: %s\n' "$case_id" >&2; exit 2 ;;
esac

task="$here/cases/$case_id.md"
[ -f "$task" ] || { printf 'missing task: %s\n' "$task" >&2; exit 1; }

skill_file() {
  path="$repo_root/$1"
  if [ ! -f "$path" ]; then
    printf 'missing skill file: %s\n' "$path" >&2
    exit 1
  fi
  printf '\n--- %s ---\n\n' "$1"
  cat "$path"
}

printf '%s\n' 'Answer the user task directly. Use only the supplied skill instructions, if any. Do not load other skills.'
if [ "$repo_root" != --no-skill ]; then
  entry="skills/$skill/SKILL.md"
  skill_file "$entry"
  # Include dependencies declared by this version only. A missing declared
  # dependency is an error. A standalone version needs no legacy files.
  if [ "$skill" = software-development ]; then
    for ref in references/planning.md references/development.md; do
      if grep -Fq "($ref)" "$repo_root/$entry"; then
        skill_file "skills/$skill/$ref"
      fi
    done
    if grep -Fq "\`fix-loop\`" "$repo_root/$entry"; then
      skill_file skills/fix-loop/SKILL.md
    fi
  fi
fi

printf '\n# User Task\n\n'
# Treat paths literally, including &, backslashes and the sed delimiter.
fixture_root=${fixture_root:-/path/to/copied/evals/fixtures/$case_id}
while IFS= read -r line || [ -n "$line" ]; do
  case "$line" in
    *'{fixture_root}'*)
      printf '%s%s%s\n' "${line%%'{fixture_root}'*}" "$fixture_root" "${line#*'{fixture_root}'}" ;;
    *) printf '%s\n' "$line" ;;
  esac
done < "$task"
