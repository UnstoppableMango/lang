#!/usr/bin/env bash
# Usage: mark.sh <table> <feature> <subject> <mark>
# Writes the mark into one blank cell of the influence grids, as blanks.sh names it.
# Leaves the table unaligned; the session formats the file once, at Stop.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
file="${TRAITS_FILE:-docs/influences.md}"
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
awk -F'|' -v OFS='|' -v table="$1" -v feature="$2" -v subject="$3" -v mark="$4" '
  /^## / { t = substr($0, 4) }
  !/^\|/ { header = "" }
  /^\|/ && !/^\| *-/ {
    if (header == "") { header = $0; split($0, subjects, "|") }
    else if (t == table) {
      f = $2; sub(/^ *\[/, "", f); sub(/\].*/, "", f); gsub(/^ +| +$/, "", f)
      for (i = 3; i < NF && f == feature; i++) {
        s = subjects[i]; gsub(/^ +| +$/, "", s)
        if (s != subject) continue
        if ($i !~ /^ *$/) { print "not blank: " feature " in " subject > "/dev/stderr"; failed = 2; exit 2 }
        $i = " " mark " "; done = 1
      }
    }
  }
  { print }
  END { if (failed) exit failed; if (!done) { print "no such cell: " table ", " feature ", " subject > "/dev/stderr"; exit 1 } }
' "$file" > "$tmp"
mv "$tmp" "$file"
