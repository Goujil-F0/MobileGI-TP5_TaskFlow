import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';

class AddTaskScreen extends ConsumerStatefulWidget {
  const AddTaskScreen({super.key});

  @override
  ConsumerState<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends ConsumerState<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  String _title = '';
  String _desc = '';
  TaskPriority _priority = TaskPriority.medium;

  void _saveTask() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      ref.read(taskListProvider.notifier).addTask(
        Task(title: _title, description: _desc, priority: _priority),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Task")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: "Title (Required)"),
                validator: (val) => val == null || val.isEmpty ? "Enter a title" : null,
                onSaved: (val) => _title = val!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Description (Optional)"),
                onSaved: (val) => _desc = val ?? '',
              ),
              DropdownButtonFormField<TaskPriority>(
                value: _priority,
                items: TaskPriority.values.map((p) => DropdownMenuItem(value: p, child: Text(p.name))).toList(),
                onChanged: (val) => setState(() => _priority = val!),
                decoration: const InputDecoration(labelText: "Priority"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _saveTask, child: const Text("Save Task")),
            ],
          ),
        ),
      ),
    );
  }
}