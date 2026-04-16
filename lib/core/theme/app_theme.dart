import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:posts_manager_app/core/constants/colors.dart';

ThemeData get lightTheme {
  return ThemeData(
    useMaterial3: true,
    textTheme: GoogleFonts.notoSerifTextTheme().copyWith(
      titleLarge: const TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: TextStyle(color: Colors.grey[600], fontSize: 14),
    ),
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryYellow),
  );
}
