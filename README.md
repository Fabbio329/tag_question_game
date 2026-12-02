# TAG QUEST – Stage 6: The Final Kingdom

This upgrade is built directly on the Stage 5 source ZIP.

## What's new
- Chapter 6 is presented as **The Final Kingdom** and marked as the final-boss chapter.
- The eight mixed Tag Questions in Chapter 6 remain a distinct final review bank.
- After the quiz, Chapter 6 has its own three-part final story: The Guardian Awakens, The Kingdom in Danger, and The Final Choice.
- Final choices change Knowledge, Trust, and Energy.
- A successful Chapter 6 result displays **The Kingdom Restored**.
- New achievement: **Guardian of Grammar**, unlocked only after Chapter 6 is recorded as completed.
- Existing achievements remain progress-based; they unlock from the player's saved game activity, not by manually entering achievement text.
- Android and Web support retained through Flutter and `shared_preferences`.

## Install
1. Back up your current Stage 5 project folder.
2. Extract this ZIP.
3. Copy the included `lib/`, `assets/`, and `pubspec.yaml` into your existing TAG QUEST project, replacing the previous versions.
4. Run `flutter pub get`.
5. Run `flutter run` for Android or `flutter run -d chrome` for Web.

## Chapter 6 completion rules
- Answer at least 60% of the eight questions correctly.
- Finish with Energy above zero and Trust above zero.
- Complete the final story decisions without reducing Energy or Trust to zero.
- The game records the chapter result and unlocks the **Guardian of Grammar** achievement.

## Existing progress
The game uses the same SharedPreferences keys as Stage 5. Existing local progress should remain available when replacing the source code without clearing app/browser data. Web progress is stored per browser and may be lost if browser site data is cleared.
