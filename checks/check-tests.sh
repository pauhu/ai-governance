#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a test record with a blank field, a date that is not YYYY-MM-DD, or limits dated after the run date.
[ -d tests ] || { echo "FAIL: tests/ is missing"; exit 1; }
valid_date() { printf '%s\n' "$1" | grep -Eq '^[0-9]{4}-(0[1-9]|1[0-2])-(0[1-9]|[12][0-9]|3[01])$'; }
for f in tests/*.md; do
  [ -e "$f" ] || continue
  case "$f" in tests/TEMPLATE.md) continue ;; esac
  for k in "Limits dated" "Limits accepted by" "Run date" "Failure cases"; do
    grep -q "^$k:[[:space:]]*[^[:space:]]" "$f" || { echo "FAIL: $f has a blank $k"; exit 1; }
  done
  ld=$(sed -n 's/^Limits dated:[[:space:]]*//p' "$f" | sed -n 1p)
  rd=$(sed -n 's/^Run date:[[:space:]]*//p' "$f" | sed -n 1p)
  valid_date "$ld" || { echo "FAIL: $f has a Limits dated that is not YYYY-MM-DD"; exit 1; }
  valid_date "$rd" || { echo "FAIL: $f has a Run date that is not YYYY-MM-DD"; exit 1; }
  awk -v a="$ld" -v b="$rd" 'BEGIN { exit !(a <= b) }' || { echo "FAIL: $f has limits dated after the run"; exit 1; }
done
echo "PASS: tests/"
