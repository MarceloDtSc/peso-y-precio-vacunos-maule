#!/usr/bin/env bash
# Arma la APK de Peso y Precio sin Android Studio.
# Requiere: Java (JDK 17 o más nuevo), Node.js con npm, curl, unzip, zip.
# Uso:  cd android && ./build.sh
# La firma usa tu propia clave: android/firma.keystore (se crea la primera vez).
# Guarda esa clave: sin ella no podrás instalar actualizaciones encima de la app.
set -euo pipefail
cd "$(dirname "$0")"
T=herramientas; B=build
mkdir -p "$T" "$B"

# 1. Herramientas
[ -f "$T/android.jar" ] || curl -sSL -o "$T/android.jar" https://raw.githubusercontent.com/Sable/android-platforms/master/android-29/android.jar
if [ ! -d "$T/dex-tools-v2.4" ]; then
  curl -sSL -o "$T/dex2jar.zip" https://github.com/pxb1988/dex2jar/releases/download/v2.4/dex-tools-v2.4.zip
  unzip -q -o "$T/dex2jar.zip" -d "$T"
fi
if [ ! -d "$T/npm/node_modules/aaptjs3" ]; then
  mkdir -p "$T/npm" && (cd "$T/npm" && npm init -y >/dev/null && npm install aaptjs3 --ignore-scripts >/dev/null)
fi
case "$(uname -s)" in
  Darwin) AAPT2="$T/npm/node_modules/aaptjs3/bin/x64/darwin/aapt2" ;;
  *)      AAPT2="$T/npm/node_modules/aaptjs3/bin/x64/linux/aapt2" ;;
esac
chmod +x "$AAPT2"

# 2. La página web va dentro de la app
rm -rf "$B" && mkdir -p "$B/classes" "$B/assets"
cp ../web/index.html "$B/assets/index.html"

# 3. Recursos, código y dex
"$AAPT2" compile --dir res -o "$B/res.zip"
"$AAPT2" link -I "$T/android.jar" --manifest AndroidManifest.xml -A "$B/assets" -o "$B/base.apk" "$B/res.zip"
javac -nowarn -source 8 -target 8 -bootclasspath "$T/android.jar" -classpath "$T/android.jar" -d "$B/classes" src/cl/martinez/pesoprecio/MainActivity.java
(cd "$B/classes" && jar cf ../classes.jar .)
sh "$T/dex-tools-v2.4/d2j-jar2dex.sh" -f -o "$B/classes.dex" "$B/classes.jar"
cp "$B/base.apk" "$B/sin-firma.apk" && (cd "$B" && zip -q sin-firma.apk classes.dex)

# 4. Firma
if [ ! -f firma.keystore ]; then
  read -r -s -p "Contraseña nueva para tu clave de firma: " PW; echo
  keytool -genkeypair -keystore firma.keystore -alias pesoprecio -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass "$PW" -keypass "$PW" -dname "CN=Peso y Precio"
else
  read -r -s -p "Contraseña de firma.keystore: " PW; echo
fi
cp "$B/sin-firma.apk" PesoYPrecio.apk
jarsigner -sigalg SHA256withRSA -digestalg SHA-256 -keystore firma.keystore -storepass "$PW" PesoYPrecio.apk pesoprecio
jarsigner -verify PesoYPrecio.apk
echo "Listo: android/PesoYPrecio.apk"
