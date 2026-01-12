import 'package:flutter/material.dart';

// زر مخصص يمكن إعادة استخدامه في التطبيق
// Custom reusable button
class CustomButton extends StatelessWidget {
  final String text; // النص داخل الزر
  final VoidCallback onPressed; // الدالة التي تنفذ عند الضغط

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50), // جعل الزر يملأ العرض
        padding: const EdgeInsets.symmetric(vertical: 12), // مسافة داخلية
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16), // حجم النص
      ),
    );
  }
}
