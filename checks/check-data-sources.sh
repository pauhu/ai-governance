#!/usr/bin/env sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 Pauhu Ltd
# Fails a data source with neither a permission nor an open flag.
f=data-sources.tsv
[ -f "$f" ] || { echo "FAIL: $f is missing"; exit 1; }
awk -F'\t' '
/^#/ || /^[[:space:]]*$/ { next }
!h {
  h = 1; for (i = 1; i <= NF; i++) c[$i] = i
  if (!("permission" in c) || !("open_flag" in c)) { print "FAIL: data-sources.tsv needs permission and open_flag columns"; exit 1 }
  next
}
{
  if ($(c["permission"]) == "" && $(c["open_flag"]) == "") { printf "FAIL: data-sources.tsv line %d has neither permission nor open_flag\n", NR; exit 1 }
}' "$f" || exit 1
echo "PASS: $f"
