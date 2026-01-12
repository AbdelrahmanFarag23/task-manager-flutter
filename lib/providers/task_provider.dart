import 'dart:async';
import 'package:flutter/material.dart';
import '../models/task.dart';
import '../repositories/task_repository.dart';

// أنواع الفلترة المتاحة
enum TaskFilter { all, completed, pending }

// مزود لإدارة حالة المهام
// Provider for managing tasks state
class TaskProvider with ChangeNotifier {
  TaskRepository _repository = TaskRepository();

  TaskFilter _filter = TaskFilter.all; // الفلتر المختار حالياً
  String _searchQuery = ''; // نص البحث الحالي
  List<Task> _allTasks = []; // كل المهام
  List<Task> _filteredTasks = []; // المهام المعروضة بعد الفلترة والبحث
  bool _isLoading = false; // حالة التحميل
  
  StreamSubscription? _tasksSubscription;

  // تحديث المزود عند تغير المستخدم
  void update(String? userId) {
    print('TaskProvider updated with userId: $userId');
    _repository = TaskRepository(userId: userId);
    _tasksSubscription?.cancel();
    
    if (userId != null) {
      _isLoading = true;
      notifyListeners(); // إعلام الواجهة ببدء التحميل
      
      // الاستماع لتغييرات البيانات في قاعدة البيانات
      _tasksSubscription = _repository.getTasks().listen((tasks) {
        _allTasks = tasks;
        _isLoading = false;
        _applyFilters(); // تطبيق الفلاتر عند وصول بيانات جديدة
      }, onError: (error) {
        print('Error in tasks stream: $error'); // طباعة الخطأ للمساعدة في التصحيح
        _isLoading = false;
        notifyListeners();
      });
    } else {
      _allTasks = [];
      _filteredTasks = [];
      _isLoading = false;
      notifyListeners();
    }
  }

  List<Task> get filteredTasks => _filteredTasks;
  TaskFilter get filter => _filter;
  String get searchQuery => _searchQuery;
  List<Task> get allTasks => _allTasks;
  bool get isLoading => _isLoading;

  // تحديث نوع الفلتر
  void updateFilter(TaskFilter newFilter) {
    _filter = newFilter;
    _applyFilters();
  }

  // تحديث نص البحث
  void updateSearchQuery(String newQuery) {
    _searchQuery = newQuery;
    _applyFilters();
  }

  // تطبيق الفلتر والبحث على قائمة المهام
  void _applyFilters() {
    var filtered = _allTasks;

    // تطبيق الفلترة حسب الحالة
    if (_filter == TaskFilter.completed) {
      filtered = filtered.where((t) => t.isCompleted).toList();
    } else if (_filter == TaskFilter.pending) {
      filtered = filtered.where((t) => !t.isCompleted).toList();
    }

    // تطبيق البحث
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((t) =>
          t.title.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }

    _filteredTasks = filtered;
    notifyListeners(); // تحديث الواجهة
  }

  @override
  void dispose() {
    _tasksSubscription?.cancel();
    super.dispose();
  }

  // إضافة مهمة جديدة
  Future<void> addTask(String title) async {
    try {
      await _repository.addTask(title);
    } catch (e) {
      print('Error adding task: $e');
      rethrow;
    }
  }

  // تغيير حالة المهمة (مكتملة/غير مكتملة)
  Future<void> toggleTask(Task task) async {
    try {
      await _repository.updateTaskStatus(task.id, !task.isCompleted);
    } catch (e) {
      print('Error toggling task: $e');
      rethrow;
    }
  }

  // حذف مهمة
  Future<void> deleteTask(String id) async {
    try {
      await _repository.deleteTask(id);
    } catch (e) {
      print('Error deleting task: $e');
      rethrow;
    }
  }
}
