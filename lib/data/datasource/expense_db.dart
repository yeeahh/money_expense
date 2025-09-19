import 'dart:async';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import '../models/expense_model.dart';

class ExpenseDb {
  static final ExpenseDb _i = ExpenseDb._internal();
  factory ExpenseDb() => _i;
  ExpenseDb._internal();

  static const _dbName = 'expense.db';
  static const _table = 'expenses';

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, _dbName);
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, _) async {
        await db.execute('''
          CREATE TABLE $_table (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            category TEXT NOT NULL,
            amount INTEGER NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');
      },
    );
    return _db!;
  }

  Future<int> insertExpense(ExpenseModel model) async {
    final db = await database;
    return db.insert(_table, model.toMap());
  }

  Future<int> totalToday() async {
    final db = await database;
    final start = DateTime.now();
    final s = DateTime(start.year, start.month, start.day);
    final e = s.add(const Duration(days: 1));
    final r = await db.rawQuery(
      'SELECT SUM(amount) as total FROM $_table WHERE created_at >= ? AND created_at < ?',
      [s.toIso8601String(), e.toIso8601String()],
    );
    return (r.first['total'] as int?) ?? 0;
  }

  Future<int> totalThisMonth() async {
    final db = await database;
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, 1).toIso8601String();
    final nextMonth = (now.month == 12) ? DateTime(now.year + 1, 1, 1) : DateTime(now.year, now.month + 1, 1);
    final end = nextMonth.subtract(const Duration(seconds: 1)).toIso8601String();
    final res = await db.rawQuery(
      'SELECT SUM(amount) as total FROM $_table WHERE created_at BETWEEN ? AND ?',
      [start, end],
    );
    return (res.first['total'] as int?) ?? 0;
  }

  Future<List<Map<String, dynamic>>> categoryTotalsThisMonth({int limit = 6}) async {
    final db = await database;
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, 1).toIso8601String();
    final nextMonth = (now.month == 12) ? DateTime(now.year + 1, 1, 1) : DateTime(now.year, now.month + 1, 1);
    final end = nextMonth.subtract(const Duration(seconds: 1)).toIso8601String();

    return db.rawQuery('''
      SELECT category, SUM(amount) as total
      FROM $_table 
      WHERE created_at BETWEEN ? AND ?
      GROUP BY category
      ORDER BY total DESC
      LIMIT $limit
    ''', [start, end]);
  }

  Future<List<ExpenseModel>> listByDate(DateTime day) async {
    final db = await database;
    final start = DateTime(day.year, day.month, day.day);
    final end = start.add(const Duration(days: 1));
    final res = await db.query(_table,
      where: 'created_at >= ? AND created_at < ?',
      whereArgs: [start.toIso8601String(), end.toIso8601String()],
      orderBy: 'created_at DESC',
    );
    return res.map(ExpenseModel.fromMap).toList();
  }
}