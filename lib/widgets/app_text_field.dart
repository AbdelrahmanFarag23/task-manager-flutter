import 'package:flutter/material.dart';

// عنصر واجهة مستخدم مخصص لحقل إدخال النص
// Custom widget for text input field
class AppTextField extends StatelessWidget {
  final TextEditingController controller; // متحكم للتحكم في النص المدخل
  final String labelText; // النص التوضيحي للحقل
  final bool obscureText; // هل النص مخفي؟ (مثل كلمة المرور)
  final TextInputType? keyboardType; // نوع لوحة المفاتيح (بريد إلكتروني، نص، إلخ)

  const AppTextField({
    super.key,
    required this.controller,
    required this.labelText,
    this.obscureText = false,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(), // إطار محيط بالحقل
      ),
    );
  }
}
