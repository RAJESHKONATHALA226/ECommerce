import 'package:flutter/material.dart';

class AppColors {
  static const skyBlue = Color(0xFF87CEEB);
  static const blue = Color(0xFF1565C0);
  static const yellow = Color(0xFFFFD54F);
  static const white = Color(0xFFFFFFFF);
  static const paleSkyBlue = Color(0xFFEAF7FC);
  static const paleYellow = Color(0xFFFFF8DB);
  static const text = Color(0xFF123D5A);
  static const muted = Color(0xFF49708A);
}

ThemeData buildAppTheme() {
  final scheme =
      ColorScheme.fromSeed(
        seedColor: AppColors.blue,
        primary: AppColors.blue,
        onPrimary: AppColors.white,
        secondary: AppColors.yellow,
        onSecondary: AppColors.blue,
        surface: AppColors.white,
        onSurface: AppColors.text,
        error: AppColors.blue,
        onError: AppColors.white,
      ).copyWith(
        primaryContainer: AppColors.paleSkyBlue,
        onPrimaryContainer: AppColors.blue,
        secondaryContainer: AppColors.paleYellow,
        onSecondaryContainer: AppColors.blue,
        tertiary: AppColors.skyBlue,
        onTertiary: AppColors.blue,
        tertiaryContainer: AppColors.paleSkyBlue,
        onTertiaryContainer: AppColors.blue,
        errorContainer: AppColors.paleSkyBlue,
        onErrorContainer: AppColors.blue,
        onSurfaceVariant: AppColors.muted,
        outline: AppColors.skyBlue,
        outlineVariant: AppColors.paleSkyBlue,
        shadow: AppColors.blue,
        scrim: AppColors.blue,
        inverseSurface: AppColors.blue,
        onInverseSurface: AppColors.white,
        inversePrimary: AppColors.skyBlue,
        surfaceTint: AppColors.blue,
      );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.paleSkyBlue,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.white,
      foregroundColor: AppColors.text,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
    ),
    dividerColor: AppColors.skyBlue,
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}
