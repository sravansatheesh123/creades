import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/task_model.dart';
import '../provider/list_provider.dart';
import '../provider/task_provider.dart';


class TaskEditorScreen extends ConsumerStatefulWidget {
  final int listId;
  final TaskModel? task;
  const TaskEditorScreen({required this.listId, this.task, Key? key}) : super(key: key);

  @override
  ConsumerState<TaskEditorScreen> createState() => _TaskEditorScreenState();
}

class _TaskEditorScreenState extends ConsumerState<TaskEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _title;
  late TextEditingController _desc;
  DateTime? _due;
  String _priority = 'medium';
  List<String> _tags = [];

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.task?.title ?? '');
    _desc = TextEditingController(text: widget.task?.description ?? '');
    _due = widget.task?.dueDate;
    _priority = widget.task?.priority ?? 'medium';
    _tags = widget.task?.tags ?? [];
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(taskRepoProvider);
    final model = TaskModel(
      id: widget.task?.id,
      listId: widget.listId,
      title: _title.text.trim(),
      description: _desc.text.trim().isEmpty ? null : _desc.text.trim(),
      dueDate: _due,
      priority: _priority,
      tags: _tags,
    );
    if (widget.task == null) {
      await repo.addTask(model);
    } else {
      await repo.updateTask(model);
    }
    await ref.read(tasksProviderFamily(widget.listId).notifier).load();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task == null ? 'New Task' : 'Edit Task'),
        actions: [
          TextButton(onPressed: _save, child: const Text('Save', style: TextStyle(color: Colors.white)))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: ListView(children: [
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'Title'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Title required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _desc,
              decoration: const InputDecoration(labelText: 'Description'),
              maxLines: 3,
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Due date'),
              subtitle: Text(_due?.toLocal().toString() ?? 'No date'),
              trailing: IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: () async {
                  final picked = await showDatePicker(context: context, initialDate: _due ?? DateTime.now(), firstDate: DateTime.now().subtract(const Duration(days: 365)), lastDate: DateTime.now().add(const Duration(days: 365 * 5)));
                  if (picked != null) setState(() => _due = picked);
                },
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _priority,
              items: const [
                DropdownMenuItem(value: 'low', child: Text('Low')),
                DropdownMenuItem(value: 'medium', child: Text('Medium')),
                DropdownMenuItem(value: 'high', child: Text('High')),
              ],
              onChanged: (v) => setState(() => _priority = v ?? 'medium'),
              decoration: const InputDecoration(labelText: 'Priority'),
            ),
            const SizedBox(height: 12),
            // simple tags input
            TextFormField(
              decoration: const InputDecoration(labelText: 'Tags (comma separated)'),
              initialValue: _tags.join(','),
              onChanged: (v) => _tags = v.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList(),
            ),
          ]),
        ),
      ),
    );
  }
}
