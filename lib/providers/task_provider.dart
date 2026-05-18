import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task.dart';
import '../services/task_service.dart';

// 1. Provider pour le service (Singleton)
final taskServiceProvider = Provider<TaskService>((ref) => TaskService());

// 2. StateNotifier pour la logique métier
class TaskListNotifier extends StateNotifier<List<Task>> {
  final TaskService _service;

  TaskListNotifier(this._service) : super([]) {
    loadTasks(); // Charger les données au démarrage
  }

  // Charger les tâches depuis le service
  Future<void> loadTasks() async {
    state = await _service.fetchTasks();
  }

  // Ajouter une tâche via le service
  Future<void> addTask(Task task) async {
    await _service.addTask(task);
    await loadTasks(); // Rafraîchir la liste après l'ajout
  }

  // Changer le statut via le service
  Future<void> toggleStatus(String id) async {
    final task = state.firstWhere((t) => t.id == id);
    final updatedTask = task.copyWith(
      status: task.status == TaskStatus.done ? TaskStatus.todo : TaskStatus.done
    );
    
    await _service.updateTask(updatedTask);
    await loadTasks(); // Rafraîchir la liste
  }
}

// 3. Le provider qui lie le Notifier au Service
final taskListProvider = StateNotifierProvider<TaskListNotifier, List<Task>>((ref) {
  final service = ref.watch(taskServiceProvider);
  return TaskListNotifier(service);
});

// --- Les autres providers restent identiques ---

final taskStatsProvider = Provider((ref) {
  final tasks = ref.watch(taskListProvider);
  final total = tasks.length;
  final completed = tasks.where((t) => t.status == TaskStatus.done).length;
  return {'total': total, 'completed': completed};
});

final initialTasksProvider = FutureProvider<List<Task>>((ref) async {
  final service = ref.watch(taskServiceProvider);
  return await service.fetchTasks();
});