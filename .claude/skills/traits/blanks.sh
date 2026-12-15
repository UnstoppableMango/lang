#!/usr/bin/env bash
# Prints each blank cell of the influence grids as table<TAB>feature<TAB>subject.
# With a feature and a subject, leaves out cells sharing either, so a pick never repeats the last one's.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
awk -F'|' -v feature="${1-}" -v subject="${2-}" '
  /^## / { table = substr($0, 4); next }
  !/^\|/ { header = ""; next }
  /^\| *-/ { next }
  header == "" { header = $0; split($0, subjects, "|"); next }
  {
    f = $2; sub(/^ *\[/, "", f); sub(/\].*/, "", f); gsub(/^ +| +$/, "", f)
    for (i = 3; i < NF; i++) {
      if ($i !~ /^ *$/) continue
      s = subjects[i]; gsub(/^ +| +$/, "", s)
      if (f != feature && s != subject) print table "\t" f "\t" s
    }
  }
' "${TRAITS_FILE:-docs/influences.md}"
