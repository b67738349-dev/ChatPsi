#!/data/data/com.termux/files/usr/bin/bash
# Сборка ChatPsi.apk в Termux: bash build.sh
set -e
cd "$(dirname "$0")"
pkg install -y aapt aapt2 d8 apksigner openjdk-17 zip curl
[ -d ~/storage/downloads ] || { echo "Сначала выполните: termux-setup-storage"; exit 1; }
[ -f sdk.jar ] || { curl -L -f -o sdk.jar.tmp https://raw.githubusercontent.com/Sable/android-platforms/master/android-33/android.jar && mv sdk.jar.tmp sdk.jar; }
rm -rf out && mkdir out
javac --release 8 -encoding utf-8 -cp sdk.jar -d out MainActivity.java
d8 --lib sdk.jar --min-api 24 --output out out/com/my/ai/*.class
aapt2 link -o out/a.apk -I sdk.jar --manifest AndroidManifest.xml --min-sdk-version 24 --target-sdk-version 33
zip -j out/a.apk out/classes.dex
zipalign -f 4 out/a.apk out/b.apk
# key.jks — личный ключ подписи, не выкладывайте его
[ -f key.jks ] || keytool -genkeypair -keystore key.jks -alias ai -keyalg RSA -validity 10000 -storepass 123456 -keypass 123456 -dname CN=ChatPsi
apksigner sign --ks key.jks --ks-pass pass:123456 --out ~/storage/downloads/ChatPsi.apk out/b.apk
echo "ГОТОВО: ChatPsi.apk в папке Download"
