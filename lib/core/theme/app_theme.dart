import 'package:flutter/material.dart';
import 'package:khutwa/core/theme/design_tokens.dart';

/// Theme built from Figma design tokens (see [design_tokens.dart]).
/// Colors: Desert Sand / Emerald / Pearl White / Rose Gold. Cairo font, RTL-ready.
class AppTheme {
  /// Bundled Cairo font (from assets/fonts/static/).
  static TextStyle _cairo({
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontFamily: 'Cairo',
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
      );

  // Color Palette
  static const Color desertSand = Color(0xFFF7E8D0);
  static const Color emeraldGreen = Color(0xFF2B7A78);
  static const Color pearlWhite = Color(0xFFFFFFFF);
  static const Color roseGold = Color(0xFFC9A27E);
  
  // Additional colors for dark theme
  static const Color darkBackground = Color(0xFF1A1A1A);
  static const Color darkSurface = Color(0xFF2D2D2D);
  static const Color darkText = Color(0xFFE0E0E0);

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: emeraldGreen,
      primary: emeraldGreen,
      secondary: roseGold,
      surface: pearlWhite,
      background: desertSand,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      
      // Scaffold
      scaffoldBackgroundColor: desertSand,
      
      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: emeraldGreen),
        titleTextStyle: _cairo(
          color: emeraldGreen,
          fontSize: AppTypography.headline,
          fontWeight: FontWeight.bold,
        ),
      ),
      
      // Card (tokens: AppRadius.lg, AppShadows.card; optional glass in widgets)
      cardTheme: CardThemeData(
        color: pearlWhite,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardBorder,
        ),
        margin: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
      ),
      
      // Elevated Button: hover = slight elevation + overlay, press = lower (Figma-like)
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: emeraldGreen,
          foregroundColor: pearlWhite,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl, vertical: AppSpacing.lg),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.pillBorder,
          ),
          textStyle: _cairo(
            fontSize: AppTypography.bodyLg,
            fontWeight: FontWeight.w600,
          ),
          shadowColor: Colors.transparent,
        ).copyWith(
          elevation: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.hovered)) return 2;
            if (states.contains(WidgetState.pressed)) return 0;
            return 0;
          }),
          overlayColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.hovered)) return pearlWhite.withValues(alpha: 0.1);
            if (states.contains(WidgetState.pressed)) return pearlWhite.withValues(alpha: 0.15);
            return null;
          }),
        ),
      ),
      
      // Text Button: hover = background tint
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: emeraldGreen,
          textStyle: _cairo(
            fontSize: AppTypography.body,
            fontWeight: FontWeight.w600,
          ),
        ).copyWith(
          overlayColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.hovered)) return emeraldGreen.withValues(alpha: 0.08);
            if (states.contains(WidgetState.pressed)) return emeraldGreen.withValues(alpha: 0.12);
            return null;
          }),
        ),
      ),
      
      // Input Decoration (tokens: AppRadius.inputBorder)
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: pearlWhite,
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
        border: OutlineInputBorder(
          borderRadius: AppRadius.inputBorder,
          borderSide: const BorderSide(color: emeraldGreen, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.inputBorder,
          borderSide: const BorderSide(color: emeraldGreen, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.inputBorder,
          borderSide: const BorderSide(color: emeraldGreen, width: 2),
        ),
        labelStyle: _cairo(color: emeraldGreen),
        hintStyle: _cairo(color: Colors.grey),
      ),
      
      // Text Theme (sizes from AppTypography)
      textTheme: TextTheme(
        displayLarge: _cairo(
          fontSize: AppTypography.display,
          fontWeight: FontWeight.bold,
          color: emeraldGreen,
        ),
        displayMedium: _cairo(
          fontSize: AppTypography.displaySm,
          fontWeight: FontWeight.bold,
          color: emeraldGreen,
        ),
        displaySmall: _cairo(
          fontSize: AppTypography.headline,
          fontWeight: FontWeight.w600,
          color: emeraldGreen,
        ),
        headlineMedium: _cairo(
          fontSize: AppTypography.titleLg,
          fontWeight: FontWeight.w600,
          color: emeraldGreen,
        ),
        titleLarge: _cairo(
          fontSize: AppTypography.title,
          fontWeight: FontWeight.w600,
          color: emeraldGreen,
        ),
        bodyLarge: _cairo(
          fontSize: AppTypography.body,
          color: emeraldGreen,
        ),
        bodyMedium: _cairo(
          fontSize: AppTypography.bodySm,
          color: emeraldGreen,
        ),
        bodySmall: _cairo(
          fontSize: AppTypography.caption,
          color: emeraldGreen,
        ),
      ),
      
      // Bottom Navigation Bar (tokens: AppShadows.nav)
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: pearlWhite,
        selectedItemColor: emeraldGreen,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: _cairo(fontSize: AppTypography.caption),
        unselectedLabelStyle: _cairo(fontSize: AppTypography.caption),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      
      // Switch Theme
      switchTheme: SwitchThemeData(
        thumbColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return emeraldGreen;
          }
          return Colors.grey;
        }),
        trackColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return emeraldGreen.withOpacity(0.5);
          }
          return Colors.grey.withOpacity(0.3);
        }),
      ),
    );
  }

  static ThemeData get darkTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: emeraldGreen,
      primary: emeraldGreen,
      secondary: roseGold,
      surface: darkSurface,
      background: darkBackground,
      brightness: Brightness.dark,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: darkBackground,
      
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: emeraldGreen),
        titleTextStyle: _cairo(
          color: emeraldGreen,
          fontSize: AppTypography.headline,
          fontWeight: FontWeight.bold,
        ),
      ),
      
      cardTheme: CardThemeData(
        color: darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardBorder,
        ),
      ),
      
      textTheme: TextTheme(
        displayLarge: _cairo(
          fontSize: AppTypography.display,
          fontWeight: FontWeight.bold,
          color: darkText,
        ),
        bodyLarge: _cairo(
          fontSize: AppTypography.body,
          color: darkText,
        ),
      ),
    );
  }
}
