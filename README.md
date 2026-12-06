# Expense Tracker — Flutter (MVVM)

A Flutter expense-tracking project organized into model, view-model, and view layers.

## Architecture
- `lib/models/` — expense data models
- `lib/viewmodels/` — state and business logic
- `lib/views/` — user-interface screens
- `lib/main.dart` — application entry point

## Technology
- Flutter and Dart
- Provider for state management
- SharedPreferences for local key-value persistence

## Run Locally
```bash
git clone https://github.com/nurul-00/Expense_Tracker_App.git
cd Expense_Tracker_App
flutter pub get
flutter run
```

## Quality Checks
```bash
flutter analyze
flutter test
```

## Privacy
Expense records may contain sensitive financial information. Avoid logging personal transactions and verify how data is stored. Do not claim encryption or cloud synchronization unless those capabilities are implemented.

## Status
Educational MVVM-style project. No license is currently specified.
