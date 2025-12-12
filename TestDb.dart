// lib/db/TestDb.dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class TestDb {
  static Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), "gamal.db");
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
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
      },
    );
  }
}
