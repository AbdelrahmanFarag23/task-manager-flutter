import 'package:flutter/material.dart';
import '../models/task.dart';

// عنصر واجهة يمثل مهمة واحدة في القائمة
// Widget representing a single task in the list
class TaskTile extends StatelessWidget {
  final Task task; // كائن المهمة
  final VoidCallback onToggle; // عند تغيير حالة الإنجاز
  final VoidCallback onDelete; // عند الحذف

  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card( // استخدام بطاقة لإعطاء شكل أجمل
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text(
          task.title,
          style: TextStyle(
            // وضع خط على النص إذا كانت المهمة مكتملة
            decoration: task.isCompleted ? TextDecoration.lineThrough : null,
          ),
        ),
        leading: Checkbox(
          value: task.isCompleted,
          onChanged: (_) => onToggle(), // تنفيذ دالة التغيير عند الضغط
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red), // أيقونة الحذف باللون الأحمر
          onPressed: onDelete,
        ),
      ),
    );
  }
}
