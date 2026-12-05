import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Custom geometric 'K' emblem + 'KritiK.dev' wordmark matching the reference aesthetic.
class KritikLogo extends StatelessWidget {
  const KritikLogo({
    super.key,
    this.subtitle,
    this.onTap,
  });

  final String? subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(11),
                gradient: const LinearGradient(
                  colors: [
                    AppColors.iceBlue,
                    AppColors.softMint,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  color: AppColors.skyBlue.withValues(alpha: 0.25),
                ),
              ),
              child: CustomPaint(
                painter: _KLogoPainter(),
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      color: AppColors.primaryText,
                    ),
                    children: [
                      TextSpan(text: 'KritiK'),
                      TextSpan(
                        text: '.dev',
                        style: TextStyle(color: AppColors.cyanAccent),
                      ),
                    ],
                  ),
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                      color: AppColors.secondaryText,
                      letterSpacing: 0.3,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _KLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final leftBarPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF38BDF8), Color(0xFF6366F1)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, w, h))
      ..style = PaintingStyle.fill;

    final wingPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF22C5D9), Color(0xFF34D399)],
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
      ).createShader(Rect.fromLTWH(0, 0, w, h))
      ..style = PaintingStyle.fill;

    // Vertical stem of K
    final stem = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.24, h * 0.22, w * 0.16, h * 0.56),
      const Radius.circular(3),
    );
    canvas.drawRRect(stem, leftBarPaint);

    // Upper diagonal wing
    final upperWing = Path()
      ..moveTo(w * 0.42, h * 0.50)
      ..lineTo(w * 0.72, h * 0.22)
      ..lineTo(w * 0.80, h * 0.30)
      ..lineTo(w * 0.52, h * 0.54)
      ..close();
    canvas.drawPath(upperWing, wingPaint);

    // Lower diagonal wing
    final lowerWing = Path()
      ..moveTo(w * 0.44, h * 0.48)
      ..lineTo(w * 0.78, h * 0.76)
      ..lineTo(w * 0.68, h * 0.80)
      ..lineTo(w * 0.39, h * 0.54)
      ..close();
    canvas.drawPath(lowerWing, wingPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
