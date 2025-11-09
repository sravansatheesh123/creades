import 'package:sqflite/sqflite.dart';

Future<void> runMigrations(Database db, int from, int to) async {
  // Example migration: v1 -> v2 add tags column (was present but ensure safe migration)
  if (from < 2 && to >= 2) {
    await db.execute('''
      ALTER TABLE tasks RENAME TO tasks_old;
    ''');

    await db.execute('''
      CREATE TABLE tasks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        list_id INTEGER NOT NULL,
        title TEXT NOT NULL,
        description TEXT,
        due_date TEXT,
        priority TEXT,
        status TEXT,
        tags TEXT,
        completed INTEGER DEFAULT 0,
        created_at TEXT NOT NULL,
        FOREIGN KEY(list_id) REFERENCES task_lists(id) ON DELETE CASCADE
      );
    ''');

    await db.execute('''
      INSERT INTO tasks (id, list_id, title, description, due_date, priority, status, tags, completed, created_at)
      SELECT id, list_id, title, description, due_date, priority, status, IFNULL(tags, ''), completed, created_at FROM tasks_old;
    ''');
    await db.execute('DROP TABLE tasks_old;');
  }
}
