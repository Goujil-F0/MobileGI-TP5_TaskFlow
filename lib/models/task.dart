import 'package:uuid/uuid.dart';

enum TaskStatus { todo, inProgress, done }
enum TaskPriority { low, medium, high }

class Task {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final TaskStatus status;
  final TaskPriority priority;

  Task({
    String? id,
    required this.title,
    this.description = '',
    DateTime? createdAt,
    this.status = TaskStatus.todo,
    this.priority = TaskPriority.medium,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  Task copyWith({
    TaskStatus? status,
    TaskPriority? priority,
    String? title,
    String? description,
  }) {
    return Task(
      id: this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: this.createdAt,
      status: status ?? this.status,
      priority: priority ?? this.priority,
    );
  }
}