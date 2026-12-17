#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
mode="${1:-run}"
app="$PWD/.build/Mac/Build/Products/Debug/CloseupMac.app"
binary="$app/Contents/MacOS/CloseupMac"
xcodebuild -quiet -project Closeup.xcodeproj -scheme CloseupMac -configuration Debug \
  -destination 'platform=macOS' -derivedDataPath "$PWD/.build/Mac" build
pkill -f "^$binary$" || true
case "$mode" in
  --debug) exec lldb -- "$binary" ;;
  run|--logs|--telemetry|--verify) open -n "$app" ;;
  *) exit 2 ;;
esac
case "$mode" in
  --verify) sleep 2; pgrep -f "^$binary" ;;
  --logs) /usr/bin/log stream --predicate 'process == "CloseupMac"' ;;
  --telemetry) /usr/bin/log stream --predicate 'subsystem == "studio.closeup.shots.mac"' ;;
esac
