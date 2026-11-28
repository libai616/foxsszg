#!/bin/bash
APK=/data/apkbuild/apk/sszg_dev_arm64.apk
BT=/opt/android/build-tools/35.0.0
TC=/opt/android/ndk/27.2.12479018/toolchains/llvm/prebuilt/linux-x86_64

echo "========== FINAL APK VERIFICATION =========="
echo
echo "[1] 16KB page alignment (Android 15/16 hard requirement)"
rm -rf /data/apkbuild/_z
mkdir -p /data/apkbuild/_z
cd /data/apkbuild/_z
unzip -q -o "$APK" "lib/*" 2>/dev/null
for f in lib/arm64-v8a/*.so lib/armeabi-v7a/*.so; do
    [ -f "$f" ] || continue
    al=$($TC/bin/llvm-readelf -l "$f" 2>/dev/null | awk '/LOAD/{print $NF}' | sort -u | tr '\n' ' ')
    echo "    $f"
    echo "      p_align = $al"
done

echo
echo "[2] zipalign check (-c -P 16)"
if $BT/zipalign -c -P 16 4 "$APK" >/dev/null 2>&1; then
    echo "    PASS: 16KB-aligned"
else
    echo "    FAIL"
fi

echo
echo "[3] signature"
$BT/apksigner verify --verbose "$APK" 2>&1 | head -8

echo
echo "[4] ABI inventory"
echo -n "    arm64-v8a libs : "; unzip -l "$APK" | grep "lib/arm64-v8a" | wc -l
echo -n "    armeabi-v7a libs: "; unzip -l "$APK" | grep "lib/armeabi-v7a" | wc -l

echo
echo "[5] package summary"
unzip -l "$APK" | tail -4

echo
echo "[6] removed SDKs (should be absent)"
if unzip -l "$APK" | grep -qE "libmsc|libbaseapi|libBugly"; then
    echo "    STILL PRESENT (unexpected)"
else
    echo "    OK: libmsc / libbaseapi / libBugly all removed"
fi

echo
echo "[7] manifest"
$BT/aapt2 dump badging "$APK" 2>/dev/null | grep -E "^package|sdkVersion|native-code|application-label"

echo
echo "[8] size"
ls -la "$APK" | awk '{printf "    %.1f MB\n", $5/1024/1024}'
