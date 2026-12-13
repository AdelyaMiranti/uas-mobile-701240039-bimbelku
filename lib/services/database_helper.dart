import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/jadwal.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;
  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('bimbelku.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE jadwal (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        hari TEXT NOT NULL,
        jamMulai TEXT NOT NULL,
        jamSelesai TEXT NOT NULL,
        mataPelajaran TEXT NOT NULL,
        ruangan TEXT NOT NULL,
        pengajar TEXT NOT NULL,
        materi TEXT NOT NULL,
        pengingatMenit INTEGER NOT NULL
      )
    ''');
  }

  Future<int> insertJadwal(Jadwal j) async {
    final db = await instance.database;
    return await db.insert('jadwal', j.toMap());
  }

  Future<List<Jadwal>> getAllJadwal() async {
    final db = await instance.database;
    final result = await db.query('jadwal', orderBy: 'id ASC');
    return result.map((e) => Jadwal.fromMap(e)).toList();
  }

  Future<int> updateJadwal(Jadwal j) async {
    final db = await instance.database;
    return await db.update('jadwal', j.toMap(), where: 'id = ?', whereArgs: [j.id]);
  }

  Future<int> deleteJadwal(int id) async {
    final db = await instance.database;
    return await db.delete('jadwal', where: 'id = ?', whereArgs: [id]);
  }
}