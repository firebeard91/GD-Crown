# Grand Dominion: Crown and Kingdom — Android app

This folder is a complete Android Studio project. It wraps the game in a full-screen WebView. The game runs from files bundled inside the app, so it plays offline. Saves and the map cache stay on the phone.

- Package: `com.crownconquest.game`, version 5.6
- Android 7.0 (API 24) or newer, landscape only
- The back button closes dialogs, pauses battles and closes the side panel. When there is nothing left to close, it asks before quitting.

## Option A — build in the cloud with GitHub (no install needed)

1. Create a new GitHub repository and upload everything in this folder, including the hidden `.github` folder.
2. Open the **Actions** tab. The *Build Android APK* workflow runs on every push. You can also start it by hand with **Run workflow**.
3. When it finishes (about 3–5 minutes), open the run and download **CrownAndConquest-debug-apk**. Unzip it to get `app-debug.apk`.
4. Copy the APK to your phone and open it. Android will ask you to allow installs from that app (Files, Chrome, etc.). Allow it once.

## Option B — build on your computer with Android Studio

1. Install [Android Studio](https://developer.android.com/studio).
2. **File → Open** and choose this folder. Let Gradle sync finish; it downloads what it needs.
3. Plug in your phone with USB debugging on and press **Run ▶**. Or use **Build → Build App Bundle(s) / APK(s) → Build APK(s)**.

From the command line, with the Android SDK installed: `./gradlew assembleDebug`. The APK is written to `app/build/outputs/apk/debug/`.

## Updating the game inside the app

1. Put the new `index.html` in `web/`.
2. Run `./update-game.sh`. It copies the file into `app/src/main/assets/www/`.
3. Raise `versionCode` in `app/build.gradle` and rebuild.

## Publishing to Google Play (optional)

Play requires a signed release bundle (`.aab`).

1. Create an upload key: `keytool -genkeypair -v -keystore release.jks -alias upload -keyalg RSA -keysize 2048 -validity 10000`
2. Keep `release.jks` and its passwords safe. Never commit them; they are already in `.gitignore`.
3. Add these repository secrets on GitHub:
   - `CC_KEYSTORE_BASE64` — the output of `base64 -w0 release.jks`
   - `CC_KEYSTORE_PASSWORD`
   - `CC_KEY_ALIAS`
   - `CC_KEY_PASSWORD`

   The workflow then also produces **CrownAndConquest-release**, containing the `.aab` and a signed `.apk`.
4. In the Play Console, create the app and upload the `.aab`. Use `play-store-icon-512.png` as the store icon. You will also need screenshots, a privacy policy URL and a content rating. The game collects no data.

## Install as a web app instead (no APK)

The `web/` folder is an installable web app (PWA). Host it on any HTTPS static host, such as GitHub Pages or Netlify, and open it in Chrome on the phone. Then choose **⋮ → Add to Home screen / Install app**. After the first visit it runs fullscreen and offline.

## Notes

- The first launch builds the world map, which takes a few seconds. After that the map is cached on the device, so later launches are quick.
- Fonts load from Google Fonts when the phone is online. When it is offline, built-in serif fonts are used and the game is otherwise unaffected.
- Controls on a touchscreen:
  - Tap to select and tap to order.
  - Pinch or drag to move the map.
  - The ☰ tab opens the side panel.
  - The battle toolbar has buttons for actions that use keys on a PC: Plans, Pause, Group, AI and Breach.
