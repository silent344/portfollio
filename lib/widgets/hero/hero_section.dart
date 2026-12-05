import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../common/gradient_button.dart';
import 'device_mockups.dart';

/// Hero section with availability badge, gradient-accented headline,
/// supporting description, CTAs, technology badges, and device showcase.
class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onExploreProjects,
    required this.onContactMe,
  });

  final VoidCallback onExploreProjects;
  final VoidCallback onContactMe;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.horizontalPadding(context),
            vertical: Responsive.isMobile(context) ? 20 : 36,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 900;
              if (isWide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 11,
                      child: _HeroCopy(
                        onExploreProjects: onExploreProjects,
                        onContactMe: onContactMe,
                      ),
                    ),
                    const SizedBox(width: 28),
                    const Expanded(
                      flex: 10,
                      child: HeroDeviceShowcase(),
                    ),
                  ],
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _HeroCopy(
                    onExploreProjects: onExploreProjects,
                    onContactMe: onContactMe,
                  ),
                  const SizedBox(height: 36),
                  const Center(
                    child: SizedBox(
                      width: 440,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: SizedBox(
                          width: 470,
                          child: HeroDeviceShowcase(),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.onExploreProjects,
    required this.onContactMe,
  });

  final VoidCallback onExploreProjects;
  final VoidCallback onContactMe;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final headlineSize = isMobile ? 36.0 : 52.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Available for Freelance Projects badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: AppColors.softMint,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: AppColors.mintAccent.withValues(alpha: 0.25),
            ),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _PulsingDot(),
              SizedBox(width: 8),
              Flexible(
                child: Text(
                  'Available for Freelance Projects',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF047857),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),

        // Main Headline
        Text(
          'Building Digital\nExperiences with',
          style: TextStyle(
            fontSize: headlineSize,
            fontWeight: FontWeight.w800,
            letterSpacing: -1.4,
            height: 1.08,
            color: AppColors.primaryText,
          ),
        ),
        ShaderMask(
          shaderCallback: (bounds) =>
              AppColors.headlineAccentGradient.createShader(bounds),
          child: Text(
            'Flutter.',
            style: TextStyle(
              fontSize: headlineSize + 4,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.5,
              height: 1.12,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 18),

        // Supporting description
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Text(
            'I build modern applications with Flutter, responsive interfaces, and database-driven solutions.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: isMobile ? 15.5 : 17,
                  color: AppColors.secondaryText,
                ),
          ),
        ),
        const SizedBox(height: 28),

        // Primary & Secondary CTAs
        Wrap(
          spacing: 14,
          runSpacing: 12,
          children: [
            GradientButton(
              label: 'Explore My Projects',
              trailingIcon: Icons.arrow_forward_rounded,
              onPressed: onExploreProjects,
            ),
            SoftOutlineButton(
              label: 'Contact Me',
              icon: Icons.mail_outline_rounded,
              onPressed: onContactMe,
            ),
          ],
        ),
        const SizedBox(height: 26),

        // Technology badges
        const Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _TechBadge(
              label: 'Flutter',
              icon: Icons.flutter_dash_rounded,
              iconColor: AppColors.skyBlue,
            ),
            _TechBadge(
              label: 'Dart',
              icon: Icons.code_rounded,
              iconColor: AppColors.cyanAccent,
            ),
            _TechBadge(
              label: 'MySQL',
              icon: Icons.storage_rounded,
              iconColor: Color(0xFF0284C7),
            ),
            _TechBadge(
              label: 'Supabase',
              icon: Icons.bolt_rounded,
              iconColor: AppColors.mintAccent,
            ),
          ],
        ),
      ],
    );
  }
}

class _PulsingDot extends StatefulWidget {
  const _PulsingDot();

  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.mintAccent,
            boxShadow: [
              BoxShadow(
                color: AppColors.mintAccent
                    .withValues(alpha: 0.3 + (_controller.value * 0.45)),
                blurRadius: 6 + (_controller.value * 5),
                spreadRadius: _controller.value * 1.5,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _TechBadge extends StatelessWidget {
  const _TechBadge({
    required this.label,
    required this.icon,
    required this.iconColor,
  });

  final String label;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.whiteSurface.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF101828).withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: iconColor),
          const SizedBox(width: 7),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
        ],
      ),
    );
  }
}
