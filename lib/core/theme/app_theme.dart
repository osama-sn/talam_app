import 'package:flutter/material.dart';
import 'package:talam_app/core/utils/app_fonst.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.backgroundLight,
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          tertiary: AppColors.third,
          surface: AppColors.surfaceLight,
          error: AppColors.error,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: AppColors.textPrimaryLight,
        ),
        textTheme: TextTheme(
          displayLarge: AppTextStyles.h1.copyWith(color: AppColors.textPrimaryLight),
          displayMedium: AppTextStyles.h2.copyWith(color: AppColors.textPrimaryLight),
          displaySmall: AppTextStyles.h3.copyWith(color: AppColors.textPrimaryLight),
          bodyLarge: AppTextStyles.bodyLarge.copyWith(color: AppColors.textPrimaryLight),
          bodyMedium: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimaryLight),
          bodySmall: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondaryLight),
          labelLarge: AppTextStyles.labelLarge.copyWith(color: AppColors.textPrimaryLight),
          labelMedium: AppTextStyles.labelMedium.copyWith(color: AppColors.textSecondaryLight),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.surfaceLight,
          foregroundColor: AppColors.textPrimaryLight,
          elevation: 0,
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            textStyle: AppTextStyles.labelLarge,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.backgroundDark,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          tertiary: AppColors.third,
          surface: AppColors.surfaceDark,
          error: AppColors.error,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: AppColors.textPrimaryDark,
        ),
        textTheme: TextTheme(
          displayLarge: AppTextStyles.h1.copyWith(color: AppColors.textPrimaryDark),
          displayMedium: AppTextStyles.h2.copyWith(color: AppColors.textPrimaryDark),
          displaySmall: AppTextStyles.h3.copyWith(color: AppColors.textPrimaryDark),
          bodyLarge: AppTextStyles.bodyLarge.copyWith(color: AppColors.textPrimaryDark),
          bodyMedium: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimaryDark),
          bodySmall: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondaryDark),
          labelLarge: AppTextStyles.labelLarge.copyWith(color: AppColors.textPrimaryDark),
          labelMedium: AppTextStyles.labelMedium.copyWith(color: AppColors.textSecondaryDark),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.surfaceDark,
          foregroundColor: AppColors.textPrimaryDark,
          elevation: 0,
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            textStyle: AppTextStyles.labelLarge,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      );
}
