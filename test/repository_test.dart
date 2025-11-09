import 'package:flutter_test/flutter_test.dart';
import 'package:mechtasks/data/daos/list_dao.dart';
import 'package:mechtasks/data/daos/task_dao.dart';
import 'package:mechtasks/model/list_model.dart';

import 'package:mechtasks/model/task_model.dart';
import 'package:mechtasks/repositories/task_repository.dart';

void main() {
  test('create list and add task', () async {
    final repo = TaskRepository(listDao: ListDao(), taskDao: TaskDao());
    // NOTE: In unit tests you'd use an in-memory or temp DB; this example assumes it is set up
    final id = await repo.createList(TaskListModel(title: 'TestList'));
    final lists = await repo.getLists();
    expect(lists.any((l) => l.title == 'TestList'), true);

    final t = TaskModel(listId: lists.first.id!, title: 't1');
    final tid = await repo.addTask(t);
    final tasks = await repo.getTasksByList(lists.first.id!);
    expect(tasks.any((x) => x.title == 't1'), true);
  });
}
