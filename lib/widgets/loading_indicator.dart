import 'package:flutter/material.dart';

// مؤشر تحميل مخصص
// Custom loading indicator
class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(), // دائرة التحميل الافتراضية
    );
  }
}
