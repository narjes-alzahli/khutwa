import 'package:flutter/material.dart';
import 'package:khutwa/core/theme/app_theme.dart';
import 'package:khutwa/core/theme/design_tokens.dart';

/// Primary button with Figma-style hover (scale up + stronger shadow) and press (scale down).
/// Use for main CTAs; matches design tokens and behaves like a Figma prototype.
class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.icon,
    this.isLoading = false,
  });

  final VoidCallback? onPressed;
  final String label;
  final Widget? icon;
  final bool isLoading;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _hovered = false;
  bool _pressed = false;

  double get _scale {
    if (_pressed) return AppInteraction.pressedScale;
    if (_hovered) return AppInteraction.hoverScale;
    return 1.0;
  }

  List<BoxShadow> get _shadow {
    if (_hovered && widget.onPressed != null) return AppInteraction.buttonHover;
    return AppShadows.button;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final enabled = widget.onPressed != null && !widget.isLoading;

    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() {
        _hovered = false;
        _pressed = false;
      }),
      child: GestureDetector(
        onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.isLoading ? null : widget.onPressed,
        child: AnimatedScale(
          scale: _scale,
          duration: _pressed ? AppInteraction.pressDuration : AppInteraction.hoverDuration,
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: AppInteraction.hoverDuration,
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              color: enabled
                  ? AppTheme.emeraldGreen
                  : AppTheme.emeraldGreen.withValues(alpha: 0.5),
              borderRadius: AppRadius.pillBorder,
              boxShadow: _shadow,
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: widget.isLoading ? null : widget.onPressed,
                borderRadius: AppRadius.pillBorder,
                splashColor: AppTheme.pearlWhite.withValues(alpha: 0.3),
                highlightColor: AppTheme.pearlWhite.withValues(alpha: 0.15),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xxl,
                    vertical: AppSpacing.lg,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (widget.isLoading)
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              theme.colorScheme.onPrimary,
                            ),
                          ),
                        )
                      else ...[
                        if (widget.icon != null) ...[
                          widget.icon!,
                          const SizedBox(width: AppSpacing.sm),
                        ],
                        Text(
                          widget.label,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppTheme.pearlWhite,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
