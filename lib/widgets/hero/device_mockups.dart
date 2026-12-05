import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

/// Custom-built Laptop + Smartphone mockup with subtle floating technology icons
/// and soft pastel gradients, matching the reference composition.
class HeroDeviceShowcase extends StatefulWidget {
  const HeroDeviceShowcase({super.key});

  @override
  State<HeroDeviceShowcase> createState() => _HeroDeviceShowcaseState();
}

class _HeroDeviceShowcaseState extends State<HeroDeviceShowcase>
    with SingleTickerProviderStateMixin {
  late final AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 390,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // Soft pastel aura behind devices
          Container(
            width: 380,
            height: 320,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.softCyan.withValues(alpha: 0.48),
                  AppColors.lavenderGlow.withValues(alpha: 0.42),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          // Laptop Mockup
          Positioned(
            left: 8,
            top: 48,
            child: _LaptopMockup(),
          ),

          // Overlapping Smartphone Mockup
          Positioned(
            right: 22,
            bottom: 24,
            child: _SmartphoneMockup(),
          ),

          // Floating tech badge: </> Code
          AnimatedBuilder(
            animation: _floatController,
            builder: (context, child) {
              final dy = math.sin(_floatController.value * math.pi) * 8;
              return Positioned(
                top: 10 + dy,
                right: 120,
                child: child!,
              );
            },
            child: const _FloatingTechBadge(
              icon: Icons.code_rounded,
              color: Color(0xFF3B82F6),
              bgColor: AppColors.whiteSurface,
            ),
          ),

          // Floating tech badge: Database
          AnimatedBuilder(
            animation: _floatController,
            builder: (context, child) {
              final dy = math.cos(_floatController.value * math.pi) * 7;
              return Positioned(
                top: 64 + dy,
                right: 6,
                child: child!,
              );
            },
            child: const _FloatingTechBadge(
              icon: Icons.storage_rounded,
              color: AppColors.cyanAccent,
              bgColor: AppColors.whiteSurface,
            ),
          ),

          // Floating tech badge: Settings / Architecture
          AnimatedBuilder(
            animation: _floatController,
            builder: (context, child) {
              final dy = math.sin((_floatController.value + 0.5) * math.pi) * 6;
              return Positioned(
                bottom: 58 + dy,
                right: 0,
                child: child!,
              );
            },
            child: const _FloatingTechBadge(
              icon: Icons.settings_rounded,
              color: AppColors.lavenderAccent,
              bgColor: AppColors.whiteSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _LaptopMockup extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Screen bezel
        Container(
          width: 315,
          height: 222,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            border: Border.all(color: const Color(0xFFCBD5E1), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF101828).withValues(alpha: 0.14),
                blurRadius: 30,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFFFFFFF),
                  Color(0xFFF0F9FF),
                  Color(0xFFECFEFF),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Mini app top bar
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFB7185),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFBBF24),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFF34D399),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.iceBlue,
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: const Text(
                        'Flutter Web',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0284C7),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Dashboard cards inside laptop screen
                Expanded(
                  child: Row(
                    children: [
                      // Left Flutter emblem card
                      Expanded(
                        flex: 5,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.whiteSurface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: const Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.flutter_dash_rounded,
                                  size: 46,
                                  color: AppColors.skyBlue,
                                ),
                                SizedBox(height: 6),
                                Text(
                                  'Multi-Platform UI',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Right data/metrics column
                      Expanded(
                        flex: 6,
                        child: Column(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      AppColors.iceBlue,
                                      AppColors.softMint,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(
                                      Icons.storage_rounded,
                                      size: 18,
                                      color: AppColors.tealAccent,
                                    ),
                                    SizedBox(width: 8),
                                    Expanded(
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        alignment: Alignment.centerLeft,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              'Database Sync',
                                              style: TextStyle(
                                                fontSize: 9.5,
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.primaryText,
                                              ),
                                            ),
                                            Text(
                                              'MySQL • Supabase',
                                              style: TextStyle(
                                                fontSize: 8.5,
                                                color: AppColors.secondaryText,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppColors.whiteSurface,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    _MiniBar(height: 18, color: AppColors.softCyan),
                                    _MiniBar(height: 28, color: AppColors.skyBlue),
                                    _MiniBar(height: 22, color: AppColors.lavenderAccent),
                                    _MiniBar(height: 34, color: AppColors.cyanAccent),
                                    _MiniBar(height: 26, color: AppColors.mintAccent),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        // Laptop aluminum base
        Container(
          width: 360,
          height: 14,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFE2E8F0), Color(0xFFF8FAFC), Color(0xFFCBD5E1)],
            ),
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(12),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF101828).withValues(alpha: 0.10),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Center(
            child: Container(
              width: 56,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFF94A3B8),
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MiniBar extends StatelessWidget {
  const _MiniBar({required this.height, required this.color});

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class _SmartphoneMockup extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 136,
      height: 262,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: const Color(0xFFCBD5E1), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF101828).withValues(alpha: 0.18),
            blurRadius: 28,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFFFFFF),
              Color(0xFFEAF6FF),
              Color(0xFFD9FBEF),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(9),
        child: Column(
          children: [
            // Dynamic island / notch
            Container(
              width: 42,
              height: 5,
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.whiteSurface,
                shape: BoxShape.circle,
                boxShadow: AppColors.softShadow,
              ),
              child: const Icon(
                Icons.flutter_dash_rounded,
                size: 28,
                color: AppColors.skyBlue,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'KritiK.dev',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryText,
              ),
            ),
            const Text(
              'Clean Mobile UI',
              style: TextStyle(
                fontSize: 8.5,
                color: AppColors.secondaryText,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.whiteSurface.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    size: 14,
                    color: AppColors.mintAccent,
                  ),
                  SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '60 FPS Smooth',
                      style: TextStyle(
                        fontSize: 8.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              height: 24,
              decoration: BoxDecoration(
                gradient: AppColors.primaryCtaGradient,
                borderRadius: BorderRadius.circular(99),
              ),
              child: const Center(
                child: Text(
                  'Explore',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FloatingTechBadge extends StatelessWidget {
  const _FloatingTechBadge({
    required this.icon,
    required this.color,
    required this.bgColor,
  });

  final IconData icon;
  final Color color;
  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: bgColor.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: AppColors.softShadow,
      ),
      child: Icon(icon, color: color, size: 25),
    );
  }
}
