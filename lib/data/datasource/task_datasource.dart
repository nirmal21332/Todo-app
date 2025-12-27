import 'package:animatons/data/models/task.dart';
import 'package:animatons/utils/app_keys.dart';
import 'package:animatons/utils/task_keys.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';
import 'package:path/path.dart';
import 'package:flutter/foundation.dart';

class TaskDatasource {
  static final TaskDatasource _instance = TaskDatasource._();

  factory TaskDatasource() => _instance;

  TaskDatasource._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'todo.db');

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  void _onCreate(Database db, int version) async {
    await db.execute('''
CREATE TABLE ${AppKeys.dbTable}(
${TaskKeys.id} INTEGER PRIMARY KEY AUTOINCREMENT,
${TaskKeys.title} TEXT,
${TaskKeys.note} TEXT,
${TaskKeys.date} TEXT,
${TaskKeys.time} TEXT,
${TaskKeys.category} TEXT,
${TaskKeys.isCompleted} INTEGER
)
''');
  }

  Future<int> addTask(Task task) async {
    final db = await database;
    return db.transaction((txn) async {
      final id = await txn.insert(
        AppKeys.dbTable,
        task.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      debugPrint('Inserted task with id: $id');
      return id;
    });
  }

  Future<List<Task>> getAllTasks() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      AppKeys.dbTable,
      orderBy: 'id DESC',
    );
    debugPrint('Query returned ${maps.length} rows');

    return List.generate(maps.length, (index) {
      return Task.fromJson(maps[index]);
    });
  }

  Future<int> updateTask(Task task) async {
    final db = await database;
    return db.transaction((txn) async {
      return await txn.update(
        AppKeys.dbTable,
        task.toJson(),
        where: 'id = ?',
        whereArgs: [task.id],
      );
    });
  }

  Future<int> deleteTask(Task task) async {
    final db = await database;
    return db.transaction((txn) async {
      return await txn.delete(
        AppKeys.dbTable,
        where: 'id = ?',
        whereArgs: [task.id],
      );
    });
  }
}
