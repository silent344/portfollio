import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../common/glass_card.dart';
import '../common/kritik_logo.dart';
import '../header/portfolio_navbar.dart';

/// Clean rounded footer matching the reference aesthetic:
/// KritiK.dev logo, "Build • Create • Grow" tagline, navigation links,
/// social media icons, and copyright text.
class PortfolioFooter extends StatelessWidget {
  const PortfolioFooter({
    super.key,
    required this.onSelectSection,
  });

  final ValueChanged<NavSection> onSelectSection;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            Responsive.horizontalPadding(context),
            12,
            Responsive.horizontalPadding(context),
            28,
          ),
          child: Column(
            children: [
              GlassCard(
                enableHover: false,
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 30,
                  vertical: 20,
                ),
                borderRadius: 24,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final wide = constraints.maxWidth >= 780;
                    if (wide) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          KritikLogo(
                            subtitle: 'Build • Create • Grow',
                            onTap: () => onSelectSection(NavSection.home),
                          ),
                          Wrap(
                            spacing: 26,
                            children: NavSection.values.map((section) {
                              return _FooterLink(
                                label: section.label,
                                onTap: () => onSelectSection(section),
                              );
                            }).toList(),
                          ),
                          const _SocialIconsRow(),
                        ],
                      );
                    }

                    return Column(
                      children: [
                        KritikLogo(
                          subtitle: 'Build • Create • Grow',
                          onTap: () => onSelectSection(NavSection.home),
                        ),
                        const SizedBox(height: 18),
                        Wrap(
                          spacing: 18,
                          runSpacing: 10,
                          alignment: WrapAlignment.center,
                          children: NavSection.values.map((section) {
                            return _FooterLink(
                              label: section.label,
                              onTap: () => onSelectSection(section),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 18),
                        const _SocialIconsRow(),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                '© 2026 KritiK.dev. All rights reserved.',
                style: TextStyle(
                  fontSize: 12.5,
                  color: AppColors.secondaryText,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterLink extends StatefulWidget {
  const _FooterLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<_FooterLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: _hovered ? AppColors.skyBlue : AppColors.primaryText,
          ),
        ),
      ),
    );
  }
}

class _SocialIconsRow extends StatelessWidget {
  const _SocialIconsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _SocialIconButton(
          icon: Icons.code_rounded,
          tooltip: 'GitHub: github.com/kritik-khodiyar',
          copyValue: 'github.com/kritik-khodiyar',
        ),
        const SizedBox(width: 10),
        _SocialIconButton(
          icon: Icons.work_outline_rounded,
          tooltip: 'LinkedIn: linkedin.com/in/kritik-khodiyar',
          copyValue: 'linkedin.com/in/kritik-khodiyar',
        ),
        const SizedBox(width: 10),
        _SocialIconButton(
          icon: Icons.handshake_outlined,
          tooltip: 'Upwork: upwork.com/freelancers/kritik',
          copyValue: 'upwork.com/freelancers/kritik',
        ),
        const SizedBox(width: 10),
        _SocialIconButton(
          icon: Icons.phone_outlined,
          tooltip: 'Phone: +91 8102575318',
          copyValue: '+91 8102575318',
        ),
        const SizedBox(width: 10),
        _SocialIconButton(
          icon: Icons.mail_outline_rounded,
          tooltip: 'Email: khodiyarkritik97@gmail.com',
          copyValue: 'khodiyarkritik97@gmail.com',
        ),
      ],
    );
  }
}

class _SocialIconButton extends StatefulWidget {
  const _SocialIconButton({
    required this.icon,
    required this.tooltip,
    required this.copyValue,
  });

  final IconData icon;
  final String tooltip;
  final String copyValue;

  @override
  State<_SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<_SocialIconButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: () async {
            await Clipboard.setData(ClipboardData(text: widget.copyValue));
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Copied: ${widget.copyValue}'),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: AppColors.primaryText,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            }
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _hovered ? AppColors.iceBlue : AppColors.mainBackground,
              border: Border.all(
                color: _hovered
                    ? AppColors.skyBlue.withValues(alpha: 0.5)
                    : AppColors.border,
              ),
            ),
            child: Icon(
              widget.icon,
              size: 18,
              color: _hovered ? AppColors.skyBlue : AppColors.primaryText,
            ),
          ),
        ),
      ),
    );
  }
}
