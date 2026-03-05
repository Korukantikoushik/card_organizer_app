import '../database/database_helper.dart';
import '../models/card_model.dart';

class CardRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<List<CardModel>> getCards(int folderId) async {
    final db = await dbHelper.database;
    final result =
        await db.query('cards', where: 'folder_id = ?', whereArgs: [folderId]);

    return result.map((e) => CardModel.fromMap(e)).toList();
  }

  Future<void> deleteCard(int id) async {
    final db = await dbHelper.database;
    await db.delete('cards', where: 'id = ?', whereArgs: [id]);
  }
}
