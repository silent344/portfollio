import 'dart:ui';
import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// A reusable frosted-white card with subtle border, soft shadow, and smooth
/// desktop hover elevation.
class GlassCard extends StatefulWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.borderRadius = 24,
    this.onTap,
    this.enableHover = true,
    this.backgroundColor,
    this.borderColor,
    this.blurSigma = 12,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final VoidCallback? onTap;
  final bool enableHover;
  final Color? backgroundColor;
  final Color? borderColor;
  final double blurSigma;

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.backgroundColor ??
        AppColors.whiteSurface.withValues(alpha: _hovered ? 0.96 : 0.88);
    final border = widget.borderColor ??
        (_hovered
            ? AppColors.skyBlue.withValues(alpha: 0.45)
            : AppColors.border);

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: widget.enableHover ? (_) => setState(() => _hovered = true) : null,
      onExit: widget.enableHover ? (_) => setState(() => _hovered = false) : null,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            boxShadow: _hovered ? AppColors.hoverShadow : AppColors.softShadow,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: widget.blurSigma,
                sigmaY: widget.blurSigma,
              ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                padding: widget.padding,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  border: Border.all(color: border, width: 1.2),
                ),
                child: widget.child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
