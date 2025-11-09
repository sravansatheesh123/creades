import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/list_model.dart';
import '../model/task_model.dart';
import '../provider/task_provider.dart';
import '../widgets/task_tile.dart';
import 'task_editor.dart';

class TasksScreen extends ConsumerWidget {
  final TaskListModel list;
  const TasksScreen({required this.list, Key? key}) : super(key: key);

  void _showEditor(BuildContext context, WidgetRef ref, {TaskModel? task}) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => TaskEditorScreen(listId: list.id!, task: task)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksState = ref.watch(tasksProviderFamily(list.id!));
    return Scaffold(
      appBar: AppBar(
        title: Text(list.title),
        actions: [
          PopupMenuButton<String>(
            onSelected: (v) {
              // implement filtering and sorting actions
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'filter_todo', child: Text('Filter: Todo')),
              const PopupMenuItem(value: 'sort_due', child: Text('Sort by due date')),
            ],
          )
        ],
      ),
      body: tasksState.when(
        data: (tasks) {
          if (tasks.isEmpty) return const Center(child: Text('No tasks yet'));
          return ListView.separated(
            itemCount: tasks.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, idx) {
              final t = tasks[idx];
              return TaskTile(
                task: t,
                onTap: () => _showEditor(context, ref, task: t),
                onToggle: () => ref.read(tasksProviderFamily(list.id!).notifier).toggleComplete(t),
                onDelete: () => ref.read(tasksProviderFamily(list.id!).notifier).delete(t.id!),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showEditor(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }
}
