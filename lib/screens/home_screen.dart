import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task_flow/models/task.dart';
import '../providers/task_provider.dart';
import '../providers/filter_provider.dart';
import '../providers/search_provider.dart';
import '../widgets/filter_bar.dart';
import '../widgets/task_card.dart';
import 'add_task_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(taskListProvider);
    final stats = ref.watch(taskStatsProvider);
    final filter = ref.watch(filterProvider);
    final query = ref.watch(searchProvider).toLowerCase();

    // Logic for Real-time filtering and searching
    final filteredTasks = tasks.where((task) {
      final matchesSearch = task.title.toLowerCase().contains(query) || 
                            task.description.toLowerCase().contains(query);
      if (!matchesSearch) return false;

      if (filter == "Done") return task.status == TaskStatus.done;
      if (filter == "In Progress") return task.status == TaskStatus.inProgress;
      if (filter == "High Priority") return task.priority == TaskPriority.high;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("TaskFlow"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(110),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: "Search tasks...", 
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder()
                  ),
                  onChanged: (val) => ref.read(searchProvider.notifier).state = val,
                ),
              ),
              const FilterBar(),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          ListTile(
            title: Text(
              "Total: ${stats['total']} | Completed: ${stats['completed']}",
              textAlign: TextAlign.center, // Move it inside the Text widget
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredTasks.length,
              itemBuilder: (context, index) => TaskCard(task: filteredTasks[index]),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddTaskScreen())),
        child: const Icon(Icons.add),
      ),
    );
  }
}