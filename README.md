# Tic Tac Toe

A simple two-player Tic Tac Toe game built with Flutter for Android (Google Play).

## Run the app

```bash
flutter pub get
flutter run
```

## Build for Google Play

Release signing is already set up: keystore at `android/app/upload-keystore.jks` and `android/key.properties` (see `android/key.properties.example` for format). **Back up the keystore and remember the password**—you need them for all future updates.

1. **Build the App Bundle** (from project root):
   ```bash
   flutter clean && flutter pub get && flutter build appbundle
   ```
   Output: `build/app/outputs/bundle/release/app-release.aab`

2. Upload **app-release.aab** in [Google Play Console](https://play.google.com/console) (Your app → Production → Create new release → Upload).

**Keystore password** (save it securely): the one in your `android/key.properties` (e.g. `TicTacToe2025!` if you used the generated setup). To create a new keystore later, use `android/key.properties.example` and [Flutter signing docs](https://docs.flutter.dev/deployment/android#signing-the-app).
