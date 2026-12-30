#!/usr/bin/env bash
# Renders a project with Quarto 2 (q2) and fails unless every page renders
# with no errors. q2 skips a page that has a parse error and continues, so
# its exit status alone does not show a failed page. This script checks the
# summary line, for example "Rendered 6 of 6 files to ... — 12 warnings".
#
# Usage: q2-render.sh <project-dir> [q2 render options...]

set -euo pipefail

dir="$1"
shift

log=$(mktemp)
status=0
(cd "$dir" && q2 render "$@") 2>&1 | tee "$log" || status=$?

summary=$(grep -E '^Rendered [0-9]+ of [0-9]+ files' "$log" | tail -1 || true)
if [[ "$status" -ne 0 ]] \
    || [[ ! "$summary" =~ ^Rendered\ ([0-9]+)\ of\ ([0-9]+)\ files ]] \
    || [[ "${BASH_REMATCH[1]}" != "${BASH_REMATCH[2]}" ]] \
    || grep -Eq '(^|[^0-9])[1-9][0-9]* errors?' <<< "$summary"; then
  echo "::error::q2 did not render all pages of $dir without errors: ${summary:-no summary line}"
  exit 1
fi
