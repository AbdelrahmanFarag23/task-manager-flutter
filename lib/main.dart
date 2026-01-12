import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'providers/task_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/auth_provider.dart';
import 'screens/task_list_screen.dart';
import 'screens/login_screen.dart';

// نقطة البداية التطبيق
// App entry point
void main() async {
  // التأكد من تهيئة Flutter قبل تشغيل أي كود آخر
  WidgetsFlutterBinding.ensureInitialized();
  
  // تهيئة Firebase باستخدام الإعدادات الخاصة بالمنصة
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // تشغيل التطبيق
  runApp(const MyApp());
}

// الويدجت الرئيسي للتطبيق
// Main App Widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MultiProvider يسمح لنا بتوفير عدة مزودين في أعلى شجرة الويدجت
    return MultiProvider(
      providers: [
        // مزود المصادقة (تسجيل الدخول/الخروج)
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        
        // مزود المهام، يعتمد على AuthProvider لتحديث المهام بناءً على المستخدم الحالي
        ChangeNotifierProxyProvider<AuthProvider, TaskProvider>(
          create: (_) => TaskProvider(),
          update: (_, auth, taskProvider) =>
              taskProvider!..update(auth.user?.uid),
        ),
        
        // مزود الثيم (الوضع الليلي/النهاري)
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer2<ThemeProvider, AuthProvider>(
        builder: (context, themeProvider, authProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false, // إخفاء شريط الديباج
            title: 'Task Manager',
            
            // إعدادات الثيم النهاري
            theme: ThemeData(
              useMaterial3: true,
              colorSchemeSeed: Colors.blue,
              brightness: Brightness.light,
            ),
            
            // إعدادات الثيم الليلي
            darkTheme: ThemeData(
              useMaterial3: true,
              colorSchemeSeed: Colors.blue,
              brightness: Brightness.dark,
            ),
            
            // تحديد وضع الثيم الحالي
            themeMode: themeProvider.themeMode,
            
            // توجيه المستخدم: إذا كان مسجلاً للدخول، اذهب لقائمة المهام، وإلا لشاشة الدخول
            home: authProvider.isAuthenticated
                ? const TaskListScreen()
                : const LoginScreen(),
          );
        },
      ),
    );
  }
}
