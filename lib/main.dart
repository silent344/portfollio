import 'package:flutter/material.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'widgets/about/about_section.dart';
import 'widgets/common/ambient_background.dart';
import 'widgets/contact/contact_section.dart';
import 'widgets/footer/portfolio_footer.dart';
import 'widgets/header/portfolio_navbar.dart';
import 'widgets/hero/hero_section.dart';
import 'widgets/projects/projects_section.dart';
import 'widgets/qualifications/qualifications_section.dart';
import 'widgets/skills/skills_section.dart';

void main() {
  runApp(const KritikPortfolioApp());
}

class KritikPortfolioApp extends StatelessWidget {
  const KritikPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KritiK.dev — Flutter Developer Portfolio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const PortfolioHomePage(),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final ScrollController _scrollController = ScrollController();

  final Map<NavSection, GlobalKey> _sectionKeys = {
    NavSection.home: GlobalKey(),
    NavSection.projects: GlobalKey(),
    NavSection.about: GlobalKey(),
    NavSection.skills: GlobalKey(),
    NavSection.contact: GlobalKey(),
  };

  NavSection _activeSection = NavSection.home;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _handleScroll() {
    NavSection current = NavSection.home;
    for (final entry in _sectionKeys.entries) {
      final ctx = entry.value.currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;
      final dy = box.localToGlobal(Offset.zero).dy;
      if (dy <= 220) {
        current = entry.key;
      }
    }
    if (current != _activeSection) {
      setState(() => _activeSection = current);
    }
  }

  Future<void> _scrollToSection(NavSection section) async {
    setState(() => _activeSection = section);
    if (section == NavSection.home) {
      await _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeOutCubic,
      );
      return;
    }

    final targetContext = _sectionKeys[section]?.currentContext;
    if (targetContext != null) {
      await Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeOutCubic,
        alignment: 0.02,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainBackground,
      body: AmbientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              // Sticky floating pill-style header
              PortfolioNavbar(
                activeSection: _activeSection,
                onSelectSection: _scrollToSection,
              ),
              // Main scrollable portfolio content
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      KeyedSubtree(
                        key: _sectionKeys[NavSection.home],
                        child: HeroSection(
                          onExploreProjects: () =>
                              _scrollToSection(NavSection.projects),
                          onContactMe: () =>
                              _scrollToSection(NavSection.contact),
                        ),
                      ),
                      KeyedSubtree(
                        key: _sectionKeys[NavSection.projects],
                        child: const ProjectsSection(),
                      ),
                      KeyedSubtree(
                        key: _sectionKeys[NavSection.about],
                        child: AboutSection(
                          onContactPressed: () =>
                              _scrollToSection(NavSection.contact),
                        ),
                      ),
                      const QualificationsSection(),
                      KeyedSubtree(
                        key: _sectionKeys[NavSection.skills],
                        child: const SkillsSection(),
                      ),
                      KeyedSubtree(
                        key: _sectionKeys[NavSection.contact],
                        child: const ContactSection(),
                      ),
                      PortfolioFooter(
                        onSelectSection: _scrollToSection,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
