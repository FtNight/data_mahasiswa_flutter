import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/mahasiswa.dart';

class DbHelper {
  // Singleton
  DbHelper._internal();
  static final DbHelper instance = DbHelper._internal();

  static const String _namaDb = 'kampus.db';
  static const int _versiDb = 1;
  static const String tabel = 'mahasiswa';

  Database? _database;

  Future<Database> get database async {
    _database ??= await _bukaDatabase();
    return _database!;
  }

  Future<Database> _bukaDatabase() async {
    final folderDb = await getDatabasesPath();
    final lokasi = join(folderDb, _namaDb);
    return openDatabase(
      lokasi,
      version: _versiDb,
      onCreate: _buatTabel,
    );
  }

  Future<void> _buatTabel(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tabel (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nim TEXT NOT NULL UNIQUE,
        nama TEXT NOT NULL,
        prodi TEXT NOT NULL,
        email TEXT
      )
    ''');
  }

  // CREATE
  Future<int> insert(Mahasiswa m) async {
    final db = await database;
    return db.insert(
      tabel,
      m.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  // READ (dengan pencarian opsional)
  Future<List<Mahasiswa>> getAll({String keyword = ''}) async {
    final db = await database;
    final List> rows;
    if (keyword.isEmpty) {
      rows = await db.query(tabel, orderBy: 'nama ASC');
    } else {
      rows = await db.query(
        tabel,
        where: 'nama LIKE ? OR nim LIKE ?',
        whereArgs: ['%$keyword%', '%$keyword%'],
        orderBy: 'nama ASC',
      );
    }
    return rows.map(Mahasiswa.fromMap).toList();
  }

  // UPDATE
  Future<int> update(Mahasiswa m) async {
    final db = await database;
    return db.update(
      tabel,
      m.toMap(),
      where: 'id = ?',
      whereArgs: [m.id],
    );
  }

  // DELETE
  Future<int> delete(int id) async {
    final db = await database;
    return db.delete(
      tabel,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}