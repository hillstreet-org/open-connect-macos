#!/bin/sh
# Assemble OpenConnectMacOS.app from the SwiftPM build (ad-hoc signed).
# For distribution, rebuild inside Xcode with your signing identity instead.
set -eu
cd "$(dirname "$0")/.."

APP="OpenConnectMacOS.app"
swift build -c debug
BIN=".build/debug/OpenConnectMacOS"

rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$BIN" "$APP/Contents/MacOS/OpenConnectMacOS"
cp Info.plist "$APP/Contents/Info.plist"
codesign --force --deep --sign - --entitlements OpenConnectMacOS.entitlements --timestamp=none "$APP"
echo "Built $APP"
codesign -d --entitlements - "$APP" 2>/dev/null | head -30
