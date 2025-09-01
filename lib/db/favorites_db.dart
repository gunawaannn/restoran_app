import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class FavoritesDb {
  static final FavoritesDb _i = FavoritesDb._();
  FavoritesDb._();
  factory FavoritesDb() => _i;

  Database? _db;
  Future<Database> get db async => _db ??= await _open();

  Future<Database> _open() async {
    final p = join(await getDatabasesPath(), 'favorites.db');
    return openDatabase(
      p,
      version: 1,
      onCreate: (d, _) async {
        await d.execute('''
          CREATE TABLE favorites(
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            city TEXT NOT NULL,
            rating REAL NOT NULL,
            pictureId TEXT NOT NULL
          );
        ''');
      },
    );
  }

  Future<List<Map<String, dynamic>>> getAll() async =>
      (await db).query('favorites', orderBy: 'name ASC');

  Future<void> upsert(Map<String, dynamic> row) async => (await db)
      .insert('favorites', row, conflictAlgorithm: ConflictAlgorithm.replace);

  Future<void> delete(String id) async =>
      (await db).delete('favorites', where: 'id = ?', whereArgs: [id]);

  Future<bool> exists(String id) async {
    final r = await (await db)
        .query('favorites', where: 'id=?', whereArgs: [id], columns: ['id']);
    return r.isNotEmpty;
  }
}
