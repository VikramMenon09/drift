#!/bin/zsh
# Builds a universal (arm64 + x86_64) build/Drift.app inside the repo.
# Env: VERSION (default: contents of VERSION), SIGN_ID (Developer ID identity; ad-hoc if unset).
set -e
cd "$(dirname "$0")"
VERSION=${VERSION:-$(cat VERSION)}
BUILD_NUMBER=$(git rev-list --count HEAD 2>/dev/null || echo 1)
OUT="build/Drift.app"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

rm -rf "$OUT"
mkdir -p "$OUT/Contents/MacOS" "$OUT/Contents/Resources"

swiftc -O -swift-version 5 -target arm64-apple-macos13 main.swift -o "$TMP/Drift-arm64"
swiftc -O -swift-version 5 -target x86_64-apple-macos13 main.swift -o "$TMP/Drift-x86_64"
lipo -create "$TMP/Drift-arm64" "$TMP/Drift-x86_64" -output "$OUT/Contents/MacOS/Drift"

cat > "$OUT/Contents/Info.plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleName</key><string>Drift</string>
  <key>CFBundleDisplayName</key><string>Drift</string>
  <key>CFBundleIdentifier</key><string>io.github.vikrammenon09.drift</string>
  <key>CFBundleExecutable</key><string>Drift</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>$VERSION</string>
  <key>CFBundleVersion</key><string>$BUILD_NUMBER</string>
  <key>CFBundleIconFile</key><string>AppIcon</string>
  <key>NSHumanReadableCopyright</key><string>© 2026 Vikram Menon. MIT License.</string>
  <key>LSMinimumSystemVersion</key><string>13.0</string>
  <key>LSUIElement</key><true/>
  <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
EOF

if [[ -f assets/icon/AppIcon-1024.png ]]; then
  scripts/make-icon.sh assets/icon/AppIcon-1024.png "$TMP/AppIcon.icns"
  cp "$TMP/AppIcon.icns" "$OUT/Contents/Resources/AppIcon.icns"
else
  echo "Notice: assets/icon/AppIcon-1024.png not found; building without an app icon."
fi

if [[ -n "$SIGN_ID" ]]; then
  codesign --force --options runtime --timestamp --sign "$SIGN_ID" "$OUT"
else
  codesign --force -s - "$OUT"
fi
echo "Built $OUT (version $VERSION)"
