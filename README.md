# Bite

Food delivery app (Flutter), built from the Bite v2 design. Screens: onboarding, home, restaurant, checkout, live tracking, profile. Pure Flutter, no third-party packages.

Run: `flutter pub get && flutter run`. Android APK: GitHub Actions > "Build APK" > Run workflow; the APK is attached to the new release.

Photos are Pexels stock (free licence) used as placeholders.

## APK workflow
`ci/build-apk.yml` is the GitHub Actions workflow. It sits outside `.github/` because the saved token has no `workflow` scope. To enable it, copy it to `.github/workflows/build-apk.yml` (GitHub web editor works) or push with a token that has `workflow` scope.
