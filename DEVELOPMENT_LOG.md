# Spendid --- Development Log

**Document version:** 0.4  
**Last updated:** 29 December 2026

This file records completed work, learning, decisions, issues, and
milestones. Add a new dated entry whenever meaningful work is completed.

## 2026-12-25 --- Project planning baseline (v0.1)

### Completed

-   Confirmed the project working name: **Spendid**.
-   Confirmed Android mobile as the initial platform.
-   Selected Flutter and Dart as the planned application technologies.
-   Established that the project is both a learning journey and a
    portfolio project.
-   Confirmed the intended audience: students initially, with broader
    usefulness for everyone.
-   Confirmed an offline-first, account-free product direction.
-   Selected INR (₹) as the initial currency.
-   Selected a dark, minimal visual direction as the initial design
    direction.
-   Confirmed income and expense tracking.
-   Defined detailed transaction entry and an adaptive, mobile-friendly
    transaction history.
-   Confirmed a monthly overall budget for the initial version.
-   Planned a home-screen widget showing a financial summary and a
    quick-add action.
-   Identified a notification-panel / Quick Settings tile as a later
    enhancement.
-   Defined initial product scope, user experience expectations, and
    non-functional requirements.

### Important product decisions

-   No login or user account should be required.
-   Initial financial data is stored locally on the device.
-   Weekday labels should be calculated from the transaction date.
-   The transaction history should adapt to a phone screen instead of
    forcing a wide table.
-   Android widgets may require native Android integration in addition
    to Flutter.

### Learning so far

-   Product planning happens before implementation.
-   Functional requirements describe what the app does.
-   Non-functional requirements describe qualities such as reliability,
    privacy, and usability.
-   An MVP focuses on the smallest useful release.
-   User journeys help identify screens and actions before coding.

### Not yet completed

-   No Flutter application code has been implemented in this project
    milestone.
-   No database schema has been finalized.
-   No UI screens have been implemented or tested.
-   No GitHub repository or commits have been created as part of this
    milestone.
-   No widget has been implemented.

### Next milestone

Complete the screen/navigation blueprint and initial data model, then
create the Flutter project and GitHub repository.

## 2026-12-27 --- Development foundation (v0.2)

### Completed

- Refined screen/navigation planning and initial SQLite data model.
- Confirmed light and dark themes (light default), custom income/expense categories, integer paise storage and historical category rename behavior. Category deletion must preserve transactions.
- Configured Flutter 3.50.1 and Dart 3.14.0 on the active macOS user account; verified Android toolchain and emulator.
- Created the Flutter starter project at `~/development/spendid` and configured VS Code, including the `code` shell command and Flutter/Dart support.
- Built and installed the Android debug APK successfully. Initial Gradle build took 445.6 seconds; dependencies were downloaded.
- Manually tested the starter counter (0 to 5).
- Practiced hot reload (counter retained 5) and hot restart (counter reset to 0). Restored the original theme.
- Ran the default widget test successfully, intentionally caused a failure by expecting 10 instead of 0, restored the assertion and confirmed the test passed again.
- Verified Git 2.54.0 and initialized the local repository with `git init -b main`.
- Developer confirmed Git author name and email configured; values not independently verified.
- Copied PROJECT_CONTEXT.md, DEVELOPMENT_LOG.md and NEXT_STEPS.md into the project root; Git status confirmed they are untracked.

### Learning and issues

- Flutter widgets, application entry point, state, hot reload versus restart, manual versus automated testing, and interpreting assertion failures.
- Git working directory, staging area, commits and remote hosting.
- Resolved Flutter PATH and ownership issues by using the SDK under the active macOS account.
- Android CLI deprecation and emulator rendering warnings did not block the successful build. Other platform tooling and duplicate ADB warning can be revisited if relevant.

### Current limitations

- Only the generated Flutter starter app has been built and tested. No Spendid-specific UI, database, transactions, analytics, budget or widgets are implemented.
- Git has no commits yet; no GitHub publication confirmed.
- Updated v0.2 documentation prepared for replacement; copying it into the local repository remains pending.

### Next milestone

Verify updated documentation and Git identity, review files to stage, create the first commit and publish the repository. Then begin incremental SQLite implementation and tests.

## 2026-12-27 --- GitHub publication (v0.3)

### Completed

- Verified v0.2 documentation in the project root, ran Flutter analysis with no issues and confirmed the starter widget test passed.
- Staged the starter project and documentation and created the first commit. Changed the author email to GitHub noreply and amended the commit before publishing.
- Created the public repository at https://github.com/TanishqScodes/spendid, configured origin over HTTPS and pushed main.
- Verified first commit `3af6917`, synchronized local and remote branches, and a clean working tree.
- Developer confirmed deleting the previously used access token after a screenshot exposure concern.

### Learning and issues

- Learned remotes, upstream tracking, GitHub HTTPS authentication and repository-scoped access tokens.
- Ordinary account-password authentication failed. GitHub CLI installation was blocked by Homebrew ownership permissions; a fine-grained token enabled the first push instead. Homebrew ownership was left unchanged.
- Documentation updates should occur at meaningful milestones, not every small change. Earlier log entries are retained as historical snapshots.

### Current limitations and next milestone

- Replacement GitHub authentication has not been confirmed; establish it before the next push. Never share tokens or store them in project files.
- Full repository secret review has not been independently verified.
- SQLite package selection, executable schema, persistence tests and all Spendid-specific features remain pending.
- Next: learn SQLite integration, select dependencies, implement and test local persistence incrementally.

## 2026-12-29 --- SQLite foundation (v0.4)

### Completed

- Installed sqflite and path; implemented AppDatabase, schema version 1, four tables and foreign-key enforcement.
- Seeded 11 expense and 7 income categories; repeated startup did not duplicate them.
- Manually verified create, read, update and delete; a sample transaction persisted across Flutter sessions.
- Verified rejection of negative and zero amounts, invalid type, nonexistent category, duplicate budget month and missing reason. Duplicate budget transaction rolled back; final counts: 0 transactions, 0 budgets, 0 settings, 18 categories.
- Removed temporary test operations from main; retained database initialization before runApp. Final analysis reported no issues and the existing widget test passed (1 test).
- Verified local documentation commit 98f6b80; database changes remain uncommitted at review.

### Learning and limitations

- Practiced async/await, SQL constraints, foreign keys, CRUD, integer paise, try/catch and atomic rollback.
- NOT NULL does not reject empty strings; foreign keys do not enforce matching category types. Repository validation remains pending.
- An unexpected nested-transaction warning occurred during the duplicate budget test; cause unresolved, expected rejection and rollback verified.
- Shared database lifecycle, migrations, permanent automated database tests and category management remain pending. Persistence across device reboot was not tested.

### Next milestone

Review and commit v0.4 documentation and database code, restore GitHub authentication and push. Then implement Dart data models and repositories before feature UI.

## 2026-12-31 --- Financial data models (v0.5)

### Completed

- Published SQLite foundation commit `b6c0ed8` to GitHub.
- Implemented immutable Category, TransactionRecord and MonthlyBudget models.
- Implemented fromMap() and toMap() conversion methods.
- Retained integer paise representation for financial amounts.
- Implemented DateTime and ISO-8601 conversion for transaction dates.
- Implemented nullable IDs for unsaved records and optional transaction notes.
- Created 12 automated financial model unit tests.
- Identified a missing transaction test using the expanded test reporter, added it and verified the complete suite.
- Final Flutter static analysis reported no issues.
- Complete automated test suite passed: 13 tests.

### Learning

- Dart classes, constructors and immutable properties.
- Nullable types and default values.
- Factory constructors and map conversion.
- DateTime parsing and serialization.
- Unit testing and assertion matchers.
- Round-trip conversion testing.
- Diagnosing missing tests using expanded test reports.

### Current limitations

- Model tests do not verify actual database operations.
- Repository-level input validation remains pending.
- Shared database lifecycle and migration strategy remain pending.
- Timezone handling requires further consideration.
- No Spendid-specific feature UI has been implemented.

### Next milestone

Publish the financial data model milestone. Implement the repository layer incrementally, including category management, transaction CRUD, monthly budget operations and automated database integration tests.