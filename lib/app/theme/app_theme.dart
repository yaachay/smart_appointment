import 'package:flutter/material.dart';
import 'package:smart_appointment/app/app.dart';
import 'package:smart_appointment/core/core.dart';

abstract final class AppTheme {
  static final lightTheme = _createTheme(Brightness.light);
  static final darkTheme = _createTheme(Brightness.dark);

  static ThemeData _createTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final appBarColor = isDark
        ? AppColors.darkBackgroundColor
        : AppColors.lightSurfaceColor;
    final backgroundColor = isDark
        ? AppColors.darkBackgroundColor
        : AppColors.lightBackgroundColor;
    final surfaceColor = isDark
        ? AppColors.darkSurfaceColor
        : AppColors.lightSurfaceColor;
    final textPrimaryColor = isDark
        ? AppColors.darkTextPrimaryColor
        : AppColors.lightTextPrimaryColor;
    final textSecondaryColor = isDark
        ? AppColors.darkTextSecondaryColor
        : AppColors.lightTextSecondaryColor;
    final dividerColor = isDark
        ? AppColors.darkDividerColor
        : AppColors.lightDividerColor;
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: brightness,
        ).copyWith(
          surface: backgroundColor,
          onSurface: textPrimaryColor,
          onSurfaceVariant: textSecondaryColor,
          surfaceContainerLowest: backgroundColor,
          surfaceContainerLow: backgroundColor,
          surfaceContainer: surfaceColor,
          surfaceContainerHigh: surfaceColor,
          surfaceContainerHighest: surfaceColor,
          outlineVariant: dividerColor,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: backgroundColor,
      textTheme: AppTypography.textTheme.apply(
        bodyColor: textPrimaryColor,
        displayColor: textPrimaryColor,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: appBarColor,
        foregroundColor: colorScheme.onSurface,
        centerTitle: false,
        scrolledUnderElevation: 0,
        titleTextStyle: AppStyles.titleMedium.textColor(AppColors.primary),
      ),
      cardTheme: CardThemeData(
        color: surfaceColor,
        elevation: 0.5,
        margin: EdgeInsets.zero,
      ),
      dividerTheme: DividerThemeData(color: dividerColor),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: backgroundColor,
        modalBackgroundColor: backgroundColor,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppStyles.radiusLg),
          borderSide: BorderSide.none,
        ),
      ),
      timePickerTheme: TimePickerThemeData(
        dayPeriodColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primary; // Selected AM or PM background
          }
          return AppColors.primary.withValues(
            alpha: 0.12,
          ); // Unselected background
        }),
        dayPeriodTextColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.white; // Selected text color
          }
          return AppColors.primary; // Unselected text color
        }),
        dayPeriodBorderSide: const BorderSide(color: AppColors.primary),
      ),
    );
  }
}
