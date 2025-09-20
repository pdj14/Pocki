import 'package:flutter/material.dart';

import 'tokens.dart';

/// Builds the Material 3 ThemeData for Pocki using brand tokens.
class PockiTheme {
  const PockiTheme._();

  static ThemeData light() {
    final colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: PockiColors.primary,
      onPrimary: PockiColors.onPrimary,
      primaryContainer: const Color(0xFF5CA76F),
      onPrimaryContainer: const Color(0xFF08210E),
      secondary: PockiColors.secondary,
      onSecondary: PockiColors.onSecondary,
      secondaryContainer: const Color(0xFFFFE0A3),
      onSecondaryContainer: const Color(0xFF251800),
      tertiary: PockiColors.tertiary,
      onTertiary: PockiColors.onTertiary,
      tertiaryContainer: const Color(0xFFC9EEFF),
      onTertiaryContainer: const Color(0xFF001E2C),
      error: PockiColors.danger,
      onError: Colors.white,
      errorContainer: const Color(0xFFFFDAD6),
      onErrorContainer: const Color(0xFF410002),
      surface: PockiColors.surface,
      onSurface: PockiColors.textPrimary,
      surfaceVariant: PockiColors.surfaceVariant,
      onSurfaceVariant: const Color(0xFF4A4854),
      outline: PockiColors.outline,
      outlineVariant: const Color(0xFFC6C3CE),
      shadow: Colors.black.withOpacity(0.2),
      scrim: Colors.black.withOpacity(0.5),
      inverseSurface: PockiColors.textPrimary,
      onInverseSurface: Colors.white,
      inversePrimary: const Color(0xFF6CC883),
      background: PockiColors.background,
      onBackground: PockiColors.textPrimary,
      surfaceTint: PockiColors.primary,
    );

    final baseTextTheme = ThemeData.light().textTheme;

    final textTheme = baseTextTheme.copyWith(
      displayLarge: baseTextTheme.displayLarge?.copyWith(
        fontSize: PockiTypographySpec.display,
        fontWeight: FontWeight.w700,
        height: 1.15,
        color: PockiColors.textPrimary,
      ),
      headlineMedium: baseTextTheme.headlineMedium?.copyWith(
        fontSize: PockiTypographySpec.title,
        fontWeight: FontWeight.w600,
        height: 1.2,
        color: PockiColors.textPrimary,
      ),
      titleLarge: baseTextTheme.titleLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.25,
        color: PockiColors.textPrimary,
      ),
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(
        fontSize: PockiTypographySpec.body,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: PockiColors.textPrimary,
      ),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: PockiColors.textSecondary,
      ),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
        color: PockiColors.textPrimary,
      ),
      labelMedium: baseTextTheme.labelMedium?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: PockiColors.textSecondary,
      ),
      labelSmall: baseTextTheme.labelSmall?.copyWith(
        fontSize: PockiTypographySpec.caption,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
        color: PockiColors.textSecondary,
      ),
    );

    final labelMedium = textTheme.labelMedium ??
        const TextStyle(fontSize: 12, fontWeight: FontWeight.w600);
    final buttonShape = RoundedRectangleBorder(borderRadius: PockiRadius.lg);

    final navigationIconTheme =
        MaterialStateProperty.resolveWith<IconThemeData?>((states) {
      if (states.contains(MaterialState.selected)) {
        return const IconThemeData(color: PockiColors.primary);
      }
      return const IconThemeData(color: PockiColors.textSecondary);
    });

    final navigationLabelTextStyle =
        MaterialStateProperty.resolveWith<TextStyle?>((states) {
      final base = labelMedium;
      if (states.contains(MaterialState.selected)) {
        return base.copyWith(color: PockiColors.primary);
      }
      return base;
    });

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: PockiColors.background,
      textTheme: textTheme,
      cardTheme: const CardThemeData(
        color: PockiColors.surface,
        surfaceTintColor: PockiColors.surface,
        elevation: 0,
        shadowColor: Colors.transparent,
        margin: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(borderRadius: PockiRadius.lg),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: PockiSpacing.lg),
          shape: buttonShape,
          backgroundColor: PockiColors.primary,
          foregroundColor: PockiColors.onPrimary,
          textStyle: textTheme.labelLarge,
          elevation: 1,
        ).copyWith(animationDuration: const Duration(milliseconds: 200)),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: PockiSpacing.lg),
          shape: buttonShape,
          foregroundColor: PockiColors.primary,
          side: const BorderSide(color: PockiColors.primary, width: 1.5),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: PockiSpacing.md),
          shape: buttonShape,
          foregroundColor: PockiColors.primary,
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: PockiColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: PockiSpacing.lg,
          vertical: PockiSpacing.sm,
        ),
        hintStyle: textTheme.bodyMedium,
        labelStyle: textTheme.bodyMedium,
        border: OutlineInputBorder(
          borderRadius: PockiRadius.lg,
          borderSide: const BorderSide(color: PockiColors.outline, width: 1.2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: PockiRadius.lg,
          borderSide: const BorderSide(color: PockiColors.outline, width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: PockiRadius.lg,
          borderSide: BorderSide(color: PockiColors.tertiary, width: 1.8),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: PockiRadius.lg,
          borderSide: BorderSide(color: PockiColors.danger, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: PockiRadius.lg,
          borderSide: BorderSide(color: PockiColors.danger, width: 1.8),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: PockiColors.surface,
        foregroundColor: PockiColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
        ),
        iconTheme: const IconThemeData(color: PockiColors.textPrimary),
      ),
      tabBarTheme: TabBarThemeData(
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        unselectedLabelStyle: textTheme.labelLarge,
        labelColor: PockiColors.primary,
        unselectedLabelColor: PockiColors.textSecondary,
        indicator: const UnderlineTabIndicator(
          borderSide: BorderSide(color: PockiColors.primary, width: 3),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: PockiColors.tertiary,
        linearTrackColor: PockiColors.surfaceVariant,
        circularTrackColor: PockiColors.surfaceVariant,
      ),
      dividerColor: PockiColors.outline,
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: PockiColors.surface,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        indicatorColor: PockiColors.primary.withOpacity(0.16),
        iconTheme: navigationIconTheme,
        labelTextStyle: navigationLabelTextStyle,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: PockiColors.surfaceVariant,
        selectedColor: PockiColors.primary.withOpacity(0.16),
        labelStyle: labelMedium,
        padding: const EdgeInsets.symmetric(
          horizontal: PockiSpacing.sm,
          vertical: PockiSpacing.xs,
        ),
        shape: const RoundedRectangleBorder(borderRadius: PockiRadius.md),
      ),
    );
  }
}
