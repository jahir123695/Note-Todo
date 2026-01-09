import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  static Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'notesdata.db');

    return await openDatabase(
      path,
      version: 3,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS notes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            content TEXT,
            createdAt TEXT
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS notes(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              title TEXT,
              content TEXT,
              createdAt TEXT
            )
          ''');
        }
      },
    );
  }


  static Future<int> insertNote(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert('notes', data);
  }

  static Future<List<Map<String, dynamic>>> viewNotes() async {
    final db = await database;
    return await db.query(
      'notes',
      orderBy: 'id DESC',
    );
  }

  static Future<int> updateNote(Map<String, dynamic> updatedValue, int id) async {
    final db = await database;
    return await db.update(
      'notes',
      updatedValue,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<int> deleteNote(int id) async {
    final db = await database;
    return await db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<int> clearAllNotes() async {
    final db = await database;
    return await db.delete('notes');
  }
}
