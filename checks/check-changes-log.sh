#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a change line with fewer than six fields, or a blank approver or test run.
f=changes.log
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk -F'\t' '
/^#/ || /^[[:space:]]*$/ { next }
{
  if (NF < 6) { printf "FAIL: %s line %d has %d fields, need 6\n", FILENAME, NR, NF; exit 1 }
  if ($5 == "" || $6 == "") { printf "FAIL: %s line %d has a blank approver or test run\n", FILENAME, NR; exit 1 }
}' "$f" || exit 1
echo "PASS: $f"
