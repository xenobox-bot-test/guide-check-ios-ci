#!/bin/bash
set -euo pipefail
log=${1:?log file}
lines=$(mktemp)
trap 'rm -f "$lines"' EXIT
sed -E $'s/^[^\t]*\t[^\t]*\t[^ ]+ //' "$log" > "$lines"

named=$({ grep -oE "^Test [Cc]ase '[^']+' failed|^✘ Test .+ failed after" "$lines" || true; } |
  sed -E "s/^Test [Cc]ase '(-\[)?([^]']+)\]?' failed/\2/; s/^✘ Test (.+) failed after/\1/" | sort -u)
listed=$(awk '/^Failing tests:/ { on = 1; next } on && /^[ \t]+[^ \t]/ { print; next } { on = 0 }' "$lines" | sort -u)
count() { awk 'NF { n++ } END { print n + 0 }' <<< "$1"; }

echo "Log lines: $(awk 'END { print NR }' "$lines")"
awk '/^\t? *Executed [0-9]+ tests?,|Test run with [0-9]+ tests?/ { last = $0 } END { if (last) print last }' "$lines"
echo "Failed tests found: $(count "$named"). Failed tests in the list of xcodebuild: $(count "$listed")"
awk 'NF && ++n <= 40 { print "- " substr($0, 1, 150) }' <<< "$named"
echo "First errors:"
awk '/error:|recorded an issue/ && ++n <= 10 { print substr($0, 1, 250) }' "$lines"

if [ "$(count "$named")" -gt 40 ] || [ "$(count "$named")" -lt "$(count "$listed")" ]; then
  echo "Names are missing here. Search the whole file $log"
fi
if [ -n "$named$listed" ] || grep -qE '\*\* (TEST|BUILD|TEST BUILD|TEST EXECUTE) FAILED \*\*' "$lines"; then exit 1; fi
