import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/app_text_field.dart';
import '../widgets/custom_button.dart';
import '../widgets/loading_indicator.dart';

// شاشة تسجيل الدخول وإنشاء حساب جديد
// Login and Registration Screen
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // متحكمات لحقول الإدخال
  // Controllers for input fields
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  bool _isLogin = true; // هل نحن في وضع تسجيل الدخول أم إنشاء حساب؟
  bool _isLoading = false; // هل يتم التحميل حاليا؟

  // دالة لإرسال البيانات (تسجيل الدخول أو إنشاء حساب)
  // Submit function (Login or Register)
  Future<void> _submit() async {
    setState(() => _isLoading = true); // بدء التحميل
    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      if (_isLogin) {
        // محاولة تسجيل الدخول
        await authProvider.login(
          _emailController.text.trim(),
          _passwordController.text.trim(),
        );
      } else {
        // محاولة إنشاء حساب جديد
        await authProvider.register(
          _emailController.text.trim(),
          _passwordController.text.trim(),
        );
      }
    } catch (e) {
      if (mounted) {
        // إظهار رسالة خطأ في حالة الفشل
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false); // إيقاف التحميل
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isLogin ? 'Login' : 'Register')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // حقل البريد الإلكتروني باستخدام الويدجت المخصص
            AppTextField(
              controller: _emailController,
              labelText: 'Email',
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 12),
            // حقل كلمة المرور باستخدام الويدجت المخصص
            AppTextField(
              controller: _passwordController,
              labelText: 'Password',
              obscureText: true,
            ),
            const SizedBox(height: 24),
            // إظهار مؤشر التحميل أو زر الإرسال
            if (_isLoading)
              const LoadingIndicator()
            else
              Column(
                children: [
                  // زر تسجيل الدخول/إنشاء الحساب
                  CustomButton(
                    onPressed: _submit,
                    text: _isLogin ? 'Login' : 'Register',
                  ),
                  const SizedBox(height: 12),
                  // زر للتبديل بين وضع تسجيل الدخول وإنشاء حساب
                  TextButton(
                    onPressed: () {
                      setState(() => _isLogin = !_isLogin);
                    },
                    child: Text(_isLogin
                        ? 'Create an account'
                        : 'I already have an account'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
