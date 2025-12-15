import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF1976D2); // Azul profesional profundo
  static const Color secondaryColor = Color(0xFF009688); // Teal para evaluación
  static const Color successColor = Color(0xFF4CAF50); // Verde para match alto
  static const Color warningColor = Color(0xFFFFC107); // Amarillo para medio
  static const Color errorColor = Color(0xFFF44336); // Rojo para bajo
  static const Color backgroundColor = Color(0xFFFAFAFA); // Off-white
  static const Color surfaceColor = Colors.white; // Blanco para cards
  static const Color textColor = Color(0xFF212121); // Gris oscuro casi negro
  static const Color textSecondaryColor = Color(0xFF757575); // Gris medio

  static ThemeData get theme => ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: backgroundColor,
        appBarTheme: AppBarTheme(
          backgroundColor: primaryColor,
          titleTextStyle: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: const IconThemeData(color: Colors.white),
          elevation: 0,
        ),
        cardTheme: const CardThemeData(
          color: surfaceColor,
          elevation: 2,
          shadowColor: Color(0xFFE0E0E0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: textColor),
          bodyMedium: TextStyle(color: textSecondaryColor),
          titleLarge: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 24),
          titleMedium: TextStyle(color: textColor, fontWeight: FontWeight.w600, fontSize: 18),
          titleSmall: TextStyle(color: textSecondaryColor, fontSize: 14),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
            elevation: 2,
            shadowColor: primaryColor.withValues(alpha: 0.3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: primaryColor),
          ),
          labelStyle: const TextStyle(color: textSecondaryColor),
          hintStyle: const TextStyle(color: Color(0xFFBDBDBD)),
        ),
      );
}