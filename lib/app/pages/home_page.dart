import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:to_do_list/app/config/app_theme.dart';
import 'package:to_do_list/app/controllers/task_controller.dart';
import 'package:to_do_list/app/models/task_model.dart';
import 'package:to_do_list/app/routes/app_routes.dart';
import 'package:intl/intl.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  String _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'work':
        return '🔴';
      case 'personal':
        return '🟢';
      case 'learning':
        return '🔵';
      case 'meeting':
        return '🟡';
      default:
        return '⚫';
    }
  }

  @override
  Widget build(BuildContext context) {
    final TaskController taskController = Get.find<TaskController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Master'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () => Get.toNamed(AppRoutes.calendar),
          ),
        ],
      ),
      body: Obx(
        () => SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Today's Tasks Section
                _buildSectionHeader(
                  'Tugas Hari Ini',
                  taskController.getTodayTasks().length,
                ),
                const SizedBox(height: 12),
                taskController.getTodayTasks().isEmpty
                    ? _buildEmptyState('Tidak ada tugas hari ini')
                    : Column(
                        children: List.generate(
                          taskController.getTodayTasks().length,
                          (index) => _buildTaskCard(
                            taskController.getTodayTasks()[index],
                            _getCategoryColor,
                          ),
                        ),
                      ),
                const SizedBox(height: 32),
                // Other Tasks Section
                _buildSectionHeader(
                  'Tugas Lainnya',
                  taskController.getOtherTasks().length,
                ),
                const SizedBox(height: 12),
                taskController.getOtherTasks().isEmpty
                    ? _buildEmptyState('Tidak ada tugas lainnya')
                    : Column(
                        children: List.generate(
                          taskController.getOtherTasks().length,
                          (index) => _buildTaskCard(
                            taskController.getOtherTasks()[index],
                            _getCategoryColor,
                          ),
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.addTask),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSectionHeader(String title, int count) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.dark,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '$count',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(String message) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.light,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Column(
          children: [
            const Icon(Icons.task_alt, size: 48, color: Colors.grey),
            const SizedBox(height: 12),
            Text(
              message,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskCard(Task task, Function(String) getCategoryColor) {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.taskDetail, arguments: task),
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    getCategoryColor(task.category),
                    style: const TextStyle(fontSize: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          task.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.dark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          task.category,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.grey[400],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                task.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        size: 14,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        DateFormat('dd MMM yyyy').format(task.deadline),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: task.isCompleted
                          ? AppColors.success.withOpacity(0.1)
                          : AppColors.light,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      task.isCompleted ? 'Selesai ✓' : 'Belum Selesai',
                      style: TextStyle(
                        fontSize: 11,
                        color: task.isCompleted
                            ? AppColors.success
                            : AppColors.warning,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
