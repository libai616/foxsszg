#!/bin/bash
# =============================================================================
# SSZG APK build  (aapt2 + javac + d8 + zipalign + apksigner)
# =============================================================================
set -e

export JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
export PATH=$JAVA_HOME/bin:$PATH
SDK=/opt/android
BT=$SDK/build-tools/35.0.0
PLATFORM=$SDK/platforms/android-36/android.jar
HTTP_LEGACY=$SDK/platforms/android-36/optional/org.apache.http.legacy.jar

F=/opt/sszg_srv/Client/Android/core/frameworks
PROJ=$F/runtime-src/proj.android
OUT=/data/apkbuild
KEYSTORE=/opt/sszg_srv/Client/Android/core/game.keystore

rm -rf $OUT && mkdir -p $OUT/{res,gen,classes,dex,apk,staging}
echo "=============================================="
echo " SSZG APK build  (arm64 + v7a, targetSdk 34)"
echo "=============================================="

# ---------------- 1. resources ----------------
echo "[1/6] aapt2 compile resources"
$BT/aapt2 compile --dir "$PROJ/res" -o $OUT/res.zip

echo "[2/6] aapt2 link"
$BT/aapt2 link \
    -o $OUT/apk/base.apk \
    -I "$PLATFORM" \
    --manifest "$PROJ/AndroidManifest.xml" \
    --java $OUT/gen \
    --min-sdk-version 21 \
    --target-sdk-version 34 \
    --version-code 1 \
    --version-name 1.0 \
    $OUT/res.zip

# ---------------- 2. java ----------------
echo "[3/6] collect java sources"
SRC_LIST=$OUT/srcs.txt
: > $SRC_LIST
find $F/cocos2d-x/cocos/platform/android/java/src -name '*.java' >> $SRC_LIST
# game_core: its src already contains the (better) GameSdkActivity, so we do NOT
# add target/demo/java/src — that would be a duplicate class.
find $F/game_core/platform/android/java/src -name '*.java' >> $SRC_LIST
find $PROJ/src -name '*.java' >> $SRC_LIST
find $OUT/gen -name '*.java' >> $SRC_LIST
echo "      $(wc -l < $SRC_LIST) java files"

CP="$HTTP_LEGACY"
for j in \
    $F/game_core/platform/android/java/libs/android-support-v4.jar \
    $F/game_core/platform/android/java/libs/commons-httpclient-3.1.jar \
    $F/game_core/platform/android/java/libs/javabase64-1.3.1.jar \
    $F/cocos2d-x/cocos/platform/android/java/libs/android-async-http-1.4.8.jar \
    $F/cocos2d-x/cocos/platform/android/java/libs/com.android.vending.expansion.zipfile.jar ; do
    [ -f "$j" ] && CP="$CP:$j"
done

echo "[4/6] javac"
javac -source 8 -target 8 \
      -bootclasspath "$PLATFORM" \
      -classpath "$CP" \
      -encoding UTF-8 -nowarn \
      -d $OUT/classes \
      @$SRC_LIST 2>&1 | grep -vE "^Note:|警告|warning" | head -30 || true

NCLASS=$(find $OUT/classes -name '*.class' 2>/dev/null | wc -l)
echo "      $NCLASS classes"
if [ "$NCLASS" -eq 0 ]; then echo "ERROR: no classes produced"; exit 1; fi

# ---------------- 3. dex ----------------
echo "[5/6] d8"
find $OUT/classes -name '*.class' > $OUT/classes.txt
# NOTE: d8 wants --classpath per jar (or a list), NOT a colon-joined string.
D8CP=""
IFS=':' read -ra _jars <<< "$CP"
for _j in "${_jars[@]}"; do
    [ -n "$_j" ] && D8CP="$D8CP --classpath $_j"
done
$BT/d8 --release --min-api 21 \
    --lib "$PLATFORM" \
    $D8CP \
    --output $OUT/dex \
    $(cat $OUT/classes.txt | tr '\n' ' ') 2>&1 | tail -5
ls -la $OUT/dex/

# ---------------- 4. assemble ----------------
echo "[6/6] assemble + align + sign"
cp $OUT/apk/base.apk $OUT/apk/unsigned.apk
( cd $OUT/dex && zip -q -j $OUT/apk/unsigned.apk classes*.dex )

for abi in arm64-v8a armeabi-v7a; do
    if [ -d "$PROJ/libs/$abi" ] && [ -n "$(ls -A $PROJ/libs/$abi 2>/dev/null)" ]; then
        mkdir -p $OUT/staging/lib/$abi
        cp -f $PROJ/libs/$abi/*.so $OUT/staging/lib/$abi/
        echo "      lib/$abi: $(ls $PROJ/libs/$abi/*.so | wc -l) so"
    fi
done

if [ -d "$PROJ/assets" ]; then
    mkdir -p $OUT/staging/assets
    cp -a "$PROJ/assets/." $OUT/staging/assets/
    echo "      assets: $(find $OUT/staging/assets -type f | wc -l) files"
fi

( cd $OUT/staging && zip -q -r $OUT/apk/unsigned.apk . )

echo "      zipalign -P 16"
$BT/zipalign -f -P 16 4 $OUT/apk/unsigned.apk $OUT/apk/aligned.apk

echo "      apksigner"
$BT/apksigner sign \
    --ks "$KEYSTORE" --ks-pass pass:game20161222 --key-pass pass:game20161222 \
    --ks-key-alias game --v1-signing-enabled true --v2-signing-enabled true \
    --min-sdk-version 21 \
    --out $OUT/apk/sszg_dev_arm64.apk $OUT/apk/aligned.apk

echo
echo "=============================================="
echo " RESULT"
echo "=============================================="
ls -la $OUT/apk/sszg_dev_arm64.apk
echo
echo "--- verify signature ---"
$BT/apksigner verify --print-certs $OUT/apk/sszg_dev_arm64.apk 2>&1 | head -8
echo
echo "--- ABIs ---"
unzip -l $OUT/apk/sszg_dev_arm64.apk | grep "lib/" 
echo
echo "--- badging ---"
$BT/aapt2 dump badging $OUT/apk/sszg_dev_arm64.apk 2>/dev/null | head -10
