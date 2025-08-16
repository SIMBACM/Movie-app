import 'package:movie_app/viewmodel/database/sqflitedb.dart';
import 'package:sqflite/sqflite.dart';

class Movierepository {
  final Sqflitedb databaseconnection = Sqflitedb();

  static Database? database;

  // check the db is there or not

  Future<Database> get _database async {
    if (database != null) return database!;
    database = await databaseconnection.setdatabase();
    return database!;
  }

  //  insert data into table

  Future<int> insertdata(String table, Map<String, dynamic> data) async {
    final connection = await _database;
    return await connection.insert(table, data);
  }

  //  read the table

  readdata(String table) async {
    final connection = await _database;
    return await connection.query(table);
  }

  //  read by id

  readdatabyid(table, itemid) async {
    final connection = await _database;
    return await connection.query(table, where: 'id=?', whereArgs: [itemid]);
  }

  //  update data

  updatedata(table, data) async {
    var connection = await _database;
    return await connection.update(
      table,
      data,
      where: 'id=?',
      whereArgs: [data['id']],
    );
  }

  // Delete data

  deldata(table, itemid) async {
    var connection = await _database;
    return await connection.rawDelete('DELETE FROM $table WHERE id = $itemid');
  }
}
