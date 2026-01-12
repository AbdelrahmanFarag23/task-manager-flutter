import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

// مزود لإدارة عملية المصادقة
// Provider for managing authentication
class AuthProvider with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? _user; // المستخدم الحالي

  AuthProvider() {
    // الاستماع لتغييرات حالة المصادقة (دخول/خروج)
    _auth.authStateChanges().listen((User? user) {
      _user = user;
      notifyListeners(); // إشعار المستمعين لتحديث الواجهة
    });
  }

  User? get user => _user;
  bool get isAuthenticated => _user != null; // هل المستخدم مسجل دخوله؟

  // دالة إنشاء حساب جديد
  // Register new account function
  Future<void> register(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      rethrow; // إعادة رمي الخطأ ليتم التعامل معه في الواجهة
    }
  }

  // دالة تسجيل الدخول
  // Login function
  Future<void> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      rethrow;
    }
  }

  // دالة تسجيل الخروج
  // Logout function
  Future<void> logout() async {
    await _auth.signOut();
  }
}
