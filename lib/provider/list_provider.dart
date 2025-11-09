import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/list_model.dart';
import '../repositories/task_repository.dart';

final taskRepoProvider = Provider((ref) => TaskRepository());

final listsProvider = StateNotifierProvider<ListsNotifier, AsyncValue<List<TaskListModel>>>(
      (ref) => ListsNotifier(ref.read(taskRepoProvider)),
);

class ListsNotifier extends StateNotifier<AsyncValue<List<TaskListModel>>> {
  final TaskRepository repo;
  ListsNotifier(this.repo) : super(const AsyncValue.loading()) {
    load();
  }

  Future<void> load() async {
    try {
      final lists = await repo.getLists();
      state = AsyncValue.data(lists);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> add(String title) async {
    try {
      await repo.createList(TaskListModel(title: title));
      await load();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> rename(int id, String newTitle) async {
    final cur = state.value ?? [];
    final existing = cur.firstWhere((l) => l.id == id);
    final updated = TaskListModel(id: existing.id, title: newTitle, createdAt: existing.createdAt);
    await repo.renameList(updated);
    await load();
  }

  Future<void> delete(int id) async {
    await repo.deleteList(id);
    await load();
  }
}
