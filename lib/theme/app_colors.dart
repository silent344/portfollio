import 'package:flutter/material.dart';

/// Core color palette inspired by the soft Ice Blue, Cyan, Mint, and Lavender
/// reference aesthetic.
class AppColors {
  AppColors._();

  static const Color mainBackground = Color(0xFFF8FBFF);
  static const Color whiteSurface = Color(0xFFFFFFFF);
  static const Color iceBlue = Color(0xFFEAF6FF);
  static const Color softCyan = Color(0xFFBDEFFF);
  static const Color skyBlue = Color(0xFF38BDF8);
  static const Color cyanAccent = Color(0xFF22C5D9);
  static const Color softMint = Color(0xFFD9FBEF);
  static const Color mintAccent = Color(0xFF10B981);
  static const Color tealAccent = Color(0xFF14B8A6);
  static const Color lavenderGlow = Color(0xFFEAE7FF);
  static const Color lavenderAccent = Color(0xFF818CF8);

  static const Color primaryText = Color(0xFF101828);
  static const Color secondaryText = Color(0xFF64748B);
  static const Color mutedText = Color(0xFF94A3B8);
  static const Color border = Color(0xFFE5EDF5);

  static const LinearGradient primaryCtaGradient = LinearGradient(
    colors: [skyBlue, cyanAccent],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient headlineAccentGradient = LinearGradient(
    colors: [Color(0xFF3B82F6), skyBlue, Color(0xFF2DD4BF)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient softSurfaceGradient = LinearGradient(
    colors: [iceBlue, whiteSurface, softMint],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardPreviewGradient = LinearGradient(
    colors: [Color(0xFFEAF6FF), Color(0xFFF3FAFF), Color(0xFFEAE7FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static List<BoxShadow> get softShadow => [
    BoxShadow(
      color: const Color(0xFF101828).withValues(alpha: 0.05),
      blurRadius: 24,
      offset: const Offset(0, 10),
    ),
    BoxShadow(
      color: skyBlue.withValues(alpha: 0.06),
      blurRadius: 32,
      offset: const Offset(0, 12),
    ),
  ];

  static List<BoxShadow> get hoverShadow => [
    BoxShadow(
      color: const Color(0xFF101828).withValues(alpha: 0.08),
      blurRadius: 32,
      offset: const Offset(0, 16),
    ),
    BoxShadow(
      color: skyBlue.withValues(alpha: 0.16),
      blurRadius: 36,
      offset: const Offset(0, 14),
    ),
  ];
}
