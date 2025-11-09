import 'package:sqflite/sqflite.dart';
import '../../model/task_model.dart';
import '../db_helper.dart';

class TaskDao {
  final DBHelper _dbHelper = DBHelper.instance;

  Future<int> insert(TaskModel task) async {
    final db = await _dbHelper.database;
    return await db.insert('tasks', task.toMap());
  }

  Future<List<TaskModel>> getByList(int listId) async {
    final db = await _dbHelper.database;
    final rows = await db.query('tasks', where: 'list_id = ?', whereArgs: [listId], orderBy: 'due_date ASC NULLS LAST');
    return rows.map((r) => TaskModel.fromMap(r)).toList();
  }

  Future<List<TaskModel>> search(String q) async {
    final db = await _dbHelper.database;
    final rows = await db.rawQuery('''
      SELECT * FROM tasks
      WHERE title LIKE ? OR tags LIKE ?
      ORDER BY due_date IS NULL, due_date ASC
    ''', ['%$q%', '%$q%']);
    return rows.map((r) => TaskModel.fromMap(r)).toList();
  }

  Future<int> update(TaskModel task) async {
    final db = await _dbHelper.database;
    return db.update('tasks', task.toMap(), where: 'id = ?', whereArgs: [task.id]);
  }

  Future<int> delete(int id) async {
    final db = await _dbHelper.database;
    return db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }
}
