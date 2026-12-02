# TAG QUEST – The Grammar Chronicles

Starter UI Flutter project for Android and Web.

## Included in this stage
- Dark adventure-inspired main menu
- Chapter selection screen (Chapter 1 unlocked; other chapters locked)
- Responsive Chapter 1 gameplay layout
- Eight sample Tag Question challenges
- Answer feedback and short grammar explanations
- Basic result screen

## Requirements
- Flutter SDK (stable)
- Android Studio or VS Code
- Chrome for Flutter Web testing

## Run the project

1. Extract this ZIP.
2. Open a terminal in the `tag_quest` folder.
3. Generate the platform folders and Flutter boilerplate:

   ```bash
   flutter create . --platforms=android,web
   ```

   If prompted about existing files, keep the provided `lib/` and `pubspec.yaml`.

4. Get packages:

   ```bash
   flutter pub get
   ```

5. Run on Android (with emulator or connected device):

   ```bash
   flutter run
   ```

6. Run on Web:

   ```bash
   flutter run -d chrome
   ```

7. Build Android APK:

   ```bash
   flutter build apk --release
   ```

8. Build Web:

   ```bash
   flutter build web --release
   ```

## Notes
- This is the Stage 2 UI + starter interaction prototype.
- Progress is not yet persisted after closing the app.
- Chapter unlock logic, long-term player profile, audio, custom character art, and Firebase integration are planned for later stages.
- No external image assets are required yet; placeholder illustrations use Flutter icons and custom gradients.
