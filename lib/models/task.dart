import 'package:cloud_firestore/cloud_firestore.dart';

// نموذج البيانات للمهمة
// Data model for Task
class Task {
  String id; // المعرف الفريد للمهمة
  String title; // عنوان المهمة
  bool isCompleted; // حالة المهمة (مكتملة أم لا)
  Timestamp createdAt; // تاريخ ووقت الإنشاء

  Task({
    required this.id,
    required this.title,
    this.isCompleted = false, // القيمة الافتراضية غير مكتملة
    Timestamp? createdAt,
  }) : createdAt = createdAt ?? Timestamp.now(); // إذا لم يحدد، نستخدم الوقت الحالي

  // إنشاء كائن مهمة من مستند فايربيس
  // Create Task object from Firestore document
  factory Task.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;
    
    // معالجة حالة التاريخ الفارغ (يحدث عند الإضافة محلياً قبل المزامنة)
    // Handle potential null timestamp (latency compensation)
    Timestamp createdTimestamp;
    try {
      final rawDate = data?['createdAt'];
      if (rawDate is Timestamp) {
        createdTimestamp = rawDate;
      } else {
        createdTimestamp = Timestamp.now();
      }
    } catch (_) {
      createdTimestamp = Timestamp.now();
    }

    return Task(
      id: doc.id,
      title: data?['title'] as String? ?? '',
      isCompleted: data?['isCompleted'] as bool? ?? false,
      createdAt: createdTimestamp,
    );
  }

  // تحويل كائن المهمة إلى خريطة بيانات لحفظها في فايربيس
  // Convert Task object to Map for Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'isCompleted': isCompleted,
      'createdAt': createdAt,
    };
  }
}
