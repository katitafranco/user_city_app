import 'package:flutter/material.dart';

/// Configuración centralizada de colores para la aplicación
class AppColors {
  // Colores primarios
  static const Color primary = Color(0xFF6200EE);
  static const Color primaryDark = Color(0xFF3700B3);
  static const Color primaryLight = Color(0xFFBB86FC);

  // Colores secundarios
  static const Color secondary = Color(0xFF03DAC6);
  static const Color secondaryDark = Color(0xFF018786);

  // Colores de error
  static const Color error = Color(0xFFB00020);
  static const Color errorLight = Color(0xFFFFCDD2);

  // Colores de fondo y superficie
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFFAFAFA);
  static const Color surfaceVariant = Color(0xFFEEEEEE);

  // Colores de texto
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textTertiary = Color(0xFFBDBDBD);
  static const Color textHint = Color(0xFF9E9E9E);

  // Colores especiales
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF2196F3);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color transparent = Color(0x00000000);
}

/// Configuración centralizada de paddings y márgenes
class AppPadding {
  // Valores pequeños
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;

  // Valores medianos
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;

  // Valores grandes
  static const double huge = 32.0;
  static const double massive = 48.0;
}

/// Configuración centralizada de radios de bordes
class AppRadius {
  // Radios pequeños
  static const double sm = 4.0;
  static const double md = 8.0;
  static const double lg = 12.0;

  // Radios medianos
  static const double xl = 16.0;
  static const double xxl = 20.0;

  // Radios grandes
  static const double circle = 50.0;
}

/// Configuración centralizada de alturas para espaciadores
class HeightSizeBox {
  // Alturas pequeñas
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;

  // Alturas medianas
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;

  // Alturas grandes
  static const double huge = 32.0;
  static const double massive = 48.0;
}

/// Configuración centralizada de tamaños de fuentes
class FontSizes {
  static const double xs = 10.0;
  static const double sm = 12.0;
  static const double md = 14.0;
  static const double lg = 16.0;
  static const double xl = 18.0;
  static const double xxl = 20.0;
  static const double title = 24.0;
  static const double heading = 28.0;
  static const double h1 = 32.0;
}

/// Clase que contiene la configuración completa del tema de la aplicación
class AppTheme {
  /// Método que retorna el tema claro (Light theme) de la aplicación
  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: FontSizes.lg,
          fontWeight: FontWeight.w600,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(
            horizontal: AppPadding.xl,
            vertical: AppPadding.lg,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          textStyle: const TextStyle(
            fontSize: FontSizes.lg,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceVariant,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppPadding.lg,
          vertical: AppPadding.lg,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        labelStyle: const TextStyle(color: AppColors.textSecondary),
        hintStyle: const TextStyle(color: AppColors.textHint),
        errorStyle: const TextStyle(color: AppColors.error),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: FontSizes.h1,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
        displayMedium: TextStyle(
          fontSize: FontSizes.heading,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
        displaySmall: TextStyle(
          fontSize: FontSizes.title,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        headlineSmall: TextStyle(
          fontSize: FontSizes.xl,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        bodyLarge: TextStyle(
          fontSize: FontSizes.lg,
          color: AppColors.textPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: FontSizes.md,
          color: AppColors.textPrimary,
        ),
        bodySmall: TextStyle(
          fontSize: FontSizes.sm,
          color: AppColors.textSecondary,
        ),
      ),
      dividerColor: AppColors.divider,
      colorScheme: ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: Colors.white,
        secondary: AppColors.secondary,
        onSecondary: Colors.white,
        error: AppColors.error,
        onError: Colors.white,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
      ),
    );
  }

  /// Método que retorna el tema oscuro (Dark theme) de la aplicación
  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primaryLight,
      scaffoldBackgroundColor: const Color(0xFF121212),
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF1F1F1F),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: FontSizes.lg,
          fontWeight: FontWeight.w600,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryLight,
          foregroundColor: AppColors.primaryDark,
          elevation: 2,
          padding: const EdgeInsets.symmetric(
            horizontal: AppPadding.xl,
            vertical: AppPadding.lg,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          textStyle: const TextStyle(
            fontSize: FontSizes.lg,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF2C2C2C),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppPadding.lg,
          vertical: AppPadding.lg,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: Color(0xFF424242)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: Color(0xFF424242)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.primaryLight, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        labelStyle: const TextStyle(color: AppColors.textSecondary),
        hintStyle: const TextStyle(color: AppColors.textHint),
        errorStyle: const TextStyle(color: AppColors.errorLight),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: FontSizes.h1,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        displayMedium: TextStyle(
          fontSize: FontSizes.heading,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        displaySmall: TextStyle(
          fontSize: FontSizes.title,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        headlineSmall: TextStyle(
          fontSize: FontSizes.xl,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        bodyLarge: TextStyle(
          fontSize: FontSizes.lg,
          color: Colors.white,
        ),
        bodyMedium: TextStyle(
          fontSize: FontSizes.md,
          color: Color(0xFFBDBDBD),
        ),
        bodySmall: TextStyle(
          fontSize: FontSizes.sm,
          color: Color(0xFF9E9E9E),
        ),
      ),
      dividerColor: Color(0xFF424242),
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryLight,
        onPrimary: AppColors.primaryDark,
        secondary: AppColors.secondary,
        onSecondary: AppColors.secondaryDark,
        error: AppColors.error,
        onError: Colors.white,
        surface: Color(0xFF1F1F1F),
        onSurface: Colors.white,
      ),
    );
  }
}
