// ignore_for_file: deprecated_member_use

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:flutter/material.dart';

class ConfigTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: CustomColors.primaryColor,
        brightness: Brightness.light,
        primary: CustomColors.primaryColor,
        secondary: CustomColors.actionsColor,
        surface: Colors.white,
        onSurface: CustomColors.primaryColor,
      ),
      scaffoldBackgroundColor: CustomColors.screenColor,

      // --- AppBar (Navy com texto Branco) ---
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: CustomColors.primaryColor,
        foregroundColor: CustomColors.primaryColor,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: CustomColors.primaryColor,
        ),
      ),

      // --- Bottom Navigation Bar ---
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: CustomColors.primaryColor,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
      ),

      // --- Buttons (Amber/Dourado com texto Navy) ---
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: CustomColors.primaryColor,
          foregroundColor: CustomColors.backgroundColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),

      // --- Cards (Brancos sobre o fundo Cinza Gelo) ---
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(
            color: CustomColors.primaryColor.withValues(alpha: 0.05),
          ),
        ),
        clipBehavior: Clip.antiAlias,
      ),

      // --- Inputs (TextFields) ---
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.all(20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: CustomColors.primaryColor.withOpacity(0.3),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: CustomColors.primaryColor,
            width: 1,
          ),
        ),
      ),

      // --- Chips (Categorias) ---
      chipTheme: ChipThemeData(
        backgroundColor: Colors.white,
        selectedColor: CustomColors.primaryColor,
        labelStyle: const TextStyle(
          color: CustomColors.primaryColor,
          fontSize: 13,
        ),
        secondaryLabelStyle: const TextStyle(color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: CustomColors.primaryColor,
        brightness: Brightness.dark,
        primary: CustomColors.actionsColor,
        secondary: CustomColors.actionsColor,
        surface: const Color(
          0xFF1E1E30,
        ), // Navy levemente mais claro para Cards
        onSurface: Colors.white,
      ),
      scaffoldBackgroundColor: CustomColors.primaryColor, // Fundo Navy escuro

      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: CustomColors.primaryColor,
        foregroundColor: CustomColors.backgroundColor,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: CustomColors.backgroundColor,
        ),
      ),

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: CustomColors.primaryColor,
        selectedItemColor: CustomColors.actionsColor,
        unselectedItemColor: Colors.white54,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: CustomColors.backgroundColor,
          foregroundColor: CustomColors.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
      ),

      cardTheme: CardThemeData(
        color: CustomColors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF1E1E30).withOpacity(0.9),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.white, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: CustomColors.backgroundColor,
            width: 1,
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: CustomColors.backgroundColor.withOpacity(0.3),
          ),
        ),
      ),

      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(color: Colors.white70),
      ),
    );
  }
}
