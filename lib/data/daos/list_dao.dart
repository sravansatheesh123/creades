import 'package:sqflite/sqflite.dart';
import '../../model/list_model.dart';
import '../db_helper.dart';

class ListDao {
  final DBHelper _dbHelper = DBHelper.instance;

  Future<int> insert(TaskListModel list) async {
    final db = await _dbHelper.database;
    return await db.insert('task_lists', list.toMap());
  }

  Future<List<TaskListModel>> getAll() async {
    final db = await _dbHelper.database;
    final rows = await db.query('task_lists', orderBy: 'created_at DESC');
    return rows.map((r) => TaskListModel.fromMap(r)).toList();
  }

  Future<int> update(TaskListModel list) async {
    final db = await _dbHelper.database;
    return db.update('task_lists', list.toMap(), where: 'id = ?', whereArgs: [list.id]);
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return db.delete('task_lists', where: 'id = ?', whereArgs: [id]);
  }
}
