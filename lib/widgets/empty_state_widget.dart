import 'package:flutter/material.dart';

// واجهة تظهر عندما لا توجد بيانات
// Widget to display when there is no data
class EmptyStateWidget extends StatelessWidget {
  final IconData icon; // الأيقونة المعروضة
  final String message; // الرسالة المعروضة

  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 64,
            color: Theme.of(context).colorScheme.outline, // لون باهت للأيقونة
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.secondary,
                ),
          ),
        ],
      ),
    );
  }
}
