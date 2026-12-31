# Spendid --- Project Context

**Document status:** SQLite foundation and financial data models implemented and tested; repository layer pending\
**Version:** 0.5\
**Last updated:** 31 December 2026\
**Platform:** Android first\
**Project type:** Personal finance / expense tracking mobile
application\
**Working name:** Spendid

## 1. Project vision

Spendid is an offline-first personal finance application that helps
people record income and expenses, understand their spending, and manage
a monthly budget. The initial audience is students, while the product
should remain useful to a wider audience.

The project is both a learning journey and a portfolio product.
Development should demonstrate sound engineering practices, a meaningful
GitHub history, testing, documentation, and a usable release.

## 2. Problem statement

People often make frequent small purchases but do not maintain a
reliable record of where their money goes. Manual tracking can be
inconvenient, so users may lose visibility into their spending and find
it difficult to stay within a budget.

Spendid aims to make recording and reviewing personal finances
straightforward, quick, and understandable.

## 3. Product goals

-   Make recording an income or expense straightforward.
-   Keep financial records available offline on the user's device.
-   Present a clear transaction history and useful summaries.
-   Help users understand monthly income, spending, and remaining
    budget.
-   Provide a clean, accessible mobile experience.
-   Build a real application that can be tested by users and presented
    in a student portfolio.

## 4. Target users

Primary initial audience: students who want to track everyday spending
and manage a monthly budget.

Broader intended audience: individuals who want a simple personal
finance tracker.

## 5. Confirmed product decisions

  -----------------------------------------------------------------------
  Area                                Decision
  ----------------------------------- -----------------------------------
  Platform                            Android mobile application first

  Framework                           Flutter

  Language                            Dart

  Audience                            Students initially, designed for
                                      everyone

  Data approach                       Offline-first; records stored
                                      locally

  Accounts                            No login or account requirement;
                                      intended to remain account-free

  Currency                            Indian Rupee (INR, ₹) initially

  Visual direction                    Minimal, premium; light and dark
                                      themes, light by default

  Expense entry                       Detailed form, with optional
                                      details where appropriate

  Transaction history                 Adaptive, mobile-friendly
                                      table-like list

  Widget                              Home-screen widget showing
                                      balance/summary and quick-add
                                      action

  Budget                              One overall monthly budget in the
                                      first version

  Income                              Track income as well as expenses

  Main product priority               Balance speed, analytics, and
                                      budgeting
  -----------------------------------------------------------------------

## 6. Initial transaction data

An income or expense transaction is expected to include:

-   Unique transaction identifier.
-   Transaction type: income or expense.
-   Amount in INR.
-   Date.
-   Category.
-   Reason or description.
-   Payment method.
-   Optional notes.

The day of the week should be derived from the stored date rather than
separately entered by the user. This avoids inconsistent values (for
example, a date paired with the wrong weekday).

Amounts will be stored as positive integer paise (₹25.50 = 2550 paise), avoiding floating-point rounding errors. Transaction type determines whether an amount is income or expense.

## 7. Version 1.0 scope

### Core / must-have

-   Add income and expense transactions.
-   View transaction history.
-   Edit and delete transactions.
-   Store date, amount, category, reason, and payment method.
-   Validate required fields and amounts.
-   Persist records locally between app launches.
-   Display total income, total expenses, and balance.
-   Display a monthly overview and recent transactions.
-   Provide a clean, adaptive transaction history.
-   Set and update an overall monthly budget.
-   Show budget spent and remaining.
-   Work without an internet connection.
-   Provide reliable empty states and error handling.
-   Support light and dark themes, with light as the initial default.
-   Support built-in and user-defined income/expense categories, managed in Settings. Preserve transaction history when categories are deleted.

### Important / should-have

-   Search transactions by reason.
-   Filter by date and category.
-   Sort newest/oldest.
-   Weekly and monthly summaries.
-   Category-wise spending analytics.
-   CSV export.
-   Android home-screen widget with a summary and quick-add action,
    subject to native Android integration feasibility.

### Later / could-have

-   Android Quick Settings / notification-panel tile.
-   Recurring transactions.
-   Receipt attachments.
-   Additional reporting and quality-of-life improvements.

### Explicitly out of scope for the initial product

-   User registration and login.
-   Cloud accounts or multi-device synchronization.
-   Bank account integration.
-   Automatic bank transaction detection.

The app is intended to be account-free and local-first. Backup/export
options should be considered so users understand how to protect their
local records if they change or lose devices.

## 8. Main navigation concept

Proposed primary destinations:

1.  Home --- balance, income, expenses, monthly overview, recent
    transactions.
2.  Transactions --- full history, search, filters, and transaction
    details.
3.  Analytics --- income and expense summaries, trends and category breakdowns.
4.  Budget --- monthly budget and progress.
5.  Settings --- preferences, categories, data export/backup, and app
    information.

A prominent Add action should be available from the main interface. The
Android home-screen widget should provide a shortcut into quick
transaction entry and a compact financial summary.

## 9. UX requirements

-   Optimize layouts for mobile screens.
-   Keep common actions easy to find.
-   Make expense entry quick despite supporting detailed information.
-   Use clear labels and readable amounts.
-   Display transaction date and derived weekday, category, reason, and
    amount.
-   Avoid forcing a wide desktop-style table onto a narrow phone screen.
-   Provide clear feedback after saving, editing, or deleting.
-   Include empty, loading, validation, and error states where relevant.
-   Do not rely on color alone to communicate income, expense, or budget
    status.

## 10. Non-functional requirements

-   **Reliability:** saved records should remain available after closing
    and reopening the app.
-   **Offline operation:** core features must work without network
    access.
-   **Usability:** common transaction entry should be understandable
    without instructions.
-   **Data integrity:** validate inputs and protect against accidental
    data loss.
-   **Maintainability:** use a clear project structure and separation of
    responsibilities.
-   **Performance:** common screens and calculations should remain
    responsive for typical personal-use datasets.
-   **Privacy:** financial records remain on-device in the initial
    version; do not collect or transmit them to a server.
-   **Accessibility:** use readable typography, sensible contrast, and
    touch-friendly controls.

## 11. Proposed technology direction

-   Flutter for the mobile application.
-   Dart for application code.
-   SQLite local persistence using `sqflite: ^2.4.8` and `path: ^1.9.1`.
-   Git for version control.
-   GitHub for public source hosting and development history.
-   Flutter testing tools for automated tests.

Do not add a backend or cloud service unless the product requirements
change.

## 12. Development and learning principles

-   Explain concepts alongside implementation.
-   Build in small, testable increments.
-   Avoid unexplained code dumps.
-   The learner should attempt small changes and explain important code.
-   Test each feature before moving on.
-   Use meaningful Git commits.
-   Record architectural decisions and trade-offs.
-   Do not claim a feature is complete until it has been implemented and
    tested.
-   Prioritize real user value over feature count.

## 13. Success criteria

The first public release should allow a user to:

-   Install and open the app without creating an account.
-   Add income and expenses.
-   Close and reopen the app without losing saved records.
-   Review a readable transaction history.
-   Edit and delete records.
-   Understand income, expenses, and balance.
-   Set and monitor a monthly budget.
-   Use the core app offline.

Portfolio success also requires a clear README, screenshots, setup
instructions, tests, a meaningful commit history, and an honest
description of implemented versus planned features.

## 14. Technical design (schema version 1 implemented)

SQLite is implemented in `lib/database/app_database.dart`. The database file is `spendid.db`. Implemented schema:

| Table | Implemented fields |
|---|---|
| transactions | id INTEGER, type TEXT, amount INTEGER (paise), category_id INTEGER, reason TEXT, date_time TEXT, payment_method TEXT, notes TEXT |
| categories | id INTEGER, name TEXT, type TEXT, is_custom INTEGER, is_active INTEGER |
| monthly_budgets | id INTEGER, month TEXT (YYYY-MM), amount INTEGER (paise) |
| app_settings | key TEXT, value TEXT |

- Use primary keys and a foreign key from transactions.category_id to categories.id; enable SQLite foreign-key enforcement.
- Validate positive amounts, allowed transaction types, valid category references and matching category/transaction types. A foreign key alone does not enforce type matching.
- Keep one budget record per month, with a unique month constraint.
- Category renaming must update the displayed name on historical transactions through lookup by ID.
- Proposed deletion mechanism: soft deletion using is_active, hiding deleted categories from new entries without removing historical records.
- Derive weekdays from transaction dates. ISO-8601 text is proposed for date/time storage; timezone handling remains open.
- Category management and transaction details use separate screens. Settings replaces any account/profile screen.
- Local backup/restore and CSV export are planned; implementation details remain open.

### Dart data models

The financial data models are implemented in `lib/models/`:

| Model | File | Purpose |
|---|---|---|
| Category | category.dart | Represents built-in and custom categories |
| TransactionRecord | transaction_record.dart | Represents income and expense records |
| MonthlyBudget | monthly_budget.dart | Represents an overall monthly budget |

All three models use immutable properties, nullable IDs for unsaved records, and explicit `fromMap()` and `toMap()` conversion methods.

Transaction dates use Dart's `DateTime` type and ISO-8601 strings for SQLite storage. Financial amounts remain positive integer paise by design; Dart-level validation is pending.

Automated model tests are maintained in `test/models/`. All 12 model tests and the existing widget test passed on 31 December 2026.

## 15. Development status — 31 December 2026

- Flutter and Dart development environment configured on macOS.
- Android SDK and emulator operational.
- Flutter starter project created at `~/development/spendid`.
- Android debug build and starter application verified.
- Public GitHub repository established with the main branch tracking origin/main.
- Initial project commit: `3af6917`.
- Documentation milestone commit: `98f6b80`.
- SQLite foundation commit: `b6c0ed8`, successfully published to GitHub.
- SQLite schema version 1 implemented with four tables, foreign-key enforcement and 18 default categories.
- Manual CRUD, persistence and database constraint tests completed.
- Category, TransactionRecord and MonthlyBudget models implemented.
- Database map conversion methods implemented for all three models.
- Twelve financial model unit tests implemented and passed.
- Complete Flutter test suite: 13 tests passed.
- Static analysis: no issues found.
- Data model milestone publication pending.
- Repository layer, input validation, permanent database integration tests and feature UI remain pending.
- Android-first development remains the priority.

## 16. Open decisions

- Define migration strategy, shared database manager and permanent database tests. Investigate the observed nested-transaction warning (duplicate budget rejection and rollback nevertheless succeeded).
- Validate nonblank reasons, category/type matching, month format and category names in the repository layer; soft deletion and rename behavior remain to be implemented.
- Confirm budget carry-forward behavior, date/time handling and backup format.
- Confirm final dashboard styling and balance calculation semantics before implementation. The user's dashboard reference remains the visual starting point.
- Review README and repository contents as development progresses; repository name and public visibility are confirmed.
- Homebrew ownership remains with the older macOS account; resolving write permissions is deferred.
- Theme follow-system support is planned; widget and Quick Settings integration require feasibility testing.
