import 'package:flutter/material.dart';
import '../model/task_model.dart';
import 'tag_chip.dart';

class TaskTile extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onToggle;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const TaskTile({required this.task, required this.onToggle, this.onTap, this.onDelete, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final titleStyle = task.completed
        ? const TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey)
        : null;
    return ListTile(
      onTap: onTap,
      leading: Checkbox(value: task.completed, onChanged: (_) => onToggle()),
      title: Text(task.title, style: titleStyle),
      subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (task.dueDate != null) Text('Due ${task.dueDate!.toLocal()}'),
        Wrap(spacing: 6, children: task.tags.map((t) => TagChip(label: t)).toList()),
      ]),
      trailing: IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
    );
  }
}
