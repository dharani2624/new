import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();
  static const _dbName = 'urbania.db';
  static const _dbVersion = 1;

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final fullPath = p.join(dbPath, _dbName);
    return openDatabase(
      fullPath,
      version: _dbVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        full_name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        mobile_number TEXT NOT NULL,
        password_hash TEXT NOT NULL,
        is_logged_in INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE bookmarks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        type TEXT NOT NULL,
        item_key TEXT NOT NULL,
        created_at TEXT NOT NULL,
        UNIQUE(type, item_key)
      )
    ''');

    await db.execute('''
      CREATE TABLE quiz_results (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        difficulty TEXT NOT NULL,
        score INTEGER NOT NULL,
        total INTEGER NOT NULL,
        incorrect INTEGER NOT NULL,
        date_iso TEXT NOT NULL
      )
    ''');
  }

  // --- Users CRUD ---
  Future<int> upsertUser(Map<String, dynamic> user) async {
    final db = await database;
    return db.insert(
      'users',
      user,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<String, dynamic>?> getLatestUser() async {
    final db = await database;
    final rows = await db.query('users', orderBy: 'id DESC', limit: 1);
    return rows.isEmpty ? null : rows.first;
  }

  Future<int> updateUser(String email, Map<String, dynamic> values) async {
    final db = await database;
    return db.update(
      'users',
      values,
      where: 'email = ?',
      whereArgs: [email.trim().toLowerCase()],
    );
  }

  Future<int> setAllLoggedOut() async {
    final db = await database;
    return db.update('users', {'is_logged_in': 0});
  }

  Future<int> deleteUserByEmail(String email) async {
    final db = await database;
    return db.delete(
      'users',
      where: 'email = ?',
      whereArgs: [email.trim().toLowerCase()],
    );
  }

  // --- Bookmarks CRUD ---
  Future<List<String>> getBookmarkKeys(String type) async {
    final db = await database;
    final rows = await db.query(
      'bookmarks',
      columns: ['item_key'],
      where: 'type = ?',
      whereArgs: [type],
      orderBy: 'created_at DESC',
    );
    return rows.map((r) => r['item_key'] as String).toList();
  }

  Future<bool> hasBookmark(String type, String itemKey) async {
    final db = await database;
    final rows = await db.query(
      'bookmarks',
      where: 'type = ? AND item_key = ?',
      whereArgs: [type, itemKey],
      limit: 1,
    );
    return rows.isNotEmpty;
  }

  Future<int> addBookmark(String type, String itemKey) async {
    final db = await database;
    return db.insert(
      'bookmarks',
      {
        'type': type,
        'item_key': itemKey,
        'created_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<int> removeBookmark(String type, String itemKey) async {
    final db = await database;
    return db.delete(
      'bookmarks',
      where: 'type = ? AND item_key = ?',
      whereArgs: [type, itemKey],
    );
  }

  // --- Quiz Results CRUD ---
  Future<int> insertQuizResult(Map<String, dynamic> result) async {
    final db = await database;
    return db.insert('quiz_results', result);
  }

  Future<List<Map<String, dynamic>>> getQuizResults({int limit = 20}) async {
    final db = await database;
    return db.query(
      'quiz_results',
      orderBy: 'id DESC',
      limit: limit,
    );
  }

  Future<int> deleteAllQuizResults() async {
    final db = await database;
    return db.delete('quiz_results');
  }
}
