#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a test record with a blank field, a date that is not a real calendar date (YYYY-MM-DD), or limits dated after the run date. No record yet prints SKIP. It does not run any test.
[ -d tests ] || { echo "FAIL: tests/ is missing"; exit 1; }
valid_date() {
  printf '%s\n' "$1" | grep -Eq '^[0-9]{4}-(0[1-9]|1[0-2])-(0[1-9]|[12][0-9]|3[01])$' || return 1
  awk -v d="$1" 'BEGIN { y = substr(d,1,4)+0; m = substr(d,6,2)+0; dd = substr(d,9,2)+0; dm = 31; if (m==4||m==6||m==9||m==11) dm = 30; if (m==2) dm = ((y%4==0 && y%100!=0) || y%400==0) ? 29 : 28; exit !(dd >= 1 && dd <= dm) }'
}
n=0
for f in tests/*.md; do
  [ -e "$f" ] || continue
  case "$f" in tests/TEMPLATE.md) continue ;; esac
  n=$((n + 1))
  for k in "Limits dated" "Limits accepted by" "Run date" "Failure cases"; do
    grep -q "^$k:[[:space:]]*[^[:space:]]" "$f" || { echo "FAIL: $f has a blank $k"; exit 1; }
  done
  ld=$(sed -n 's/^Limits dated:[[:space:]]*//p' "$f" | sed -n 1p)
  rd=$(sed -n 's/^Run date:[[:space:]]*//p' "$f" | sed -n 1p)
  valid_date "$ld" || { echo "FAIL: $f has a Limits dated that is not YYYY-MM-DD"; exit 1; }
  valid_date "$rd" || { echo "FAIL: $f has a Run date that is not YYYY-MM-DD"; exit 1; }
  awk -v a="$ld" -v b="$rd" 'BEGIN { exit !(a <= b) }' || { echo "FAIL: $f has limits dated after the run"; exit 1; }
done
[ "$n" -gt 0 ] || { echo "SKIP: tests/ holds no test record yet (empty template)"; exit 0; }
echo "PASS: tests/ (record fields and dates; no test was run)"
