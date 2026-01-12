import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/task.dart';

// فئة مساعدة لتصدير المهام إلى ملف PDF
// Helper class to export tasks to PDF
class TaskPdfExporter {
  // دالة ثابتة لإنشاء وعرض ملف PDF
  static Future<void> exportTasksToPdf(List<Task> tasks) async {
    final pdf = pw.Document(); // إنشاء مستند PDF جديد

    // إضافة صفحة للمستند
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // عنوان التقرير
              pw.Header(
                level: 0,
                child: pw.Text('Task Manager Report',
                    style: pw.TextStyle(
                        fontSize: 24, fontWeight: pw.FontWeight.bold)),
              ),
              pw.SizedBox(height: 20),
              // جدول يعرض المهام
              pw.TableHelper.fromTextArray(
                context: context,
                headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
                headerHeight: 25,
                cellHeight: 40,
                cellAlignments: {
                  0: pw.Alignment.centerLeft,
                  1: pw.Alignment.center,
                  2: pw.Alignment.centerRight,
                },
                headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                // استخدام List<List<dynamic>> لتجنب مشاكل الأنواع
                // Explicitly typing as List<List<dynamic>> to avoid strict type errors
                data: <List<dynamic>>[
                  <String>['Title', 'Status', 'Created At'], // عناوين الأعمدة
                  // تحويل بيانات المهام إلى صفوف في الجدول
                  ...tasks.map((task) => [
                        task.title,
                        task.isCompleted ? 'Completed' : 'Pending',
                        task.createdAt.toDate().toString().split('.')[0],
                      ]),
                ],
              ),
            ],
          );
        },
      ),
    );

    // عرض ملف PDF للطباعة أو المشاركة
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }
}
