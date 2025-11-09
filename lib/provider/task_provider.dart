import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/task_model.dart';
import '../repositories/task_repository.dart';
import 'list_provider.dart';

final tasksProviderFamily = StateNotifierProvider.family<TasksNotifier, AsyncValue<List<TaskModel>>, int>(
      (ref, listId) => TasksNotifier(ref.read(taskRepoProvider), listId),
);

class TasksNotifier extends StateNotifier<AsyncValue<List<TaskModel>>> {
  final TaskRepository _repo;
  final int listId;
  TasksNotifier(this._repo, this.listId) : super(const AsyncValue.loading()) {
    load();
  }

  Future<void> load() async {
    try {
      final tasks = await _repo.getTasksByList(listId);
      state = AsyncValue.data(tasks);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> add(TaskModel t) async {
    try {
      await _repo.addTask(t);
      await load();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> update(TaskModel t) async {
    try {
      await _repo.updateTask(t);
      await load();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> toggleComplete(TaskModel t) async {
    final toggled = t.copyWith(completed: !t.completed, status: !t.completed ? 'done' : t.status);
    await update(toggled);
  }

  Future<void> delete(int id) async {
    await _repo.deleteTask(id);
    await load();
  }

  Future<void> search(String q) async {
    try {
      final results = await _repo.searchTasks(q);
      state = AsyncValue.data(results.where((r) => r.listId == listId).toList());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
