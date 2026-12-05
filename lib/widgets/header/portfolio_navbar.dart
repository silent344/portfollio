import 'dart:ui';
import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../common/kritik_logo.dart';
import '../common/resume_dialog.dart';

enum NavSection {
  home('Home', Icons.home_rounded),
  projects('Projects', Icons.grid_view_rounded),
  about('About', Icons.person_outline_rounded),
  skills('Skills', Icons.auto_awesome_outlined),
  contact('Contact', Icons.mail_outline_rounded);

  const NavSection(this.label, this.icon);
  final String label;
  final IconData icon;
}

/// Floating pill-style website header with responsive mobile menu.
class PortfolioNavbar extends StatelessWidget {
  const PortfolioNavbar({
    super.key,
    required this.activeSection,
    required this.onSelectSection,
  });

  final NavSection activeSection;
  final ValueChanged<NavSection> onSelectSection;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final showFullNav = width >= 1080;
    final showCompactResume = width >= 540;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.horizontalPadding(context),
            vertical: 16,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              KritikLogo(
                onTap: () => onSelectSection(NavSection.home),
              ),
              if (showFullNav) ...[
                const SizedBox(width: 12),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: _PillNavBar(
                      activeSection: activeSection,
                      onSelectSection: onSelectSection,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showCompactResume)
                    _DownloadResumeButton(
                      onPressed: () => ResumeDialog.show(context),
                    ),
                  if (!showFullNav) ...[
                    if (showCompactResume) const SizedBox(width: 10),
                    _MobileMenuButton(
                      activeSection: activeSection,
                      onSelectSection: onSelectSection,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PillNavBar extends StatelessWidget {
  const _PillNavBar({
    required this.activeSection,
    required this.onSelectSection,
  });

  final NavSection activeSection;
  final ValueChanged<NavSection> onSelectSection;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        boxShadow: AppColors.softShadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(999),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppColors.whiteSurface.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: AppColors.border, width: 1.1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: NavSection.values.map((section) {
                return _NavPillItem(
                  section: section,
                  isActive: section == activeSection,
                  onTap: () => onSelectSection(section),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavPillItem extends StatefulWidget {
  const _NavPillItem({
    required this.section,
    required this.isActive,
    required this.onTap,
  });

  final NavSection section;
  final bool isActive;
  final VoidCallback onTap;

  @override
  State<_NavPillItem> createState() => _NavPillItemState();
}

class _NavPillItemState extends State<_NavPillItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final highlighted = widget.isActive || _hovered;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
          decoration: BoxDecoration(
            color: widget.isActive
                ? AppColors.iceBlue
                : (_hovered
                    ? AppColors.iceBlue.withValues(alpha: 0.55)
                    : Colors.transparent),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.section.icon,
                size: 16,
                color: widget.isActive
                    ? AppColors.skyBlue
                    : (highlighted
                        ? AppColors.primaryText
                        : AppColors.secondaryText),
              ),
              const SizedBox(width: 6),
              Text(
                widget.section.label,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight:
                      widget.isActive ? FontWeight.w700 : FontWeight.w600,
                  color: widget.isActive
                      ? const Color(0xFF0284C7)
                      : (highlighted
                          ? AppColors.primaryText
                          : AppColors.secondaryText),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DownloadResumeButton extends StatefulWidget {
  const _DownloadResumeButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  State<_DownloadResumeButton> createState() => _DownloadResumeButtonState();
}

class _DownloadResumeButtonState extends State<_DownloadResumeButton> {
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
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: _hovered ? AppColors.softCyan.withValues(alpha: 0.65) : AppColors.iceBlue,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: _hovered
                  ? AppColors.skyBlue.withValues(alpha: 0.5)
                  : AppColors.softCyan,
            ),
            boxShadow: _hovered ? AppColors.softShadow : null,
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.download_rounded,
                size: 16,
                color: Color(0xFF0284C7),
              ),
              SizedBox(width: 7),
              Text(
                'Download Resume',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0284C7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileMenuButton extends StatelessWidget {
  const _MobileMenuButton({
    required this.activeSection,
    required this.onSelectSection,
  });

  final NavSection activeSection;
  final ValueChanged<NavSection> onSelectSection;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => _openMobileMenu(context),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.whiteSurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
          boxShadow: AppColors.softShadow,
        ),
        child: const Icon(
          Icons.menu_rounded,
          color: AppColors.primaryText,
          size: 22,
        ),
      ),
    );
  }

  void _openMobileMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.whiteSurface,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: AppColors.border),
            boxShadow: AppColors.hoverShadow,
          ),
          child: Material(
            type: MaterialType.transparency,
            child: SingleChildScrollView(
              child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const KritikLogo(),
                    IconButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ...NavSection.values.map((section) {
                  final active = section == activeSection;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      tileColor: active ? AppColors.iceBlue : Colors.transparent,
                      leading: Icon(
                        section.icon,
                        color: active
                            ? AppColors.skyBlue
                            : AppColors.secondaryText,
                      ),
                      title: Text(
                        section.label,
                        style: TextStyle(
                          fontWeight:
                              active ? FontWeight.w700 : FontWeight.w600,
                          color: active
                              ? const Color(0xFF0284C7)
                              : AppColors.primaryText,
                        ),
                      ),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        onSelectSection(section);
                      },
                    ),
                  );
                }),
                const SizedBox(height: 8),
                _DownloadResumeButton(
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    ResumeDialog.show(context);
                  },
                ),
              ],
              ),
            ),
          ),
        );
      },
    );
  }
}
