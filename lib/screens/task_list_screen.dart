import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../providers/theme_provider.dart';
import '../providers/auth_provider.dart';
import '../utils/task_pdf_exporter.dart';
import '../widgets/task_tile.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/loading_indicator.dart';

// شاشة عرض قائمة المهام
// Screen for displaying the list of tasks
class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // استخدام Consumer للاستماع للتغييرات في مزود المهام
    return Consumer<TaskProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: AppBar(
            actions: [
              // زر تبديل الثيم (ليلي/نهاري)
              Consumer<ThemeProvider>(
                builder: (context, themeProvider, _) {
                  return IconButton(
                    icon: Icon(themeProvider.isDarkMode
                        ? Icons.light_mode
                        : Icons.dark_mode),
                    tooltip: 'Toggle Theme',
                    onPressed: () {
                      themeProvider.toggleTheme();
                    },
                  );
                },
              ),
              // زر تصدير المهام إلى PDF
              IconButton(
                icon: const Icon(Icons.picture_as_pdf),
                tooltip: 'Export Tasks to PDF',
                onPressed: () {
                  TaskPdfExporter.exportTasksToPdf(provider.allTasks);
                },
              ),
              // زر تسجيل الخروج
              IconButton(
                icon: const Icon(Icons.logout),
                tooltip: 'Logout',
                onPressed: () {
                  Provider.of<AuthProvider>(context, listen: false).logout();
                },
              ),
            ],
            // حقل البحث في العنوان
            title: TextField(
              decoration: const InputDecoration(
                hintText: 'Search tasks...',
                border: InputBorder.none,
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) => provider.updateSearchQuery(value),
            ),
            // شريط الفلترة أسفل العنوان
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(60),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _FilterChip(
                      label: 'All',
                      isSelected: provider.filter == TaskFilter.all,
                      onSelected: () => provider.updateFilter(TaskFilter.all),
                    ),
                    const SizedBox(width: 8),
                    _FilterChip(
                      label: 'Completed',
                      isSelected: provider.filter == TaskFilter.completed,
                      onSelected: () =>
                          provider.updateFilter(TaskFilter.completed),
                    ),
                    const SizedBox(width: 8),
                    _FilterChip(
                      label: 'Pending',
                      isSelected: provider.filter == TaskFilter.pending,
                      onSelected: () =>
                          provider.updateFilter(TaskFilter.pending),
                    ),
                  ],
                ),
              ),
            ),
          ),
          body: Builder(
            builder: (context) {
              // إذا كان هناك تحميل، اعرض مؤشر التحميل
              if (provider.isLoading) {
                return const LoadingIndicator();
              }

              final tasks = provider.filteredTasks;

              // إذا لم تكن هناك مهام، اعرض حالة فارغة
              if (tasks.isEmpty) {
                return const EmptyStateWidget(
                  icon: Icons.task_alt,
                  message: 'No tasks found.',
                );
              }

              // عرض قائمة المهام
              return ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  return TaskTile(
                    task: task,
                    onToggle: () => provider.toggleTask(task),
                    onDelete: () => provider.deleteTask(task.id),
                  );
                },
              );
            },
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => _showAddTaskDialog(context),
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }

  // دالة لإظهار نافذة إضافة مهمة
  void _showAddTaskDialog(BuildContext context) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add Task'),
        content: TextField(controller: controller),
        actions: [
          TextButton(
            onPressed: () async {
              if (controller.text.isNotEmpty) {
                try {
                  await Provider.of<TaskProvider>(context, listen: false)
                      .addTask(controller.text);
                  if (context.mounted) Navigator.pop(context);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Error adding task: $e')),
                    );
                  }
                }
              }
            },
            child: const Text('ADD'),
          ),
        ],
      ),
    );
  }
}

// ويدجت داخلي لزر الفلترة
class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onSelected;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onSelected(),
    );
  }
}
