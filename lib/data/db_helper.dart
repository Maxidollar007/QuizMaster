import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';
import 'package:path/path.dart';

class DbHelper {
  static Database? _database;

  //recuperer la base de données
  static Future<Database> getDatabase() async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  //initialiser la base de donneés

  static Future<Database> _initDatabase() async {
    //Chemin vers la base ded onnées
    String path = join(await getDatabasesPath(), 'task.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          "CREATE TABLE IF NOT EXISTS todo(id INTEGER PRIMARY KEY, task TEXT, done INTEGER)",
        );
      },
    );
  }

  //INSERER la tache

  static Future<int> insertTask(String task) async {
    final db = await getDatabase();
    return await db.insert("todo", {'task': task, 'done': 0});
  }

  //Modifier une task

  static Future<int> updateTask(int id, int done) async {
    final db = await getDatabase();

    return await db.update(
      "todo",
      {"done": done},
      where: "id=?",
      whereArgs: [id],
    );
  }

  //Supprimer

  static Future<int> delete(int id) async {
    final db = await getDatabase();

    return await db.delete("todo", where: "id=?", whereArgs: [id]);
  }

  //Afficher es taches

  static Future<List<Map<String, dynamic>>> getList() async {
    final db = await getDatabase();

    return await db.query("todo");
  }
}
