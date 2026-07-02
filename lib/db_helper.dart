import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;

    _db = await _initDatabase();
    return _db!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();

    return openDatabase(
      join(dbPath, 'student.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE students(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> insertStudent(String name) async {
    final db = await database;

    return db.insert('students', {
      'name': name,
    });
  }

  Future<List<Map<String, dynamic>>> getStudents() async {
    final db = await database;

    return db.query('students');
  }

  Future<int> deleteStudent(int id) async {
    final db = await database;

    return db.delete(
      'students',
      where: 'id=?',
      whereArgs: [id],
    );
  }
}