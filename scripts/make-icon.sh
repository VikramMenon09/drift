#!/bin/zsh
# Usage: scripts/make-icon.sh <src-1024.png> <out.icns>
set -e
cd "$(dirname "$0")/.."
if [[ $# -ne 2 ]]; then
  echo "Usage: $0 <src-1024.png> <out.icns>" >&2
  exit 1
fi
SRC="$1"
OUT_ICNS="$2"
[[ "$SRC" = /* ]] || SRC="$PWD/$SRC"
[[ "$OUT_ICNS" = /* ]] || OUT_ICNS="$PWD/$OUT_ICNS"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
SET="$TMP/AppIcon.iconset"
mkdir -p "$SET"
for s in 16 32 128 256 512; do
  sips -z $s $s "$SRC" --out "$SET/icon_${s}x${s}.png" >/dev/null
  sips -z $((s*2)) $((s*2)) "$SRC" --out "$SET/icon_${s}x${s}@2x.png" >/dev/null
done
iconutil -c icns "$SET" -o "$OUT_ICNS"
echo "Wrote $OUT_ICNS"
