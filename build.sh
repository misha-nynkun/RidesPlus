#!/usr/bin/env bash
# Сборка Rides + 3.1.0: тесты, release APK, подпись (если есть keystore.properties).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

GRADLE="${GRADLE:-gradle}"
"$GRADLE" --no-daemon :app:testDebugUnitTest :app:assembleRelease

VERSION="$(grep -oE 'versionName = "[^"]+"' app/build.gradle.kts | head -1 | cut -d'"' -f2)"
SRC="app/build/outputs/apk/release/app-release.apk"
OUT="RidesPlusPlus_${VERSION}.apk"
cp "$SRC" "$OUT"
sha256sum "$OUT" > "$OUT.sha256"
echo "Готово: $OUT"
cat "$OUT.sha256"
