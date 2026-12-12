# GITA Android - Starter v1

A first runnable Flutter prototype for GITA, a Persian-first preschool learning app.

## Included in this starter
- RTL Persian interface and English alphabet section
- Home screen with learning categories
- Persian and English letter cards
- Number exploration
- Animal and color discovery
- A short sample story
- Parent-area entry gate (prototype only)
- No ads, no in-app purchases, no analytics, no account, no network calls

## Important
This is a functional starter prototype, not a finished production release.
Audio narration, full curriculum, persistent progress, real screen-time controls,
parent dashboard, content management, and final child-safety review still need
implementation and testing.

## Build
1. Install Flutter stable and Android SDK.
2. Open this folder in VS Code or Android Studio.
3. Run `flutter create --platforms=android --org com.kula --project-name gita .`
4. Run `flutter pub get`
5. Run `flutter run`
6. For release: `flutter build apk --release`

The generated Android scaffold and signing configuration are not included yet.
