import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';

class TaskCard extends ConsumerWidget {
  final Task task;
  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: ListTile(
        title: Text(task.title, style: TextStyle(
          decoration: task.status == TaskStatus.done ? TextDecoration.lineThrough : null
        )),
        subtitle: Text("${task.priority.name} - ${task.description}"),
        trailing: Checkbox(
          value: task.status == TaskStatus.done,
          onChanged: (_) => ref.read(taskListProvider.notifier).toggleStatus(task.id),
        ),
      ),
    );
  }
}