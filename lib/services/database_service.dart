import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';
import 'package:sqflite_tutorial/models/task_model.dart';

class DatabaseService {
  static Database? _db;
  static final DatabaseService instance = DatabaseService._constructor();

  final String _tasksTableName = "tasks";
  final String _tasksIdColumnName = 'id';
  final String _tasksContentColumnName = 'content';
  final String _tasksStatusColumnName = 'status';

  DatabaseService._constructor();

  Future<Database>get database async {
    if (_db != null)
      return _db!;
    _db = await getDatabase();
    return _db!;
  }

  Future<Database> getDatabase() async {

    final databaseDirPath = await getDatabasesPath();
    final databasePath = join(databaseDirPath, "master_db.db");

    final database = await openDatabase(
      databasePath,
      version: 1,
      onCreate: (db, version){
        db.execute('''
        CREATE TABLE $_tasksTableName (
          $_tasksIdColumnName INTEGER PRIMARY KEY,
          $_tasksContentColumnName TEXT NOT NULL,
          $_tasksStatusColumnName INTEGER NOT NULL
        )
        ''');
      },
    );
    return database;

  }

  void addTask(String content) async {
    try{
      final db = await database;
      await db.insert(
          _tasksTableName,
          {
            _tasksContentColumnName: content,
            _tasksStatusColumnName: 0,
          }
      );
      print ('success insert');
    }catch(e){
      print('error $e');
    }
  }

  Future<List<TasksModel>?> getTasks() async {
    try{
      final db = await database;
      final data = await db.query(_tasksTableName);
      List<TasksModel> tasks = data.map((e) => TasksModel(
          id: e["id"] as int, status: e["status"] as int, content: e["content"] as String
        )
      ).toList();
      return tasks;
    }catch(e){
      print('error $e');
    }
  }

  void updateTaskStatus(int id, int status) async{
    try{
      final db = await database;
      await db.update(_tasksTableName,
          {
          _tasksStatusColumnName: status,
          },
        where: 'id = ?',
        whereArgs: [
          id,
        ]
      );
    }catch(e){
      print('error $e');
    }
  }

  void deleteTask(int id) async{
    final db = await database;
    await db.delete(
      _tasksTableName,
      where: 'id = ? ',
      whereArgs: [
        id
      ],
    );
  }

}