import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  Database? _database;
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    return await open();
  }

  Future<void> _seedCategories(Database db) async {
    final expenseCategories = [
      'Food & Dining',
      'Transportation',
      'Shopping',
      'Education',
      'Entertainment',
      'Health',
      'Bills & Utilities',
      'Rent',
      'Travel',
      'Gifts',
      'Other',
    ];

    final incomeCategories = [
      'Salary',
      'Allowance',
      'Freelancing',
      'Scholarship',
      'Gifts',
      'Investments',
      'Other',
    ];
    for (final name in expenseCategories) {
      await db.insert('categories', {'name': name, 'type': 'expense'});
    }

    for (final name in incomeCategories) {
      await db.insert('categories', {'name': name, 'type': 'income'});
    }
  }

  Future<Database> open() async {
    final databasePath = await getDatabasesPath();

    final filePath = join(databasePath, 'spendid.db');

    _database = await openDatabase(
      filePath,
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _createDB,
    );

    return _database!;
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE categories (
      id INTEGER PRIMARY KEY,
      name TEXT NOT NULL,
      type TEXT NOT NULL
        CHECK(type IN ('income', 'expense')),
      is_custom INTEGER NOT NULL DEFAULT 0
        CHECK(is_custom IN (0, 1)),
      is_active INTEGER NOT NULL DEFAULT 1
        CHECK(is_active IN (0, 1))
    )
  ''');
    await db.execute('''
  CREATE TABLE transactions (
    id INTEGER PRIMARY KEY,
    type TEXT NOT NULL
      CHECK(type IN ('income', 'expense')),
    amount INTEGER NOT NULL
      CHECK(typeof(amount) = 'integer' AND amount > 0),
    category_id INTEGER NOT NULL,
    reason TEXT NOT NULL,
    date_time TEXT NOT NULL,
    payment_method TEXT NOT NULL,
    notes TEXT,
    FOREIGN KEY (category_id)
      REFERENCES categories(id)
  )
''');
    await db.execute('''
  CREATE TABLE monthly_budgets (
    id INTEGER PRIMARY KEY,
    month TEXT NOT NULL UNIQUE,
    amount INTEGER NOT NULL
      CHECK(typeof(amount) = 'integer' AND amount > 0)
  )
''');
    await db.execute('''
  CREATE TABLE app_settings (
    key TEXT NOT NULL PRIMARY KEY,
    value TEXT NOT NULL
  )
''');
    await _seedCategories(db);
  }
}
