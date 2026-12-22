#!/bin/bash
# Сборка модифицированного AutoDo: helper-классы из patches/java -> smali, apktool b, zipalign, подпись.
# Ключ подписи: keystore/autodo-mod.jks (создаётся при первом запуске, в git не попадает).
# Пароль ключа: переменная KS_PASS (по умолчанию autodomod — тестовый ключ).
set -euo pipefail
cd "$(dirname "$0")/.."

SDK="${ANDROID_HOME:-$HOME/Library/Android/sdk}"
BT="$SDK/build-tools/34.0.0"
ANDROID_JAR="$SDK/platforms/android-34/android.jar"
KS=keystore/autodo-mod.jks
KS_PASS="${KS_PASS:-autodomod}"
VERSION=$(grep 'versionName:' src/apktool.yml | awk '{print $2}' | tr -d '"')
OUT="build/AutoDo-$VERSION.apk"

# 1. Helper-классы: Java -> class -> dex -> smali в src/smali_classes2
rm -rf build/helper && mkdir -p build/helper/classes
# Ошибка javac останавливает сборку (pipefail): grep только убирает предупреждения из вывода.
# patches/stubs — заглушки классов приложения, только для компиляции; в dex не попадают
mkdir -p build/helper/stubs
javac -source 8 -target 8 -nowarn -cp "$ANDROID_JAR" -d build/helper/stubs $(find patches/stubs -name '*.java')
javac -source 8 -target 8 -nowarn -cp "$ANDROID_JAR:build/helper/stubs" -d build/helper/classes $(find patches/java -name '*.java') 2>&1 | { grep -v -E '^(warning|Note):' || true; }
"$BT/d8" --min-api 26 --lib "$ANDROID_JAR" --output build/helper $(find build/helper/classes -name '*.class')
(cd build/helper && zip -q h.zip classes.dex && apktool d -f -r -o dec h.zip >/dev/null)
rm -rf src/smali_classes2/com/igrs/fix
mkdir -p src/smali_classes2/com/igrs/fix
cp build/helper/dec/smali/com/igrs/fix/*.smali src/smali_classes2/com/igrs/fix/

# 2. Сборка, выравнивание, подпись
# -f: без кэша src/build, иначе версия из apktool.yml может не попасть в манифест
apktool b -f src -o build/unsigned.apk
# Только arm64: 32-битные библиотеки (armeabi-v7a, ~6 МБ) вырезаются. ALL_ABI=1 — оставить обе.
if [ "${ALL_ABI:-0}" != "1" ]; then
    zip -q -d build/unsigned.apk 'lib/armeabi-v7a/*'
fi
"$BT/zipalign" -f -p 4 build/unsigned.apk build/aligned.apk
mkdir -p keystore
[ -f "$KS" ] || keytool -genkeypair -keystore "$KS" -alias autodo -keyalg RSA -keysize 2048 \
    -validity 10000 -storepass "$KS_PASS" -keypass "$KS_PASS" -dname "CN=AutoDo mod"
"$BT/apksigner" sign --ks "$KS" --ks-pass "pass:$KS_PASS" --out "$OUT" build/aligned.apk
"$BT/aapt" dump badging "$OUT" | grep -E '^package|application-label:'
echo "Готово: $OUT"
