import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  DBHelper._();

  static final DBHelper getInstacnce = DBHelper._();
  Database? mydb;
  final String tableName = "notes";
  final String colID = "id";
  final String colTitle = "title";
  final String colDescription = "description";



  //geting table, db
  Future<Database> getDB() async {
    mydb ??= await openDB();
    return await mydb!;
  }

  //creating table
  Future<Database> openDB() async {
    Directory dirPath = await getApplicationDocumentsDirectory();
    String path = join(dirPath.path, "notes.db");
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        String query =
            "CREATE TABLE $tableName($colID INTEGER PRIMARY KEY AUTOINCREMENT, $colTitle TEXT, $colDescription TEXT)";
        await db.execute(query);
      },
    );
  }
  //adding notes
  void addNote({required String title, required String description}) async{
    final db = await getDB();
    db.insert(tableName,{
      colTitle:title,
      colDescription:description,
    });
  }

  //fetching notes
  Future<List<Map<String , dynamic>>> getNotes()async{
    final db= await getDB();
    List<Map<String , dynamic>> myNotes= await db.query(tableName);
    return myNotes;
  }
  void deleteNote(int id) async{
    final db= await getDB();
    db.delete(tableName, where: "$colID=?" , whereArgs: [id]);
  }


  void updateNote(String? title, String? description, int id ) async{
    final db= await getDB();
    db.update(tableName, {
      colTitle:title,
      colDescription: description,
    }, where: "$colID=?", whereArgs: [id]);
  }
}
