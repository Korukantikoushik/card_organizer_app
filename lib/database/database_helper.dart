import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('cards.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return openDatabase(
      path,
      version: 2,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _createDB,
      onUpgrade: (db, oldVersion, newVersion) async {
        await db.execute("DROP TABLE IF EXISTS cards");
        await db.execute("DROP TABLE IF EXISTS folders");
        await _createDB(db, newVersion);
      },
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE folders(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        folder_name TEXT NOT NULL,
        timestamp TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE cards(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        card_name TEXT NOT NULL,
        suit TEXT NOT NULL,
        image_url TEXT NOT NULL,
        folder_id INTEGER NOT NULL,
        FOREIGN KEY(folder_id)
          REFERENCES folders(id)
          ON DELETE CASCADE
      )
    ''');

    await _prepopulate(db);
  }

  Future<void> _prepopulate(Database db) async {
    Map<String, String> suits = {
      "Hearts": "H",
      "Spades": "S",
      "Diamonds": "D",
      "Clubs": "C",
    };

    for (String suit in suits.keys) {
      int folderId = await db.insert("folders", {
        "folder_name": suit,
        "timestamp": DateTime.now().toString(),
      });

      for (int i = 1; i <= 13; i++) {
        String value;

        if (i == 1)
          value = "A";
        else if (i == 11)
          value = "J";
        else if (i == 12)
          value = "Q";
        else if (i == 13)
          value = "K";
        else
          value = i.toString();

        String code = "$value${suits[suit]}";

        await db.insert("cards", {
          "card_name": code,
          "suit": suit,
          "image_url": "https://deckofcardsapi.com/static/img/$code.png",
          "folder_id": folderId,
        });
      }
    }
  }
}
