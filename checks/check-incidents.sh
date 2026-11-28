#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails an incident record with a blank required field, or with no owner while open.
[ -d incidents ] || { echo "FAIL: incidents/ is missing"; exit 1; }
for f in incidents/*.md; do
  [ -e "$f" ] || continue
  case "$f" in incidents/TEMPLATE.md) continue ;; esac
  for k in Time "System version" Impact "Root cause"; do
    grep -q "^$k:[[:space:]]*[^[:space:]]" "$f" || { echo "FAIL: $f has a blank $k"; exit 1; }
  done
  if grep -q "^Status:[[:space:]]*open" "$f"; then
    grep -q "^Owner:[[:space:]]*[^[:space:]]" "$f" || { echo "FAIL: $f is open with no Owner"; exit 1; }
  else
    for k in Fix "Closed by"; do
      grep -q "^$k:[[:space:]]*[^[:space:]]" "$f" || { echo "FAIL: $f is closed with a blank $k"; exit 1; }
    done
  fi
done
echo "PASS: incidents/"
