# Spendid --- Next Steps

**Version:** 0.3  
**Current milestone:** SQLite implementation  
**Current status:** Starter app built and tested; first commit published; SQLite pending  
**Last updated:** 27 December 2026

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
- [ ] Replace local documentation with v0.3 and review changes.
- [ ] Commit documentation milestone; establish replacement authentication and push.
- [ ] Revisit Homebrew ownership only when needed (deferred).

### Step 4 --- Build incrementally (current)

- [ ] Select SQLite package; explain dependencies and database initialization.
- [ ] Finalize schema constraints, migrations and seed categories; implement and test local persistence.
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

The proposed implementation order starts with persistence to match the current learning goal; it may be adjusted together before coding. No feature implementation is complete yet.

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
