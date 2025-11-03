// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:books_app/main.dart';

 // تأكد من تعديل المسار ليعكس اسم مشروعك

void main() {
  testWidgets('MainPage has a logo and arrow button', (WidgetTester tester) async {
    // بناء التطبيق
    await tester.pumpWidget(BooklyApp());  // استخدمنا BooklyApp بدلاً من MyApp

    // التأكد من وجود اسم التطبيق "Bookly"
    expect(find.text('Bookly'), findsOneWidget);

    // التأكد من وجود كلمة "ابدأ رحلتك مع الكتب"
    expect(find.text('ابدأ رحلتك مع الكتب'), findsOneWidget);

    // التأكد من وجود زر السهم
    expect(find.byIcon(Icons.arrow_forward), findsOneWidget);

    // اختبار التفاعل مع زر السهم
    await tester.tap(find.byIcon(Icons.arrow_forward));
    await tester.pump(); // إعادة تحميل الصفحة بعد الضغط على الزر

    // هنا ممكن تضيف اختبارات لانتقالك للصفحة التالية لو عاوز
  });
}