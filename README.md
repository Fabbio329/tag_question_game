# TAG QUEST – Stage 4: Interactive Adventure System

This is a full source upgrade based on the Stage 3 project. It includes the existing Mira illustration and visual theme.

## Stage 4 features
- Three story decision cards after the Chapter 1 grammar quiz.
- Swipe left/right on the parchment story card, or use the two choice buttons.
- Story choices change Knowledge, Trust, and Energy.
- Game Over if Energy or Trust reaches zero.
- Chapter unlock progression: pass with at least 60% and keep Energy and Trust above zero.
- Progress is saved locally using `shared_preferences`.
- Reset saved progress from the Chapter Selection screen.
- Chapter list supports six chapter slots; this build currently reuses the Chapter 1 Tag Question quiz content as a prototype for all unlocked chapter slots.

## Install into the existing project
1. Back up your current `lib/`, `assets/`, and `pubspec.yaml`.
2. Extract this ZIP.
3. Copy the included `lib/`, `assets/`, and `pubspec.yaml` into your existing `tag_quest` folder, replacing the old versions.
4. Run:

```bash
flutter pub get
flutter run
```

For web:

```bash
flutter run -d chrome
```

## Important
- `shared_preferences` is the only new dependency.
- Android and Web save progress locally in their respective app/browser storage. Clearing browser data can clear Web progress.
- This is a local prototype, not cloud synchronization. Firebase is not required for this stage.
- Chapter 2–6 currently use the same quiz data pending their own question banks and story chapters.
