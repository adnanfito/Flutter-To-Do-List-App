import 'package:get/get.dart';
import 'package:to_do_list/app/models/task_model.dart';

class TaskController extends GetxController {
  final RxList<Task> tasks = <Task>[].obs;

  void addTask(Task task) {
    tasks.add(task);
  }

  void deleteTask(String taskId) {
    tasks.removeWhere((task) => task.id == taskId);
  }

  void toggleTaskCompletion(String taskId) {
    final index = tasks.indexWhere((task) => task.id == taskId);
    if (index != -1) {
      final task = tasks[index];
      tasks[index] = task.copyWith(isCompleted: !task.isCompleted);
    }
  }

  List<Task> getTodayTasks() {
    final today = DateTime.now();
    return tasks.where((task) {
      return task.deadline.year == today.year &&
          task.deadline.month == today.month &&
          task.deadline.day == today.day;
    }).toList();
  }

  List<Task> getOtherTasks() {
    final today = DateTime.now();
    return tasks.where((task) {
      return !(task.deadline.year == today.year &&
          task.deadline.month == today.month &&
          task.deadline.day == today.day);
    }).toList();
  }

  List<Task> getTasksForDate(DateTime date) {
    return tasks.where((task) {
      return task.deadline.year == date.year &&
          task.deadline.month == date.month &&
          task.deadline.day == date.day;
    }).toList();
  }

  bool hasTasksOnDate(DateTime date) {
    return tasks.any((task) {
      return task.deadline.year == date.year &&
          task.deadline.month == date.month &&
          task.deadline.day == date.day;
    });
  }
}
