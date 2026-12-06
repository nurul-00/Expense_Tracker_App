# Expense Tracker — Flutter (MVVM)

A lightweight Flutter expense tracker that lets users record income and expenses, review their current balance, and keep transaction data on the device.

## Implemented Features

- Add a transaction with a title, amount, date, and type (income or expense)
- View the current balance, total income, and total expenses
- List and delete saved transactions
- Persist transaction records locally with SharedPreferences
- Serialize transaction models to JSON for local storage

## Architecture

The project follows a simple MVVM-style separation:

```text
lib/
  main.dart
  models/
    transaction_model.dart
  viewmodels/
    transaction_viewmodel.dart
  views/
    dashboard_screen.dart
    add_transaction_screen.dart
    transaction_list_screen.dart
```

- **Model:** transaction fields and JSON serialization
- **ViewModel:** transaction state, calculations, add/delete operations, and local persistence
- **Views:** dashboard, add-transaction form, and transaction list

## Technology

- Flutter and Dart
- Provider (ChangeNotifierProvider) for state management
- SharedPreferences for local key-value storage

## Requirements

The current `pubspec.yaml` specifies Dart SDK `>=2.17.0 <3.0.0`. Use a compatible Flutter/Dart SDK to resolve dependencies. This SDK constraint may need an intentional upgrade before building with modern Flutter releases.

## Getting Started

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

## Current Limitations

- Data is stored locally on the device; there is no cloud sync or multi-device account system.
- The add-transaction form currently parses the amount directly. Invalid or empty numeric input may cause a runtime error; add form validation before production use.
- SharedPreferences is local key-value storage, not encrypted financial storage.
- Currency formatting, recurring transactions, budgets, and export features are not currently documented as implemented.

## Privacy

Use sample data while testing. Avoid storing highly sensitive financial information and do not log transaction details. Add appropriate validation and secure storage requirements before any real-world release.

## License

No explicit open-source license is currently specified. Unless a license is added, all rights remain with the repository owner.
