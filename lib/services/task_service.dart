import '../models/task.dart';

class TaskService {
  // On simule une base de données en mémoire
  final List<Task> _mockDatabase = [
    Task(title: "Installer Flutter", description: "Configuration du SDK", priority: TaskPriority.high, status: TaskStatus.done),
    Task(title: "Apprendre Riverpod", description: "Comprendre les providers", priority: TaskPriority.high, status: TaskStatus.inProgress),
  ];

  // Récupérer toutes les tâches
  Future<List<Task>> fetchTasks() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulation réseau
    return List.from(_mockDatabase);
  }

  // Ajouter une tâche
  Future<void> addTask(Task task) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _mockDatabase.add(task);
  }

  // Mettre à jour une tâche (statut, etc.)
  Future<void> updateTask(Task updatedTask) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _mockDatabase.indexWhere((t) => t.id == updatedTask.id);
    if (index != -1) {
      _mockDatabase[index] = updatedTask;
    }
  }

  // Supprimer une tâche (Utile pour le bonus)
  Future<void> deleteTask(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _mockDatabase.removeWhere((t) => t.id == id);
  }
}