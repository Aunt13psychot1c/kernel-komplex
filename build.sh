#!/bin/sh
# Builds Kernel Komplex without Gradle, using Ubuntu's Android packages:
#   apt install aapt apksigner zipalign android-sdk-platform-23 dalvik-exchange
# Usage: ./build.sh /path/to/keystore.jks storepass   (from inside this folder)
set -e
SDK=/usr/lib/android-sdk
BT=$(ls -d $SDK/build-tools/* | tail -1)
JAR=$SDK/platforms/android-23/android.jar
OUT=build
rm -rf "$OUT"; mkdir -p "$OUT/gen" "$OUT/classes" "$OUT/dex"
aapt package -f -m -J "$OUT/gen" -M AndroidManifest.xml -S res -I "$JAR"
javac --release 8 -nowarn -classpath "$JAR" -d "$OUT/classes" \
  $(find src "$OUT/gen" -name '*.java')
"$BT/dx" --dex --min-sdk-version=21 --output="$OUT/dex/classes.dex" "$OUT/classes"
aapt package -f -M AndroidManifest.xml -S res -I "$JAR" -F "$OUT/unsigned.apk"
( cd "$OUT/dex" && aapt add ../unsigned.apk classes.dex )
zipalign -f -p 4 "$OUT/unsigned.apk" "$OUT/aligned.apk"
apksigner sign --ks "$1" --ks-pass "pass:$2" --out "$OUT/Kernel-Komplex-1.0.apk" "$OUT/aligned.apk"
apksigner verify --verbose "$OUT/Kernel-Komplex-1.0.apk"
