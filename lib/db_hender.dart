import 'dart:io' as io;

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sql_learing/notes.dart';

class DBHelper {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await initDatabase();
    return _db!;
  }

  Future<Database> initDatabase() async {
    io.Directory directory = await getApplicationDocumentsDirectory();
    String path = join(directory.path, 'notes.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        age INTEGER,
        descrpation TEXT,
        email TEXT
      )
    ''');
  }

  // ✅ INSERT DATA
  Future<int> insert(NotesModel notesModel) async {
    final dbClient = await db;
    return await dbClient.insert(
      'notes',
      notesModel.toMap(),
    );
  }
  Future<List<NotesModel>> getNoteList() async {
    final dbClient = await db;

    final List<Map<String, Object?>> queryResult =
    await dbClient.query('notes');

    return queryResult
        .map((e) => NotesModel.fromMap(e))
        .toList();
  }
  Future<int> delete(int id) async {
    final dbClient = await db;

    return await dbClient.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

}
