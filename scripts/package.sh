#!/bin/zsh
# Packages build/Drift.app into dist/Drift.dmg, dist/Drift-<version>.zip and dist/SHA256SUMS.
set -e
cd "$(dirname "$0")/.."
VERSION=${VERSION:-$(cat VERSION)}
if [[ ! -x build/Drift.app/Contents/MacOS/Drift ]] || ! codesign --verify build/Drift.app; then
  echo "build/Drift.app is missing, has no executable at Contents/MacOS/Drift, or fails codesign --verify. Run ./build.sh first." >&2
  exit 1
fi
rm -rf dist
mkdir -p dist
STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT
cp -R build/Drift.app "$STAGE/Drift.app"
ln -s /Applications "$STAGE/Applications"
hdiutil create -volname Drift -srcfolder "$STAGE" -ov -format UDZO dist/Drift.dmg
ditto -c -k --norsrc --keepParent build/Drift.app "dist/Drift-$VERSION.zip"
(cd dist && shasum -a 256 Drift.dmg "Drift-$VERSION.zip" > SHA256SUMS)
echo "Packaged dist/Drift.dmg and dist/Drift-$VERSION.zip"
