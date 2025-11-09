class TaskListModel {
  final int? id;
  final String title;
  final DateTime createdAt;

  TaskListModel({this.id, required this.title, DateTime? createdAt})
      : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'created_at': createdAt.toIso8601String(),
  };

  factory TaskListModel.fromMap(Map<String, dynamic> m) => TaskListModel(
    id: m['id'] as int?,
    title: m['title'] as String,
    createdAt: DateTime.parse(m['created_at'] as String),
  );
}
