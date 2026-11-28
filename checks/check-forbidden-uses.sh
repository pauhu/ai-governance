#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a system section with no signer, no date or no forbidden use line.
f=forbidden-uses.md
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk '
function dn() {
  if (sec != "" && sec !~ /</ && !bad) {
    if (!s) { bad = 1; print "FAIL: section [" sec "] has a blank Signed by"; exit 1 }
    if (!d) { bad = 1; print "FAIL: section [" sec "] has a blank Date"; exit 1 }
    if (!fb) { bad = 1; print "FAIL: section [" sec "] has no forbidden use line"; exit 1 }
  }
}
/^## / { dn(); sec = $0; s = 0; d = 0; fb = 0; inf = 0; next }
/^Signed by:[[:space:]]*[^[:space:]]/ { s = 1; inf = 0 }
/^Date:[[:space:]]*[^[:space:]]/ { d = 1; inf = 0 }
/^Forbidden uses:/ { inf = 1; next }
/^Purpose:/ { inf = 0 }
/^- [^[:space:]]/ { if (inf) fb = 1 }
END { if (!bad) dn() }
' "$f" || exit 1
echo "PASS: $f"
