# Spendid --- Next Steps

**Version:** 0.5
**Current milestone:** Financial data model publication; repository layer next
**Current status:** Three financial models implemented; 13 automated tests passed
**Last updated:** 31 December 2026

## Immediate next steps

### Step 1 --- Product planning

- [x] Confirm Android-first Flutter/Dart stack, audience, offline-first/account-free direction and INR.
- [x] Confirm income/expense tracking, detailed entry, adaptive history and monthly overall budget.
- [x] Plan home-screen widget and later Quick Settings tile.
- [x] Establish screen/navigation blueprint and initial data model.
- [x] Confirm both themes, custom categories, integer paise and historical category rename behavior.
- [ ] Review remaining open decisions and V1 scope before relevant implementation.

### Step 2 --- Development environment

- [x] Verify Flutter, Dart, Android SDK and emulator.
- [x] Create Flutter project and configure VS Code.
- [x] Learn generated project structure and run Android debug build.
- [x] Complete manual counter test, hot reload/restart exercise and automated widget test.
- [x] Restore intentionally modified test and verify passing result.

### Step 3 --- Git and GitHub

- [x] Confirm project folder and initialize Git on main.
- [x] Configure Git author name/email (developer confirmed).
- [x] Copy original project documentation into project root.
- [x] Replace local documentation with v0.2 files and verify project context.
- [x] Verify effective Git identity; use GitHub noreply email.
- [ ] Review generated .gitignore, repository files and README for accuracy and secrets.
- [x] Stage project files and create first meaningful commit.
- [x] Create public GitHub repository.
- [x] Connect remote, push main and verify commit online.
- [x] Revoke previously used access token (developer confirmed).
- [x] Replace local documentation with v0.3 and review changes.
- [x] Commit v0.3 documentation locally (98f6b80).
- [x] Establish replacement authentication and push SQLite milestone commits.
- [ ] Revisit Homebrew ownership only when needed (deferred).

### Step 4 --- Build incrementally (current)

- [x] Select SQLite packages (sqflite and path); implement database initialization.
- [x] Implement schema v1 and seed 18 categories; manually verify CRUD, persistence and six constraint tests.
- [x] Remove temporary startup tests; final analysis and existing widget test passed.
- [x] Review v0.4 documentation, commit and publish database milestone.
- [x] Implement Category, TransactionRecord and MonthlyBudget models.
- [x] Implement fromMap() and toMap() conversion methods for all three models.
- [x] Complete 12 model unit tests and verify all 13 automated tests.
- [ ] Publish v0.5 financial data model milestone.
- [ ] Establish shared database manager.
- [ ] Implement category repository.
- [ ] Implement transaction repository.
- [ ] Implement monthly budget repository.
- [ ] Implement settings persistence.
- [ ] Implement repository-level input validation.
- [ ] Add permanent database tests, investigate nested-transaction warning and plan migrations.
- [ ] Create app shell, navigation and light/dark themes.
- [ ] Build reusable UI components and first screen.
- [ ] Implement transaction entry, validation and persistence.
- [ ] Implement history, search/filter/sort, details, edit and delete.
- [ ] Implement category management and test rename/deletion safeguards.
- [ ] Add dashboard calculations and monthly budget functionality.
- [ ] Add income/expense analytics and reports.
- [ ] Add CSV export and local backup/restore.
- [ ] Investigate Android home-screen widget and later Quick Settings tile.
- [ ] Test, polish, document and prepare release.

The proposed implementation order starts with persistence to match the current learning goal; it may be adjusted together before coding. The persistence foundation is implemented; user-facing features remain pending.

## Working agreement

For each task:

1.  Explain the concept and why it is needed.
2.  Agree on the small task to complete.
3.  Implement it together.
4.  Explain important code and decisions.
5.  Run and test it.
6.  Fix errors before proceeding.
7.  Update documentation and commit meaningful progress when
    appropriate.

Do not mark a task complete just because code was written. It is
complete only after it has been tested and the result is understood.
