import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:to_do_list/app/config/app_theme.dart';
import 'package:to_do_list/app/controllers/task_controller.dart';
import 'package:to_do_list/app/models/task_model.dart';
import 'package:to_do_list/app/routes/app_routes.dart';

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({Key? key}) : super(key: key);

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _deadlineController;
  String _selectedCategory = 'Work';
  DateTime? _selectedDate;
  bool _isLoading = false;

  final List<String> _categories = ['Work', 'Personal', 'Learning', 'Meeting'];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
    _deadlineController = TextEditingController();
    _selectedDate = DateTime.now();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _deadlineController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2025, 12, 31),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _deadlineController.text =
            '${picked.day}/${picked.month}/${picked.year}';
      });
    }
  }

  void _saveTask() async {
    if (_titleController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Judul tugas tidak boleh kosong',
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    if (_descriptionController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Deskripsi tugas tidak boleh kosong',
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final taskController = Get.find<TaskController>();
      final newTask = Task(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text,
        description: _descriptionController.text,
        deadline: _selectedDate ?? DateTime.now(),
        category: _selectedCategory,
        isCompleted: false,
      );

      taskController.addTask(newTask);

      // Tampilkan notifikasi sukses dengan durasi lebih lama (3 detik)
      Get.snackbar(
        'Sukses! 🎉',
        'Tugas "${_titleController.text}" berhasil ditambahkan',
        backgroundColor: AppColors.success,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );

      // Redirect ke home page setelah delay yang cukup (1.5 detik)
      await Future.delayed(const Duration(milliseconds: 1500));
      Get.offNamed(AppRoutes.home);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Terjadi kesalahan: $e',
        backgroundColor: AppColors.danger,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Tugas Baru'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title Field
              _buildLabel('Judul Tugas'),
              const SizedBox(height: 8),
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  hintText: 'Masukkan judul tugas',
                  prefixIcon: const Icon(Icons.title),
                ),
                maxLines: 1,
                enabled: !_isLoading,
              ),
              const SizedBox(height: 24),

              // Description Field
              _buildLabel('Deskripsi'),
              const SizedBox(height: 8),
              TextField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  hintText: 'Masukkan deskripsi tugas',
                  prefixIcon: const Icon(Icons.description),
                ),
                maxLines: 5,
                enabled: !_isLoading,
              ),
              const SizedBox(height: 24),

              // Deadline Field
              _buildLabel('Tanggal Deadline'),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _isLoading ? null : () => _selectDate(context),
                child: TextField(
                  controller: _deadlineController,
                  decoration: InputDecoration(
                    hintText: 'Pilih tanggal deadline',
                    prefixIcon: const Icon(Icons.calendar_today),
                    suffixIcon: const Icon(Icons.arrow_drop_down),
                  ),
                  enabled: false,
                ),
              ),
              const SizedBox(height: 24),

              // Category Dropdown
              _buildLabel('Kategori'),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey[100],
                ),
                child: DropdownButton<String>(
                  value: _selectedCategory,
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: _categories.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Row(
                        children: [
                          const Icon(Icons.label),
                          const SizedBox(width: 12),
                          Text(value),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: _isLoading
                      ? null
                      : (String? newValue) {
                          setState(() {
                            _selectedCategory = newValue!;
                          });
                        },
                ),
              ),
              const SizedBox(height: 48),

              // Save Button dengan Loading State
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _isLoading ? null : _saveTask,
                  icon: _isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : const Icon(Icons.save),
                  label: Text(_isLoading ? 'Menyimpan...' : 'Simpan Tugas'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: _isLoading
                        ? AppColors.primary.withOpacity(0.6)
                        : AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Cancel Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _isLoading ? null : () => Get.back(),
                  icon: const Icon(Icons.close),
                  label: const Text('Batal'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    foregroundColor: _isLoading
                        ? Colors.grey
                        : AppColors.primary,
                    side: BorderSide(
                      color: _isLoading ? Colors.grey : AppColors.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: AppColors.dark,
      ),
    );
  }
}
