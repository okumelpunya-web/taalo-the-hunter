#!/bin/bash
set -e
for f in index.html manifest.webmanifest sw.js; do if [ -f "$f.txt" ]; then mv "$f.txt" "$f"; fi; done
mkdir -p www/fonts www/icons assets
mv index.html manifest.webmanifest sw.js www/
mv fonts.css www/fonts/
mv icon-192.png icon-512.png icon-maskable-512.png www/icons/
mv icon-only.png icon-foreground.png icon-background.png splash.png splash-dark.png assets/
( cd www/fonts
  curl -fsSL -o AlfaSlabOne-Regular.ttf "https://github.com/google/fonts/raw/main/ofl/alfaslabone/AlfaSlabOne-Regular.ttf" || true
  curl -fsSL -o Nunito.ttf "https://github.com/google/fonts/raw/main/ofl/nunito/Nunito%5Bwght%5D.ttf" || true
  curl -fsSL -o Caveat.ttf "https://github.com/google/fonts/raw/main/ofl/caveat/Caveat%5Bwght%5D.ttf" || true )
npm install
npx cap add android
npx @capacitor/assets generate --android || true
sed -i '0,/<activity/s//<activity android:screenOrientation="portrait"/' android/app/src/main/AndroidManifest.xml
npx cap sync android
cd android && ./gradlew assembleDebug --no-daemon
