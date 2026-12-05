import 'package:flutter/material.dart';
import '../models/project_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/common/ambient_background.dart';
import '../widgets/common/glass_card.dart';
import '../widgets/common/gradient_button.dart';
import '../widgets/common/kritik_logo.dart';
import '../widgets/projects/project_demo_dialog.dart';
import '../widgets/projects/project_mockups.dart';

/// Dedicated Project Details page opened when clicking any project card or
/// its "View Details" button.
class ProjectDetailsPage extends StatelessWidget {
  const ProjectDetailsPage({super.key, required this.project});

  final ProjectItem project;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Scaffold(
      backgroundColor: AppColors.mainBackground,
      body: AmbientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.horizontalPadding(context),
              vertical: 20,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints:
                    const BoxConstraints(maxWidth: Responsive.maxContentWidth),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top bar with Back button & Logo
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SoftOutlineButton(
                          label: 'Back to Portfolio',
                          icon: Icons.arrow_back_rounded,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        if (!isMobile) const KritikLogo(),
                      ],
                    ),
                    const SizedBox(height: 28),

                    // Main project overview card
                    GlassCard(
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
                                  child: _ProjectOverviewCopy(project: project),
                                ),
                                const SizedBox(width: 32),
                                Expanded(
                                  flex: 9,
                                  child: ProjectMockupPreview(
                                    kind: project.kind,
                                    compact: false,
                                  ),
                                ),
                              ],
                            );
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ProjectMockupPreview(
                                kind: project.kind,
                                compact: false,
                              ),
                              const SizedBox(height: 24),
                              _ProjectOverviewCopy(project: project),
                            ],
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Features & Architecture cards
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final wide = constraints.maxWidth >= 740;
                        final featuresCard = GlassCard(
                          enableHover: false,
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Key Features',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.primaryText,
                                ),
                              ),
                              const SizedBox(height: 14),
                              ...project.features.map(
                                (feature) => Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Icon(
                                        Icons.check_circle_rounded,
                                        size: 18,
                                        color: project.accentColor,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          feature,
                                          style: const TextStyle(
                                            fontSize: 14.5,
                                            color: AppColors.primaryText,
                                            height: 1.4,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );

                        final archCard = GlassCard(
                          enableHover: false,
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Tech Stack & Architecture',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.primaryText,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: project.techStack.map((tech) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 7,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.iceBlue,
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(
                                        color: AppColors.softCyan,
                                      ),
                                    ),
                                    child: Text(
                                      tech,
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF0284C7),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 18),
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: AppColors.mainBackground,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Text(
                                  project.architectureHighlight,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    height: 1.5,
                                    color: AppColors.secondaryText,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );

                        if (wide) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: featuresCard),
                              const SizedBox(width: 20),
                              Expanded(child: archCard),
                            ],
                          );
                        }
                        return Column(
                          children: [
                            featuresCard,
                            const SizedBox(height: 20),
                            archCard,
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 36),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProjectOverviewCopy extends StatelessWidget {
  const _ProjectOverviewCopy({required this.project});

  final ProjectItem project;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: project.tintBackground,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            project.platformLabel,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: project.accentColor,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          project.title,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 34,
              ),
        ),
        const SizedBox(height: 12),
        Text(
          project.fullDescription,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            GradientButton(
              label: 'Watch Interactive Demo',
              icon: Icons.play_arrow_rounded,
              onPressed: () => ProjectDemoDialog.show(context, project),
            ),
            SoftOutlineButton(
              label: 'All Projects',
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ],
    );
  }
}
