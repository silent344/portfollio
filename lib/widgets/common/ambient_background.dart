import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Soft pastel aura background layer combining Ice Blue, Soft Cyan,
/// Soft Mint, and Lavender Glow on top of the #F8FBFF canvas.
class AmbientBackground extends StatelessWidget {
  const AmbientBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.mainBackground,
      child: Stack(
        children: [
          // Top-left Ice Blue & Lavender radial glow
          Positioned(
            top: -160,
            left: -140,
            child: _GlowOrb(
              size: 520,
              colors: [
                AppColors.lavenderGlow.withValues(alpha: 0.75),
                AppColors.iceBlue.withValues(alpha: 0.35),
                Colors.transparent,
              ],
            ),
          ),
          // Top-right Soft Cyan & Mint radial glow
          Positioned(
            top: -110,
            right: -120,
            child: _GlowOrb(
              size: 620,
              colors: [
                AppColors.softCyan.withValues(alpha: 0.55),
                AppColors.softMint.withValues(alpha: 0.35),
                Colors.transparent,
              ],
            ),
          ),
          // Mid-page Lavender & Ice Blue glow
          Positioned(
            top: 720,
            left: -180,
            child: _GlowOrb(
              size: 540,
              colors: [
                AppColors.iceBlue.withValues(alpha: 0.85),
                AppColors.lavenderGlow.withValues(alpha: 0.40),
                Colors.transparent,
              ],
            ),
          ),
          // Lower-right Mint & Cyan glow
          Positioned(
            bottom: 180,
            right: -140,
            child: _GlowOrb(
              size: 560,
              colors: [
                AppColors.softMint.withValues(alpha: 0.55),
                AppColors.iceBlue.withValues(alpha: 0.35),
                Colors.transparent,
              ],
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.colors});

  final double size;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: colors,
            stops: const [0.0, 0.55, 1.0],
          ),
        ),
      ),
    );
  }
}
