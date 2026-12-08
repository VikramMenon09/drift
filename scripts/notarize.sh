#!/bin/zsh
# Signs, notarizes and staples dist/Drift.dmg. Needs a paid Apple Developer account.
# Env: SIGN_ID, plus NOTARY_PROFILE or (NOTARY_KEY_ID, NOTARY_ISSUER_ID, NOTARY_KEY_PATH).
set -e
cd "$(dirname "$0")/.."
if [[ -z "$SIGN_ID" ]]; then
  echo "Notice: SIGN_ID is not set; skipping notarization (ad-hoc build)."
  exit 0
fi
if [[ -n "$NOTARY_PROFILE" ]]; then
  AUTH=(--keychain-profile "$NOTARY_PROFILE")
elif [[ -n "$NOTARY_KEY_ID" && -n "$NOTARY_ISSUER_ID" && -n "$NOTARY_KEY_PATH" ]]; then
  AUTH=(--key "$NOTARY_KEY_PATH" --key-id "$NOTARY_KEY_ID" --issuer "$NOTARY_ISSUER_ID")
else
  echo "Notice: no notary credentials (NOTARY_PROFILE or NOTARY_KEY_ID/NOTARY_ISSUER_ID/NOTARY_KEY_PATH); skipping notarization."
  exit 0
fi
[[ -f dist/Drift.dmg ]] || { echo "dist/Drift.dmg not found. Run scripts/package.sh first." >&2; exit 1; }
codesign --sign "$SIGN_ID" --timestamp dist/Drift.dmg
xcrun notarytool submit dist/Drift.dmg "${AUTH[@]}" --wait
xcrun stapler staple dist/Drift.dmg
spctl -a -t open --context context:primary-signature -v dist/Drift.dmg
# Stapling changed the DMG bytes, so refresh the checksums written by package.sh.
VERSION=${VERSION:-$(cat VERSION)}
(cd dist && shasum -a 256 Drift.dmg "Drift-$VERSION.zip" > SHA256SUMS)
echo "Notarized dist/Drift.dmg and refreshed dist/SHA256SUMS"
