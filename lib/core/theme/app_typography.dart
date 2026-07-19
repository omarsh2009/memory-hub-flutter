import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  AppTypography._();

  static TextTheme get textTheme {
    return GoogleFonts.interTextTheme(
      const TextTheme(
        displayLarge: TextStyle(fontSize: 57.0, fontWeight: FontWeight.w400, height: 1.12, letterSpacing: -0.25),
        displayMedium: TextStyle(fontSize: 45.0, fontWeight: FontWeight.w400),
        displaySmall: TextStyle(fontSize: 36.0, fontWeight: FontWeight.w400),
        
        headlineLarge: TextStyle(fontSize: 32.0, fontWeight: FontWeight.w600, height: 1.25),
        headlineMedium: TextStyle(fontSize: 28.0, fontWeight: FontWeight.w600, height: 1.28),
        headlineSmall: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w600),
        
        titleLarge: TextStyle(fontSize: 22.0, fontWeight: FontWeight.w500, height: 1.27),
        titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500, letterSpacing: 0.15),
        titleSmall: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500, letterSpacing: 0.1),
        
        bodyLarge: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w400, height: 1.5, letterSpacing: 0.5),
        bodyMedium: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w400, height: 1.43, letterSpacing: 0.25),
        bodySmall: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w400),
        
        labelLarge: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w600, letterSpacing: 0.1),
        labelMedium: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w500, letterSpacing: 0.5),
        labelSmall: TextStyle(fontSize: 11.0, fontWeight: FontWeight.w500, letterSpacing: 0.5),
      ),
    );
  }
}
