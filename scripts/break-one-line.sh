#!/bin/bash
set -euo pipefail
file=${1:?file} old=${2:?text to replace} new=${3:?broken text} tests=${4:?Target/Class}
results=$(mktemp -d)
destination='platform=iOS Simulator,name=iPhone 17'

git diff --quiet || { echo "Commit your changes first"; exit 2; }
[ "$(grep -cF -- "$old" "$file")" = 1 ] || { echo "The text must be on exactly one line of $file"; exit 2; }
trap 'git checkout -q -- "$file"' EXIT

run_tests() {
  xcodebuild build-for-testing -scheme "$SCHEME" -destination "$destination" > "$results/$1.log" 2>&1 ||
    { grep 'error:' "$results/$1.log" || true; echo "The $1 code does not build"; exit 2; }
  xcodebuild test-without-building -scheme "$SCHEME" -destination "$destination" \
    -only-testing:"$tests" -resultBundlePath "$results/$1.xcresult" >> "$results/$1.log" 2>&1 || true
  xcrun xcresulttool get test-results tests --path "$results/$1.xcresult" |
    jq -r '.. | objects | select(.nodeType == "Test Case") | "\(.result) \(.nodeIdentifier)"' > "$results/$1.txt"
}

run_tests original
grep -q '^Passed ' "$results/original.txt" || { echo "No test passed before the change"; exit 2; }
if grep '^Failed ' "$results/original.txt"; then echo "Fix these tests first"; exit 2; fi

OLD=$old NEW=$new perl -pi -e 's/\Q$ENV{OLD}\E/$ENV{NEW}/' "$file"
git diff -- "$file"
run_tests broken
git checkout -q -- "$file"
git diff --exit-code

if grep -v '^Failed ' "$results/broken.txt"; then
  echo "::error::These tests do not fail with broken code"
  exit 1
fi
grep '^Failed ' "$results/broken.txt" || { echo "No test ran on the broken code"; exit 2; }
echo "Every chosen test noticed the change"
