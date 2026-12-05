import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Primary pill CTA button with soft Sky-to-Cyan gradient and hover lift.
class GradientButton extends StatefulWidget {
  const GradientButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.trailingIcon,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
    this.gradient = AppColors.primaryCtaGradient,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final EdgeInsetsGeometry padding;
  final LinearGradient gradient;

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, _hovered ? -2 : 0, 0),
          padding: widget.padding,
          decoration: BoxDecoration(
            gradient: widget.gradient,
            borderRadius: BorderRadius.circular(999),
            boxShadow: [
              BoxShadow(
                color: AppColors.skyBlue.withValues(alpha: _hovered ? 0.40 : 0.24),
                blurRadius: _hovered ? 22 : 14,
                offset: Offset(0, _hovered ? 8 : 5),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 18, color: Colors.white),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    letterSpacing: 0.1,
                  ),
                ),
              ),
              if (widget.trailingIcon != null) ...[
                const SizedBox(width: 8),
                Icon(widget.trailingIcon, size: 18, color: Colors.white),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Secondary clean white pill button with subtle border and hover state.
class SoftOutlineButton extends StatefulWidget {
  const SoftOutlineButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.trailingIcon,
    this.padding = const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
    this.backgroundColor,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final EdgeInsetsGeometry padding;
  final Color? backgroundColor;

  @override
  State<SoftOutlineButton> createState() => _SoftOutlineButtonState();
}

class _SoftOutlineButtonState extends State<SoftOutlineButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, _hovered ? -2 : 0, 0),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: widget.backgroundColor ??
                (_hovered ? AppColors.iceBlue : AppColors.whiteSurface),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: _hovered
                  ? AppColors.skyBlue.withValues(alpha: 0.55)
                  : AppColors.border,
              width: 1.3,
            ),
            boxShadow: _hovered ? AppColors.hoverShadow : AppColors.softShadow,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 18, color: AppColors.primaryText),
                const SizedBox(width: 8),
              ],
              Text(
                widget.label,
                style: const TextStyle(
                  color: AppColors.primaryText,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              if (widget.trailingIcon != null) ...[
                const SizedBox(width: 8),
                Icon(
                  widget.trailingIcon,
                  size: 17,
                  color: AppColors.skyBlue,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
