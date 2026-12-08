#!/usr/bin/env bash
# Black-box tests for the Drift CLI. Compiles main.swift once, then exercises it.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
swiftc -O -swift-version 5 "$ROOT/main.swift" -o "$T/Drift"
D="$T/Drift"

# Probe: GitHub macOS VM runners may have no Metal device, and the app then exits 1 before
# handling any flag. Skip (exit 0) unless DRIFT_REQUIRE_METAL=1. DRIFT_FAKE_NO_METAL=1 is a
# test-only override that simulates the probe failing with the Metal message.
probe_err="$T/probe.err"
probe_rc=0
if [ "${DRIFT_FAKE_NO_METAL:-}" = 1 ]; then
  echo "Drift: could not set up Metal" > "$probe_err"; probe_rc=1
else
  "$D" --list >/dev/null 2>"$probe_err" || probe_rc=$?
fi
if [ "$probe_rc" -ne 0 ] && grep -q "could not set up Metal" "$probe_err"; then
  if [ "${DRIFT_REQUIRE_METAL:-}" = 1 ]; then
    echo "not ok - no Metal device on this machine (DRIFT_REQUIRE_METAL=1)"
    exit 1
  fi
  echo "# SKIP all app tests: no Metal device on this machine"
  exit 0
fi
STATS="$ROOT/tests/png_stats.py"
MAX_MEAN=24   # R-channel mean ceiling ("near black")
MIN_PEAK=16   # R-channel max floor ("not blank")
NAMES=(Silk Rings Dots Honeycomb Waves Facets Orbits Tunnel Cubes)
FAILS=0

report() { # name, status
  if [ "$2" -eq 0 ]; then echo "ok - $1"; else echo "not ok - $1"; FAILS=$((FAILS + 1)); fi
}
code_of() { local c=0; "$@" >/dev/null 2>&1 || c=$?; echo "$c"; }

t_list_has_nine_designs() {
  local out expected="" i
  out="$("$D" --list)"
  for i in "${!NAMES[@]}"; do expected+="$i"$'\t'"${NAMES[$i]}"$'\n'; done
  [ "$out" = "${expected%$'\n'}" ] && [ "$(printf '%s\n' "$out" | wc -l | tr -d ' ')" = 9 ]
}
t_every_design_renders() {
  local i
  for i in 0 1 2 3 4 5 6 7 8; do
    "$D" --snapshot "$T/$i.png" 320 200 100 "$i" >/dev/null 2>&1 || return 1
    [ -s "$T/$i.png" ] || return 1
  done
}
stats_ok() { # which: mean|max
  local i s mean max
  for i in 0 1 2 3 4 5 6 7 8; do
    s="$(python3 -I "$STATS" "$T/$i.png")" || return 1
    mean="${s% *}"; max="${s#* }"
    echo "  # design $i: mean=$mean max=$max" >&2
    if [ "$1" = mean ]; then [ "$mean" -le "$MAX_MEAN" ] || return 1
    else [ "$max" -ge "$MIN_PEAK" ] || return 1; fi
  done
}
t_near_black() { stats_ok mean; }
t_not_blank() { stats_ok max; }
t_bad_style_rejected() { [ "$(code_of "$D" --snapshot "$T/x.png" 320 200 100 99)" = 2 ]; }
t_bad_size_rejected() { [ "$(code_of "$D" --snapshot "$T/x.png" 4 200 100 0)" = 2 ]; }
t_unwritable_path() { [ "$(code_of "$D" --snapshot /nonexistent/x.png 320 200 100 0)" = 1 ]; }

run() { local c=0; "t_$1" || c=$?; report "$1" "$c"; }
run list_has_nine_designs
run every_design_renders
run near_black
run not_blank
run bad_style_rejected
run bad_size_rejected
run unwritable_path

echo "# failures: $FAILS"
[ "$FAILS" -eq 0 ]
