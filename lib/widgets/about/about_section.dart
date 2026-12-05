import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../common/glass_card.dart';
import '../common/gradient_button.dart';
import '../common/section_header.dart';

/// About Me section with exact copy, CTA button, and custom Flutter + Database
/// visual illustration.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key, required this.onContactPressed});

  final VoidCallback onContactPressed;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.horizontalPadding(context),
            vertical: isMobile ? 28 : 42,
          ),
          child: GlassCard(
            enableHover: false,
            padding: EdgeInsets.all(isMobile ? 22 : 34),
            borderRadius: 28,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 780;
                if (wide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 11,
                        child: _AboutCopy(onContactPressed: onContactPressed),
                      ),
                      const SizedBox(width: 32),
                      const Expanded(
                        flex: 9,
                        child: _DeveloperArchitectureIllustration(),
                      ),
                    ],
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _AboutCopy(onContactPressed: onContactPressed),
                    const SizedBox(height: 28),
                    const Center(child: _DeveloperArchitectureIllustration()),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _AboutCopy extends StatelessWidget {
  const _AboutCopy({required this.onContactPressed});

  final VoidCallback onContactPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'About Me'),
        const SizedBox(height: 18),
        Text(
          'I am a Freelance Flutter Developer who builds modern mobile and web applications using Flutter and AI-assisted development tools. I leverage AI tools for coding, UI design, debugging, and faster application development, turning ideas into functional digital products.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: 16,
                height: 1.7,
              ),
        ),
        const SizedBox(height: 14),
        Text.rich(
          TextSpan(
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 15.5,
                  height: 1.6,
                ),
            children: const [
              TextSpan(
                text: 'Skills: ',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryText,
                ),
              ),
              TextSpan(
                text: 'Flutter, Dart, Firebase, Supabase, MySQL, AI Tools.',
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _HighlightChip(
              icon: Icons.devices_rounded,
              label: 'Cross-Platform UI',
            ),
            _HighlightChip(
              icon: Icons.storage_rounded,
              label: 'Database-Driven Apps',
            ),
            _HighlightChip(
              icon: Icons.auto_awesome_rounded,
              label: 'Clean & Practical UX',
            ),
          ],
        ),
        const SizedBox(height: 24),
        SoftOutlineButton(
          label: 'Let’s Connect',
          trailingIcon: Icons.arrow_forward_rounded,
          onPressed: onContactPressed,
        ),
      ],
    );
  }
}

class _HighlightChip extends StatelessWidget {
  const _HighlightChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.iceBlue.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.softCyan.withValues(alpha: 0.8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: const Color(0xFF0284C7)),
          const SizedBox(width: 7),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom-built illustration showing Flutter UI connected with SQL/Cloud databases.
class _DeveloperArchitectureIllustration extends StatelessWidget {
  const _DeveloperArchitectureIllustration();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.iceBlue,
            Color(0xFFF3FAFF),
            AppColors.softMint,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Soft ambient cloud circle
          Container(
            width: 170,
            height: 170,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.7),
              boxShadow: AppColors.softShadow,
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Top Flutter + Cloud badge
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.whiteSurface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                  boxShadow: AppColors.softShadow,
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.flutter_dash_rounded,
                      size: 30,
                      color: AppColors.skyBlue,
                    ),
                    SizedBox(width: 10),
                    Icon(
                      Icons.sync_alt_rounded,
                      size: 18,
                      color: AppColors.cyanAccent,
                    ),
                    SizedBox(width: 10),
                    Icon(
                      Icons.cloud_done_rounded,
                      size: 26,
                      color: AppColors.mintAccent,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Database & Schema stack row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 10,
                  children: const [
                    _MiniNodeCard(
                      icon: Icons.storage_rounded,
                      label: 'MySQL / SQL',
                      color: Color(0xFF0284C7),
                      bgColor: AppColors.iceBlue,
                    ),
                    _MiniNodeCard(
                      icon: Icons.verified_user_rounded,
                      label: 'Supabase',
                      color: AppColors.mintAccent,
                      bgColor: AppColors.softMint,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniNodeCard extends StatelessWidget {
  const _MiniNodeCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.bgColor,
  });

  final IconData icon;
  final String label;
  final Color color;
  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.whiteSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
        boxShadow: AppColors.softShadow,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryText,
            ),
          ),
        ],
      ),
    );
  }
}
