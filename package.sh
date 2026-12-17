#!/bin/zsh
# Build the universal DMG. Set SIGN_IDENTITY to a Developer ID Application
# certificate fingerprint for distribution, or leave unset for local testing.
set -euo pipefail
cd "${0:A:h}"
version=$(plutil -extract CFBundleShortVersionString raw Resources/Info.plist)
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
app="$stage/image/LibreBar.app"
exe="$app/Contents/MacOS/LibreBar"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources" build
cp Resources/Info.plist "$app/Contents/"
cp Resources/LibreBar.icns "$app/Contents/Resources/"
for arch in arm64 x86_64; do
  swiftc -target "$arch-apple-macos13.0" -swift-version 5 -O Sources/LibreBar.swift -o "$stage/$arch"
done
lipo -create "$stage/arm64" "$stage/x86_64" -output "$exe"
architectures=" $(lipo -archs "$exe") "
[[ "$architectures" == *" arm64 "* && "$architectures" == *" x86_64 "* ]] || exit 1
sign=(-s -)
if [[ -n "${SIGN_IDENTITY:-}" ]]; then
  sign=(--timestamp -s "$SIGN_IDENTITY")
fi
codesign --force --options runtime "${sign[@]}" "$app"
codesign --verify --deep --strict "$app"
"$exe" --self-test
ln -s /Applications "$stage/image/Applications"
dmg="$stage/LibreBar-$version.dmg"
hdiutil create -srcfolder "$stage/image" -volname LibreBar -format UDZO "$dmg"
if [[ -n "${SIGN_IDENTITY:-}" ]]; then
  codesign "${sign[@]}" "$dmg"
  codesign --verify --strict "$dmg"
fi
hdiutil verify "$dmg" >/dev/null
cp "$dmg" build/
echo "Built build/LibreBar-$version.dmg"
