
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/mahasiswa.dart';
import '../models/mata_kuliah.dart';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();

  static final DatabaseHelper instance =
      DatabaseHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'akademik.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase,
    );
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE mahasiswa (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        nim TEXT NOT NULL,
        email TEXT NOT NULL,
        semester INTEGER NOT NULL,
        ipk REAL NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE mata_kuliah (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        kode TEXT NOT NULL,
        nama TEXT NOT NULL,
        sks INTEGER NOT NULL,
        dosen TEXT NOT NULL
      )
    ''');
  }

  // CRUD MAHASISWA

  Future<int> insertMahasiswa(Mahasiswa mahasiswa) async {
    final db = await database;
    final data = mahasiswa.toMap()..remove('id');

    return await db.insert('mahasiswa', data);
  }

  Future<List<Mahasiswa>> getAllMahasiswa() async {
    final db = await database;
    final result = await db.query('mahasiswa', orderBy: 'id DESC');

    return result.map((map) => Mahasiswa.fromMap(map)).toList();
  }

  Future<int> updateMahasiswa(Mahasiswa mahasiswa) async {
    final db = await database;
    final data = mahasiswa.toMap()..remove('id');

    return await db.update(
      'mahasiswa',
      data,
      where: 'id = ?',
      whereArgs: [mahasiswa.id],
    );
  }

  Future<int> deleteMahasiswa(int id) async {
    final db = await database;

    return await db.delete(
      'mahasiswa',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // CRUD MATA KULIAH

  Future<int> insertMataKuliah(MataKuliah mataKuliah) async {
    final db = await database;
    final data = mataKuliah.toMap()..remove('id');

    return await db.insert('mata_kuliah', data);
  }

  Future<List<MataKuliah>> getAllMataKuliah() async {
    final db = await database;
    final result = await db.query('mata_kuliah', orderBy: 'id DESC');

    return result.map((map) => MataKuliah.fromMap(map)).toList();
  }

  Future<int> updateMataKuliah(MataKuliah mataKuliah) async {
    final db = await database;
    final data = mataKuliah.toMap()..remove('id');

    return await db.update(
      'mata_kuliah',
      data,
      where: 'id = ?',
      whereArgs: [mataKuliah.id],
    );
  }

  Future<int> deleteMataKuliah(int id) async {
    final db = await database;

    return await db.delete(
      'mata_kuliah',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
