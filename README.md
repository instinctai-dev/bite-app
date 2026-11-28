# Bite

Food delivery app (Flutter), built from the Bite v2 design. Screens: onboarding, home, restaurant, checkout, live tracking, profile. Pure Flutter, no third-party packages.

Run: `flutter pub get && flutter run`. Android APK: GitHub Actions > "Build APK" > Run workflow; the APK is attached to the new release.

Photos are Pexels stock (free licence) used as placeholders.

## APK workflow
`.github/workflows/build-apk.yml` builds the release APK and publishes it as a GitHub release on every push to main.
