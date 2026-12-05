#!/bin/bash
# Play Store icin AAB imzalama anahtari (keystore) olusturur. BIR KEZ calistir, dosyayi ve sifreleri KAYBETME.
# JDK (keytool) gerekir.  Sonra GitHub'a yuklemek icin base64 metni de yazdirilir.
set -e
KS=etimokart-yukleme.keystore
[ -f "$KS" ] && { echo "$KS zaten var, uzerine yazmiyorum."; exit 1; }
keytool -genkeypair -v -keystore "$KS" -alias etimokart -keyalg RSA -keysize 2048 -validity 10000
echo
echo "==== GitHub -> Settings -> Secrets and variables -> Actions -> New repository secret ===="
echo "ANDROID_KEYSTORE_B64   = (asagidaki metin)"
base64 < "$KS" | tr -d '\n'; echo
echo "ANDROID_KEY_ALIAS      = etimokart"
echo "ANDROID_KEYSTORE_PASS  = (keystore sifren)"
echo "ANDROID_KEY_PASS       = (anahtar sifren; ayni verdiysen ayni)"
