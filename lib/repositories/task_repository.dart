import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';

// مستودع للتعامل مع قاعدة البيانات (Firestore)
// Repository for handling database interactions (Firestore)
class TaskRepository {
  final String? userId; // معرف المستخدم الحالي

  TaskRepository({this.userId});

  // الوصول إلى مجموعة المهام في قاعدة البيانات
  // Accessing the tasks collection in the database
  CollectionReference get _tasksCollection {
    if (userId == null) {
      throw Exception('User not authenticated');
    }
    // هيكلة البيانات: users -> userId -> tasks
    return FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('tasks');
  }

  // الحصول على تدفق من المهام (تحديث تلقائي)
  // Get a stream of tasks (auto-updating)
  Stream<List<Task>> getTasks() {
    if (userId == null) return Stream.value([]);

    return _tasksCollection
        .orderBy('createdAt', descending: true) // ترتيب المهام بالأحدث
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        // حماية من الأخطاء أثناء تحويل البيانات
        // prevent parsing errors from breaking the stream
        try {
          return Task.fromFirestore(doc);
        } catch (e) {
          print('Error parsing task data: $e');
          return null;
        }
      }).where((t) => t != null).cast<Task>().toList();
    });
  }

  // إضافة مهمة جديدة
  // Add a new task
  Future<void> addTask(String title) async {
    final path = _tasksCollection.path;
    print('Attempting to add task to: $path');
    try {
      await _tasksCollection.add({
        'title': title,
        'isCompleted': false,
        'createdAt': FieldValue.serverTimestamp(), // استخدام توقيت السيرفر
      });
      print('Task added successfully to Firestore');
    } catch (e) {
      print('Error writing to Firestore: $e');
      rethrow;
    }
  }

  // تحديث حالة المهمة
  // Update task status
  Future<void> updateTaskStatus(String id, bool isCompleted) async {
    await _tasksCollection.doc(id).update({
      'isCompleted': isCompleted,
    });
  }

  // حذف مهمة
  // Delete task
  Future<void> deleteTask(String id) async {
    await _tasksCollection.doc(id).delete();
  }
}
