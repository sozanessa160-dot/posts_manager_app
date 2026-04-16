import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:posts_manager_app/core/theme/app_theme.dart' as appTheme;
import 'package:posts_manager_app/logic/post_cubit.dart/post_cubit.dart';
import 'data/services/post_service.dart';
import 'screens/all_posts_screen.dart';

void main() {
  final postService = PostService();

  runApp(
    BlocProvider(
      create: (context) => PostCubit(postService)..getAllPosts(),
      child: const PostApp(),
    ),
  );
}

class PostApp extends StatelessWidget {
  const PostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Posts',
      theme: appTheme.lightTheme,
      home: const AllPostsScreen(),
    );
  }
}
