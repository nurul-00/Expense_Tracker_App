# Expense Tracker — Flutter Application

<p align="center">
  <strong>Track personal income and expenses with a simple Flutter app.</strong><br/>
  Built with Flutter, Dart, Provider, and SharedPreferences.
</p>

---

## Table of Contents

- [Overview](#overview)
- [Problem and Project Goal](#problem-and-project-goal)
- [Implemented Features](#implemented-features)
- [Application Screens and User Flow](#application-screens-and-user-flow)
- [Architecture](#architecture)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Transaction Data Model](#transaction-data-model)
- [Local Data Persistence](#local-data-persistence)
- [Getting Started](#getting-started)
- [Running the App](#running-the-app)
- [Quality Checks](#quality-checks)
- [Current Limitations](#current-limitations)
- [Security and Privacy](#security-and-privacy)
- [Future Improvements](#future-improvements)
- [License](#license)

## Overview

**Expense Tracker** is a lightweight Flutter application for recording personal income and expenses. It provides a simple way to add transactions, review transaction history, and see a summary of the user's recorded financial activity.

The app uses Provider for state management and SharedPreferences for local persistence. Its code is organized using a simple Model–View–ViewModel (MVVM)-style separation, keeping transaction data, application state, and UI screens in distinct areas.

This project is suitable as a learning project for Flutter UI development, state management, model serialization, and local data storage.

## Problem and Project Goal

Keeping track of everyday spending can be difficult when income and expenses are recorded in different places. A small transaction tracker can make those records easier to review.

The goal of this project is to demonstrate a straightforward workflow:

1. Record an income or expense.
2. Store the transaction on the device.
3. Recalculate the financial summary.
4. Review previously recorded transactions.
5. Remove a transaction when it is no longer needed.

The application is intentionally local-first. It does not currently provide a cloud account or multi-device synchronization system.

## Implemented Features

### Transaction management

- Add a transaction with a title, amount, date, and transaction type.
- Distinguish between income and expense records.
- View a list of saved transactions.
- Delete an existing transaction.
- Serialize transaction objects to JSON for local storage.

### Financial summary

The dashboard calculates and displays:

- **Total income** — the sum of recorded income transactions.
- **Total expenses** — the sum of recorded expense transactions.
- **Current balance** — total income minus total expenses.

These figures are derived from the transactions stored by the application. They should not be treated as bank-verified account balances.

### Local persistence

Transaction data is saved locally using SharedPreferences. This allows records to remain available when the app is closed and reopened on the same device, subject to the platform's local application storage behavior.

## Application Screens and User Flow

The source tree contains three primary views:

### Dashboard

The dashboard is the main summary area. It presents the calculated income, expenses, and balance so the user can quickly review the current transaction totals.

### Add Transaction

The add-transaction view collects the information needed for a new record:

- Transaction title
- Amount
- Date
- Type: income or expense

After a record is added, the ViewModel updates the transaction state and the summary values.

### Transaction List

The transaction-list view displays saved records and provides the delete action. This gives users a place to review and manage the entries they have recorded.

## Architecture

The project follows a simple MVVM-style separation.

```text
lib/
├── main.dart
├── models/
│   └── transaction_model.dart
├── viewmodels/
│   └── transaction_viewmodel.dart
└── views/
    ├── dashboard_screen.dart
    ├── add_transaction_screen.dart
    └── transaction_list_screen.dart
```

### Model

`transaction_model.dart` represents a transaction and its data. It is responsible for the transaction fields and JSON serialization used by local persistence.

### ViewModel

`transaction_viewmodel.dart` manages transaction state and the operations used by the UI, including:

- Loading locally stored transaction data.
- Adding a transaction.
- Deleting a transaction.
- Calculating income, expense, and balance totals.
- Saving updated transaction data.

Provider exposes the ViewModel to the widget tree so that UI components can react when the transaction state changes.

### Views

The views are responsible for presenting information and collecting user input. They delegate transaction operations to the ViewModel instead of owning the application's full data-management logic.

### Why this separation?

Separating the model, ViewModel, and views makes the code easier to understand and maintain. It also creates a clearer place to add unit tests for calculations and persistence behavior as the application grows.

## Technology Stack

| Technology | Role |
|---|---|
| Flutter | Cross-platform UI framework |
| Dart | Programming language |
| Provider | State management and ViewModel access |
| ChangeNotifier | Notifies listeners when transaction state changes |
| SharedPreferences | Local key-value persistence |
| JSON serialization | Converts transaction objects to and from stored data |

## Project Structure

| Path | Responsibility |
|---|---|
| `lib/main.dart` | Application entry point and setup |
| `lib/models/` | Transaction data model |
| `lib/viewmodels/` | State management, calculations, and persistence |
| `lib/views/` | Dashboard, transaction form, and transaction list |
| `pubspec.yaml` | Package dependencies and SDK constraints |
| `test/` | Test files, if present |

## Transaction Data Model

A transaction represents one recorded financial event. The current workflow stores the following information:

| Field | Meaning |
|---|---|
| Title | A short description of the transaction |
| Amount | The numeric value recorded |
| Date | The date associated with the transaction |
| Type | Whether the transaction is income or expense |

The model is serialized to JSON before being written to SharedPreferences and reconstructed when the app loads saved data.

For reliable financial calculations, future development should use validated numeric input and consider a consistent currency and decimal-precision strategy.

## Local Data Persistence

SharedPreferences provides simple local key-value storage. In this project it is used to retain the transaction records between application launches.

The current storage approach has important boundaries:

- Data belongs to the local application installation.
- There is no built-in cloud backup or synchronization.
- Removing application data or uninstalling the app may remove locally stored records.
- SharedPreferences is not encrypted financial storage.
- There is no server-side account recovery mechanism.

For a production financial application, select a storage architecture based on the sensitivity, volume, and synchronization requirements of the data.

## Getting Started

### Prerequisites

The current `pubspec.yaml` specifies the Dart SDK range:

```yaml
environment:
  sdk: ">=2.17.0 <3.0.0"
```

Use a Flutter SDK that bundles a compatible Dart 2.x release. A modern Flutter SDK with Dart 3 may reject this constraint until the project is deliberately upgraded.

Install:

- Flutter SDK compatible with the declared Dart range
- Git
- Android Studio or VS Code with Flutter and Dart extensions
- Android emulator or a supported physical device

Check the environment:

```bash
flutter doctor
```

### Clone the repository

```bash
git clone https://github.com/nurul-00/Expense_Tracker_App.git
cd Expense_Tracker_App
```

### Install packages

```bash
flutter pub get
```

## Running the App

Start the application on a connected device or emulator:

```bash
flutter run
```

To list available devices:

```bash
flutter devices
```

Then select a specific target:

```bash
flutter run -d <device-id>
```

## Quality Checks

Run Flutter static analysis:

```bash
flutter analyze
```

Run automated tests:

```bash
flutter test
```

Add tests for the most important business rules, especially income/expense calculations, transaction serialization, deletion, and persistence. These commands are validation steps; their inclusion does not claim that every test has already been implemented or passed.

## Current Limitations

The current implementation is intentionally small and has several limitations to address before real-world use:

- **Local-only records:** There is no login, cloud backup, or multi-device synchronization.
- **Input validation:** The add-transaction flow parses the amount directly. Invalid or empty numeric input may cause a runtime error; proper form validation is needed.
- **Storage security:** SharedPreferences is not encrypted storage and should not be used as a secure vault for sensitive financial information.
- **Currency handling:** A configurable currency and consistent formatting strategy are not currently part of the documented feature set.
- **No recurring transactions:** Scheduled or repeating transactions are not documented as implemented.
- **No budgets or spending categories:** Budget planning and category analytics are potential future features.
- **No export workflow:** CSV, PDF, or backup export is not currently documented as implemented.
- **No bank integration:** Transactions are entered manually; the app does not connect to a bank account.

## Security and Privacy

This application should be treated as a learning and personal-record project, not as a regulated financial service.

- Use sample data while testing.
- Do not store bank passwords, card details, or authentication secrets in the app.
- Avoid logging transaction titles or amounts unnecessarily.
- Validate and normalize all user-entered values.
- If cloud synchronization is introduced, enforce authentication and authorization on the backend.
- Choose encrypted storage if the application's future requirements include sensitive financial records.
- Explain clearly to users where their data is stored and how it can be deleted.

## Future Improvements

A practical roadmap for extending the application:

1. Add robust form validation and clear inline error messages.
2. Add currency selection and locale-aware amount formatting.
3. Add transaction categories and category-based summaries.
4. Add date-range filters and transaction search.
5. Add monthly budgets and spending insights.
6. Add CSV export and a user-controlled backup option.
7. Add unit tests for calculation and serialization logic.
8. Add widget tests for transaction creation and deletion.
9. Consider a database-backed repository layer if data volume increases.
10. Add optional authenticated cloud synchronization only when a secure backend is available.

## License

No explicit open-source license is currently specified in this repository. Unless a license is added, the source remains subject to the repository owner's rights. Contact the owner before reusing or redistributing the project.
