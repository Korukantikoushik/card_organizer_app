import '../database/database_helper.dart';
import '../models/folder.dart';
import 'package:sqflite/sqflite.dart';

class FolderRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<List<Folder>> getFolders() async {
    final db = await dbHelper.database;
    final result = await db.query('folders');
    return result.map((e) => Folder.fromMap(e)).toList();
  }

  Future<int> getCardCount(int folderId) async {
    final db = await dbHelper.database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM cards WHERE folder_id = ?',
      [folderId],
    );
    return Sqflite.firstIntValue(result) ?? 0;
  }

  Future<void> deleteFolder(int id) async {
    final db = await dbHelper.database;
    await db.delete('folders', where: 'id = ?', whereArgs: [id]);
  }
}
