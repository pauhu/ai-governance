#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a decision point with no record line.
f=decision-points.md
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk '
function dn() {
  if (sec != "" && sec !~ /</ && !rec && !bad) { bad = 1; print "FAIL: decision point [" sec "] has no Record line"; exit 1 }
}
/^## / { dn(); sec = $0; rec = 0; next }
/^Record:[[:space:]]*[^[:space:]]/ { rec = 1 }
END { if (!bad) dn() }
' "$f" || exit 1
echo "PASS: $f"
