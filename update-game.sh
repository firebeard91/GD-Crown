#!/bin/sh
# Copy a new build of the game (web/index.html) into the Android app before rebuilding.
set -e
cd "$(dirname "$0")"
cp web/index.html web/manifest.webmanifest app/src/main/assets/www/
cp web/icons/*.png app/src/main/assets/www/icons/
echo "Game files copied into the app. Now rebuild the APK."
