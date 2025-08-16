import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class Sqflitedb {
  setdatabase() async {
    var dirctory = await getApplicationCacheDirectory();
    var path = join(dirctory.path, 'Movie dB');
    var database = await openDatabase(path, version: 1, onCreate: _oncreate);
    return database;
  }
}

_oncreate(Database database, int version) async {
  await database.execute(
    'CREATE TABLE MOVIE(id INTEGER PRIMARY KEY,name TEXT,description TEXT,watched INTEGER)',
  );
}
