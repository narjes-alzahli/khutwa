import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:khutwa/core/theme/app_theme.dart';
import 'package:khutwa/core/theme/design_tokens.dart';

/// Standard card with design-token shadow. Use for lists, stats, content blocks.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppTheme.pearlWhite,
        borderRadius: AppRadius.cardBorder,
        boxShadow: AppShadows.card,
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppSpacing.xl),
        child: child,
      ),
    );
  }
}

/// Card that responds to hover (stronger shadow) and tap (splash). Use for list items, nav cards.
class TappableCard extends StatefulWidget {
  const TappableCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.margin,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  @override
  State<TappableCard> createState() => _TappableCardState();
}

class _TappableCardState extends State<TappableCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: widget.onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: AnimatedContainer(
        duration: AppInteraction.hoverDuration,
        curve: Curves.easeOut,
        margin: widget.margin ?? const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          color: AppTheme.pearlWhite,
          borderRadius: AppRadius.cardBorder,
          boxShadow: _hovered && widget.onTap != null ? AppInteraction.cardHover : AppShadows.card,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: AppRadius.cardBorder,
            splashColor: AppTheme.emeraldGreen.withValues(alpha: 0.1),
            highlightColor: AppTheme.emeraldGreen.withValues(alpha: 0.05),
            child: Padding(
              padding: widget.padding ?? const EdgeInsets.all(AppSpacing.xl),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}

/// Glass-morphism card (Figma: premium feel for secondary surfaces).
/// Use [AppCard] for solid cards; use this for overlays or highlighted sections.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? AppRadius.cardBorder;
    return Container(
      margin: margin ?? const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: AppShadows.glass,
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: AppGlass.blur, sigmaY: AppGlass.blur),
          child: Container(
            padding: padding ?? const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              color: AppTheme.pearlWhite.withOpacity(AppGlass.surfaceOpacity),
              borderRadius: radius,
              border: Border.all(
                color: AppTheme.pearlWhite.withOpacity(0.5),
                width: 1,
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
