#!/bin/zsh
set -euo pipefail

echo "Khatwa environment check (macOS)"

check() {
  local name="$1"
  shift
  if command -v "$name" >/dev/null 2>&1; then
    echo "[FOUND] $name -> $("$name" --version 2>/dev/null | head -n1 || true)"
  else
    echo "[MISSING] $name"
  fi
}

check brew
check flutter
check pod
check xcodebuild
check xcode-select
check fvm
check node
check npm
check firebase

echo
echo "Android SDK checks..."
ADB_PATH="$HOME/Library/Android/sdk/platform-tools/adb"
if [ -x "$ADB_PATH" ]; then
  "$ADB_PATH" version || true
else
  echo "[MISSING] Android SDK Platform-Tools (adb)"
fi

for p in \
  "$HOME/Library/Android/sdk/cmdline-tools/latest/bin/sdkmanager" \
  "$HOME/Library/Android/sdk/tools/bin/sdkmanager"; do
  if [ -x "$p" ]; then
    echo "[FOUND] sdkmanager -> $p"
    "$p" --version || true
    break
  fi
done

echo
echo "Xcode developer dir:"
if command -v xcode-select >/dev/null 2>&1; then
  xcode-select -p || true
fi

echo
echo "PATH preview:"
echo "$PATH" | tr ':' '\n' | sed -n '1,20p'

echo
echo "Done."



