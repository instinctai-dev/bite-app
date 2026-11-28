# Bite

Food delivery app (Flutter), built from the Bite v2 design. Screens: onboarding, home, restaurant, checkout, live tracking, profile. Pure Flutter, no third-party packages.

Run: `flutter pub get && flutter run`. Android APK: GitHub Actions > "Build APK" > Run workflow; the APK is attached to the new release.

Photos are Pexels stock (free licence) used as placeholders.

## APK workflow
`.github/workflows/build-apk.yml` builds the release APK and publishes it as a GitHub release on every push to main.

## Updates without reinstalling
- `config/app.json` is read by the app on every launch (raw.githubusercontent.com). Edit it to change menus, prices, restaurants, promo banner, promo codes, colours and the home announcement. No APK needed.
- On launch the app checks the latest GitHub release; if it is newer than its own build number it offers to download the APK.
- Not updatable this way: the launcher icon, app name, permissions and new native code. Those need a new APK.
