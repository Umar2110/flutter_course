import 'dart:io';

import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';

class DBHelper {
  //Singleton constructor
  DBHelper._();

  static final DBHelper getInstence = DBHelper._();
  //table definition
  static final String TABLE_NAME = "note";
  static final String COLUMN_Sno = "s_no";
  static final String COLUMN_TITLE = "title";
  static final String COLUMN_DESC = "desc";

  Database? myDB;

  // db Open( path if exist open it other wise create a new one)

  Future<Database> getDB() async {
    myDB = myDB ?? await openDB();
    return myDB!;
    // we can use this one also\/
    /*if (myDB != null) {
      return myDB!;
    } else {
      await openDB();
      return myDB!;
    }*/
  }

  Future<Database> openDB() async {
    //get a path where we store the dbfile
    Directory appDir = await getApplicationDocumentsDirectory();
    //joining path and asigning name to it
    String dbPath = join(appDir.path, "noteDB");

    return await openDatabase(
      dbPath,
      onCreate: (db, version) {
        //creating tables here

        db.execute(
          "create table $TABLE_NAME ( $COLUMN_Sno integer primary key autoincrement,$COLUMN_TITLE text, $COLUMN_DESC text)",
          // we can creating more tables with other names with only writing db.execute
        );
      },

      version: 1,
    );
  }

  // all Quaries below here

  //inserting data
  Future<bool> addNote({required String mTitle, required String mDesc}) async {
    var db = await getDB();
    int rowsEffected = await db.insert(TABLE_NAME, {
      COLUMN_TITLE: mTitle,
      COLUMN_DESC: mDesc,
    });

    return rowsEffected > 0;
  }

  //fetching data / Reading data
  Future<List<Map<String, dynamic>>> getAllnote() async {
    var db = await getDB();

    List<Map<String, dynamic>> mdata = await db.query(TABLE_NAME);

    return mdata;
  }

  //update data
  Future<bool> updateNote({
    required String Title,
    required String Desc,
    required int sno,
  }) async {
    var db = await getDB();
    int rowsEffected = await db.update(TABLE_NAME, {
      COLUMN_TITLE: Title,
      COLUMN_DESC: Desc,
    }, where: '$COLUMN_Sno = $sno');
    return rowsEffected > 0;
  }

  Future<bool> deletNote({required int sno}) async {
    var db = await getDB();
    int rowsEffected = await db.delete(
      TABLE_NAME,
      where: '$COLUMN_Sno = ?',
      whereArgs: ['$sno'],
    );
    return rowsEffected > 0;
  }
}
