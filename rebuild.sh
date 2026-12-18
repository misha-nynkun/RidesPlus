#!/usr/bin/env bash
# Сборка Rides + 3.0.0 (ru.ridesplus.app) из apktool-проекта.
# Требуются: JDK 17, Android SDK (platform + build-tools), apktool.jar и baksmali.jar.
# Пути можно переопределить переменными APKTOOL, BAKSMALI, ANDROID_HOME, JAVA_HOME.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

export JAVA_HOME="${JAVA_HOME:-/home/qqq4/.toolchain/jdk17}"
export ANDROID_HOME="${ANDROID_HOME:-/home/qqq4/.toolchain/sdk}"
APKTOOL="${APKTOOL:-/tmp/opencode/apktool.jar}"
BAKSMALI="${BAKSMALI:-/tmp/opencode/baksmali.jar}"

PLATFORM="$(find "$ANDROID_HOME/platforms" -maxdepth 1 -type d -name 'android-*' | sort -V | tail -1)"
BUILD_TOOLS="$(find "$ANDROID_HOME/build-tools" -maxdepth 1 -type d | sort -V | tail -1)"
[[ -n "$PLATFORM" && -f "$PLATFORM/android.jar" ]] || { echo "Не найден android.jar" >&2; exit 1; }
[[ -x "$BUILD_TOOLS/d8" ]] || { echo "Не найден d8" >&2; exit 1; }
[[ -f "$APKTOOL" ]] || { echo "Нужен apktool.jar" >&2; exit 1; }

if [[ -f "$BAKSMALI" ]]; then
  BAKSMALI_CMD=("$JAVA_HOME/bin/java" -jar "$BAKSMALI")
else
  # baksmali из Android SDK cmdline-tools (не fat-jar) + зависимости.
  EXT="$ANDROID_HOME/cmdline-tools/latest/lib/external"
  CP=""
  for j in \
    "$EXT/com/android/tools/smali/smali-baksmali"/*/*.jar \
    "$EXT/com/android/tools/smali/smali-dexlib2"/*/*.jar \
    "$EXT/com/android/tools/smali/smali-util"/*/*.jar \
    "$EXT/com/beust/jcommander"/*/*.jar \
    "$EXT/com/google/guava/guava"/*/*.jar \
    "$EXT/com/google/guava/failureaccess"/*/*.jar \
    "$EXT/com/google/guava/listenablefuture"/*/*.jar \
    "$EXT/org/jetbrains/kotlin/kotlin-stdlib"/*/*.jar; do
    [[ -f "$j" ]] && CP="$CP:$j"
  done
  [[ -n "$CP" ]] || { echo "Нужны apktool.jar и baksmali.jar" >&2; exit 1; }
  BAKSMALI_CMD=("$JAVA_HOME/bin/java" -cp "${CP#:}" com.android.tools.smali.baksmali.Main)
fi

rm -rf build/classes build/dex build/stubs build/smali-new
mkdir -p build/classes build/dex build/stubs build/smali-new

"$JAVA_HOME/bin/javac" -source 8 -target 8 -proc:none \
  -d build/stubs -classpath "$PLATFORM/android.jar" $(find stub -name '*.java')
"$JAVA_HOME/bin/javac" -source 8 -target 8 -proc:none \
  -d build/classes -classpath "$PLATFORM/android.jar:build/stubs" $(find java -name '*.java')

PATH="$JAVA_HOME/bin:$PATH" "$BUILD_TOOLS/d8" --min-api 23 \
  --lib "$PLATFORM/android.jar" --classpath build/stubs \
  --output build/dex $(find build/classes -name '*.class')

"${BAKSMALI_CMD[@]}" d build/dex/classes.dex -o build/smali-new
cp -a build/smali-new/. dec/smali/

"$JAVA_HOME/bin/java" -jar "$APKTOOL" b dec -o build/app-unsigned.apk
"$BUILD_TOOLS/zipalign" -f 4 build/app-unsigned.apk build/app-aligned.apk

KEYSTORE="${KEYSTORE:-$ROOT/../ridesplus-release.keystore}"
if [[ -f "$KEYSTORE" ]]; then
  PATH="$JAVA_HOME/bin:$PATH" "$BUILD_TOOLS/apksigner" sign \
    --ks "$KEYSTORE" --ks-pass pass:ridesplus2026 --key-pass pass:ridesplus2026 \
    --ks-key-alias ridesplus --out build/RidesPlus_3.0.0.apk build/app-aligned.apk
else
  cp build/app-aligned.apk build/RidesPlus_3.0.0.apk
  echo "Keystore не найден — APK собран без подписи." >&2
fi

sha256sum build/RidesPlus_3.0.0.apk
