import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:posts_manager_app/data/services/post_service.dart';
import 'package:posts_manager_app/logic/post_cubit.dart/post_cubit.dart';
import 'package:posts_manager_app/main.dart';

void main() {
  // تعريف الخدمة
  final postService = PostService();

  testWidgets('Check if All Posts screen loads correctly', (
    WidgetTester tester,
  ) async {
    // 1. نقوم بتشغيل الـ Widget داخل بيئة الاختبار باستخدام pumpWidget
    // ملاحظة: لا نستخدم runApp هنا، بل نضع الـ Providers مباشرة
    await tester.pumpWidget(
      BlocProvider(
        create: (context) => PostCubit(postService)..getAllPosts(),
        child: const PostApp(),
      ),
    );

    // 2. التحقق من وجود العنوان الذي وضعناه في الـ AppBar
    expect(find.text('All Posts'), findsOneWidget);

    // 3. التحقق من وجود زر الإضافة (FloatingActionButton)
    expect(find.byIcon(Icons.add), findsOneWidget);

    // 4. بما أن التطبيق يجلب بيانات من الإنترنت، نحتاج لانتظار انتهاء الـ Animation أو الطلب
    await tester.pump();
  });
}
