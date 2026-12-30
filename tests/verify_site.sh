#!/usr/bin/env bash
set -euo pipefail

FILE="/home/ubuntu/hermes_workspace/projects/alterversorgedepot2027/index.html"

assert_contains() {
  local needle="$1" label="$2"
  if grep -qF "$needle" "$FILE"; then
    echo "PASS: $label ($needle)"
  else
    echo "FAIL: $label — '$needle' not found in $FILE"
    return 1
  fi
}

echo "== verify_site.sh =="
assert_contains "Altersvorsorgedepot" "DE: title keyword"
assert_contains "2027" "DE: year keyword"
assert_contains "Riester" "DE: Riester comparison"
assert_contains "540" "DE: Grundzulage amount"
assert_contains "1.800" "DE: contribution limit"
assert_contains "补贴率" "ZH: subsidy-rate keyword"
assert_contains "30 欧元" "ZH: monthly 30 euro example"
assert_contains "50%" "ZH: 50 percent subsidy rate"
assert_contains "养老金" "ZH: pension keyword"
assert_contains "Trade Republic" "Source mention"

if [ $? -eq 0 ]; then
  echo "verify_site.sh: PASS"
else
  echo "verify_site.sh: FAIL"
  exit 1
fi
