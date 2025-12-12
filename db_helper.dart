// lib/db/db_helper.dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/task_model.dart';

class DBHelper {
  static Database? _db;
  static final DBHelper instance = DBHelper._init();
  DBHelper._init();

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB("gamal.db");
    return _db!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE task_types(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE tasks(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        note TEXT,
        date TEXT,
        startTime TEXT,
        endTime TEXT,
        color INTEGER,
        remind INTEGER,
        repeat TEXT,
        isCompleted INTEGER,
        typeId INTEGER,
        FOREIGN KEY(typeId) REFERENCES task_types(id)
      )
    ''');
  }

  // ---------------- TASK TYPES ----------------

  Future<int> insertTaskType(String name) async {
    final db = await instance.database;
    return await db.insert("task_types", {"name": name});
  }

  Future<List<Map<String, dynamic>>> getTaskTypes() async {
    final db = await instance.database;
    return await db.query("task_types", orderBy: "id DESC");
  }

  // ---------------- TASKS ----------------

  Future<int> insertTask(Task task) async {
    final db = await instance.database;
    return await db.insert("tasks", task.toMap());
  }

  Future<List<Task>> getTasks() async {
    final db = await instance.database;
    final result = await db.query("tasks", orderBy: "id DESC");
    return result.map((json) => Task.fromMap(json)).toList();
  }

  Future<int> deleteTask(int id) async {
    final db = await instance.database;
    return await db.delete("tasks", where: "id = ?", whereArgs: [id]);
  }

  Future<int> updateTaskCompletion(int id, int isCompleted) async {
    final db = await instance.database;
    return await db.update(
      "tasks",
      {"isCompleted": isCompleted},
      where: "id = ?",
      whereArgs: [id],
    );
  }

  Future<int> updateTask(Task task) async {
    final db = await instance.database;
    return await db.update("tasks", task.toMap(),
        where: "id = ?", whereArgs: [task.id]);
  }
}
