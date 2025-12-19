import 'package:flutter_riverpod/flutter_riverpod.dart';

class Task {
  final String id;
  final String title;
  final DateTime createdAt;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.createdAt,
    this.isCompleted = false,
  });
}

// Используем простой StateProvider для временного хранения
final taskProvider = StateProvider<List<Task>>((ref) => []);

// Вспомогательные функции для работы с задачами
void addTask(WidgetRef ref, String title) {
  final newTask = Task(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    title: title,
    createdAt: DateTime.now(),
  );
  final currentTasks = ref.read(taskProvider);
  ref.read(taskProvider.notifier).state = [...currentTasks, newTask];
}

void toggleTask(WidgetRef ref, String id) {
  final currentTasks = ref.read(taskProvider);
  final updatedTasks = currentTasks.map((task) {
    if (task.id == id) {
      return Task(
        id: task.id,
        title: task.title,
        createdAt: task.createdAt,
        isCompleted: !task.isCompleted,
      );
    }
    return task;
  }).toList();
  ref.read(taskProvider.notifier).state = updatedTasks;
}

void removeTask(WidgetRef ref, String id) {
  final currentTasks = ref.read(taskProvider);
  final updatedTasks = currentTasks.where((task) => task.id != id).toList();
  ref.read(taskProvider.notifier).state = updatedTasks;
}

List<Task> getTasksForPlant(List<Task> allTasks, String plantName) {
  return allTasks.where((task) =>
      task.title.toLowerCase().contains(plantName.toLowerCase())
  ).toList();
}