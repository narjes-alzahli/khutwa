import 'package:flutter/material.dart';

/// Design tokens extracted from Figma (Khatwa design).
/// Use these for layout and components so the app matches the design system.
/// Colors are in [AppTheme]; spacing, radii, and shadows live here.

abstract final class AppSpacing {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;
  static const double section = 64;

  /// Edge insets for screen padding (e.g. home, auth)
  static const EdgeInsets screenPadding = EdgeInsets.all(lg);

  /// Standard gap between sections
  static const double sectionGap = xxl;
}

abstract final class AppRadius {
  static const double xs = 6;
  static const double sm = 10;
  static const double md = 15;
  static const double lg = 20;
  static const double xl = 24;
  /// Pill / fully rounded (e.g. buttons)
  static const double pill = 30;

  static BorderRadius get pillBorder => BorderRadius.circular(pill);
  static BorderRadius get cardBorder => BorderRadius.circular(lg);
  static BorderRadius get inputBorder => BorderRadius.circular(md);
}

abstract final class AppShadows {
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 12,
      offset: Offset(0, 4),
      spreadRadius: 0,
    ),
    BoxShadow(
      color: Color(0x0D000000),
      blurRadius: 6,
      offset: Offset(0, 2),
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> button = [
    BoxShadow(
      color: Color(0x26000000),
      blurRadius: 8,
      offset: Offset(0, 4),
      spreadRadius: 0,
    ),
  ];

  static const List<BoxShadow> nav = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 16,
      offset: Offset(0, -2),
      spreadRadius: 0,
    ),
  ];

  /// Soft shadow for glass / elevated surfaces
  static const List<BoxShadow> glass = [
    BoxShadow(
      color: Color(0x12000000),
      blurRadius: 20,
      offset: Offset(0, 8),
      spreadRadius: -4,
    ),
  ];
}

/// Typography scale (font sizes). Actual [TextStyle]s are in [AppTheme].
abstract final class AppTypography {
  static const double caption = 12;
  static const double bodySm = 14;
  static const double body = 16;
  static const double bodyLg = 18;
  static const double title = 18;
  static const double titleLg = 20;
  static const double headline = 24;
  static const double displaySm = 28;
  static const double display = 32;
}

/// Glass-morphism / frosted surface settings (Figma design: cards, nav).
abstract final class AppGlass {
  /// Backdrop blur sigma (approximate)
  static const double blur = 10;
  /// Typical surface opacity for glass cards
  static const double surfaceOpacity = 0.85;
}

/// Interaction behavior (hover, press) so buttons/cards match Figma prototypes.
abstract final class AppInteraction {
  /// Scale when hovered (e.g. 1.03 = 3% larger)
  static const double hoverScale = 1.03;
  /// Scale when pressed (e.g. 0.98 = slightly smaller)
  static const double pressedScale = 0.98;
  /// Hover duration for scale/shadow animations
  static const Duration hoverDuration = Duration(milliseconds: 150);
  /// Press duration
  static const Duration pressDuration = Duration(milliseconds: 80);

  /// Stronger shadow when hovered (e.g. for buttons)
  static const List<BoxShadow> buttonHover = [
    BoxShadow(
      color: Color(0x33000000),
      blurRadius: 12,
      offset: Offset(0, 6),
      spreadRadius: 0,
    ),
  ];

  /// Card lift shadow when hovered (tappable cards)
  static const List<BoxShadow> cardHover = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 16,
      offset: Offset(0, 6),
      spreadRadius: 0,
    ),
    BoxShadow(
      color: Color(0x0D000000),
      blurRadius: 8,
      offset: Offset(0, 2),
      spreadRadius: 0,
    ),
  ];
}
