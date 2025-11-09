class TaskModel {
  final int? id;
  final int listId;
  final String title;
  final String? description;
  final DateTime? dueDate;
  final String priority; // low/medium/high
  final String status; // todo/in-progress/done
  final List<String> tags;
  final bool completed;
  final DateTime createdAt;

  TaskModel({
    this.id,
    required this.listId,
    required this.title,
    this.description,
    this.dueDate,
    this.priority = 'medium',
    this.status = 'todo',
    List<String>? tags,
    this.completed = false,
    DateTime? createdAt,
  })  : tags = tags ?? [],
        createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() => {
    'id': id,
    'list_id': listId,
    'title': title,
    'description': description,
    'due_date': dueDate?.toIso8601String(),
    'priority': priority,
    'status': status,
    'tags': tags.join(','),
    'completed': completed ? 1 : 0,
    'created_at': createdAt.toIso8601String(),
  };

  factory TaskModel.fromMap(Map<String, dynamic> m) => TaskModel(
    id: m['id'] as int?,
    listId: m['list_id'] as int,
    title: m['title'] as String,
    description: m['description'] as String?,
    dueDate: m['due_date'] == null ? null : DateTime.parse(m['due_date'] as String),
    priority: m['priority'] as String? ?? 'medium',
    status: m['status'] as String? ?? 'todo',
    tags: (m['tags'] as String?)?.split(',').where((s) => s.isNotEmpty).toList() ?? [],
    completed: (m['completed'] as int?) == 1,
    createdAt: DateTime.parse(m['created_at'] as String),
  );

  TaskModel copyWith({
    int? id,
    int? listId,
    String? title,
    String? description,
    DateTime? dueDate,
    String? priority,
    String? status,
    List<String>? tags,
    bool? completed,
  }) {
    return TaskModel(
      id: id ?? this.id,
      listId: listId ?? this.listId,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      tags: tags ?? this.tags,
      completed: completed ?? this.completed,
      createdAt: createdAt,
    );
  }
}
