#!/usr/bin/env bash
#
# Installs a release APK on a connected Android device and checks that it
# opens. Tests run a debug build, which skips R8, so a class it removed or a
# main thread blocked during startup only shows up here. It opens the app
# several times because a startup race does not fail on every launch.
#
# Usage: ./scripts/smoke_release.sh [device-id] [apk]

set -euo pipefail

cd "$(dirname "$0")/.."

PACKAGE="com.dariomatias.flutter_guide"
APK="${2:-build/app/outputs/flutter-apk/app-release.apk}"
LAUNCHES=3

ADB=(adb)
if [[ "${1:-}" != "" ]]; then
  ADB+=(-s "$1")
fi

fail() {
  echo "error: $1" >&2
  "${ADB[@]}" logcat -d -b crash -t 60 >&2
  exit 1
}

"${ADB[@]}" install -r "$APK"
"${ADB[@]}" logcat -b crash -c

for ((i = 1; i <= LAUNCHES; i++)); do
  "${ADB[@]}" shell am force-stop "$PACKAGE"

  result="$("${ADB[@]}" shell am start -W -n "$PACKAGE/.MainActivity")"
  grep -q "Status: ok" <<<"$result" || fail "launch $i never drew a frame"

  sleep 3
  "${ADB[@]}" shell pidof "$PACKAGE" >/dev/null || fail "launch $i crashed"

  if "${ADB[@]}" logcat -d -b crash | grep -q "$PACKAGE"; then
    fail "launch $i crashed and was restarted"
  fi

  echo "launch $i of $LAUNCHES: ok"
done
