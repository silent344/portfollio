import 'package:flutter/material.dart';
import '../../models/project_model.dart';
import '../../pages/project_details_page.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../common/glass_card.dart';
import '../common/gradient_button.dart';
import '../common/section_header.dart';
import 'project_demo_dialog.dart';
import 'project_mockups.dart';

/// Featured Projects section displaying the 4 signature projects in a
/// responsive grid with custom mockup previews, Watch Demo, and View Details.
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                title: 'Featured Projects',
                subtitle: 'A selection of my work and projects.',
                trailing: isMobile
                    ? null
                    : SoftOutlineButton(
                        label: 'View All Projects',
                        trailingIcon: Icons.arrow_forward_rounded,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 11,
                        ),
                        onPressed: () => _openProjectDetails(
                          context,
                          PortfolioData.featuredProjects.first,
                        ),
                      ),
              ),
              const SizedBox(height: 26),
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  final int columns = width >= 1060
                      ? 4
                      : (width >= 620 ? 2 : 1);
                  const spacing = 20.0;
                  final cardWidth =
                      (width - (spacing * (columns - 1))) / columns;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: PortfolioData.featuredProjects.map((project) {
                      return SizedBox(
                        width: cardWidth,
                        child: ProjectCard(
                          project: project,
                          onViewDetails: () =>
                              _openProjectDetails(context, project),
                          onWatchDemo: () =>
                              ProjectDemoDialog.show(context, project),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openProjectDetails(BuildContext context, ProjectItem project) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        pageBuilder: (_, animation, _) => ProjectDetailsPage(project: project),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.project,
    required this.onViewDetails,
    required this.onWatchDemo,
  });

  final ProjectItem project;
  final VoidCallback onViewDetails;
  final VoidCallback onWatchDemo;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onViewDetails,
      padding: const EdgeInsets.all(16),
      borderRadius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Preview frame + top-right expand icon
          Stack(
            children: [
              ProjectMockupPreview(kind: project.kind),
              Positioned(
                top: 10,
                right: 10,
                child: Material(
                  color: AppColors.whiteSurface.withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(11),
                  child: InkWell(
                    onTap: onViewDetails,
                    borderRadius: BorderRadius.circular(11),
                    child: Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(
                        Icons.open_in_new_rounded,
                        size: 16,
                        color: AppColors.primaryText,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Title & description
          Text(
            project.title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: 18,
                ),
          ),
          const SizedBox(height: 5),
          Text(
            project.shortDescription,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 13.5,
                ),
          ),
          const SizedBox(height: 12),

          // Highlighted feature bullet chips
          ...project.features.take(2).map(
                (f) => Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle_rounded,
                        size: 14,
                        color: project.accentColor,
                      ),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          f,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.secondaryText,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

          const SizedBox(height: 12),
          const Divider(height: 1, color: AppColors.border),
          const SizedBox(height: 12),

          // Bottom Actions: Watch Demo | View Details
          Row(
            children: [
              Expanded(
                child: _CardActionLink(
                  icon: Icons.play_arrow_rounded,
                  label: 'Watch Demo',
                  color: const Color(0xFF0284C7),
                  onTap: onWatchDemo,
                ),
              ),
              Container(
                width: 1,
                height: 18,
                color: AppColors.border,
              ),
              Expanded(
                child: _CardActionLink(
                  icon: Icons.open_in_new_rounded,
                  label: 'View Details',
                  color: AppColors.secondaryText,
                  trailingIcon: true,
                  onTap: onViewDetails,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CardActionLink extends StatefulWidget {
  const _CardActionLink({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    this.trailingIcon = false,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final bool trailingIcon;

  @override
  State<_CardActionLink> createState() => _CardActionLinkState();
}

class _CardActionLinkState extends State<_CardActionLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!widget.trailingIcon) ...[
                Icon(
                  widget.icon,
                  size: 16,
                  color: _hovered ? AppColors.skyBlue : widget.color,
                ),
                const SizedBox(width: 4),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: _hovered ? AppColors.skyBlue : widget.color,
                  ),
                ),
              ),
              if (widget.trailingIcon) ...[
                const SizedBox(width: 4),
                Icon(
                  widget.icon,
                  size: 14,
                  color: _hovered ? AppColors.skyBlue : widget.color,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
