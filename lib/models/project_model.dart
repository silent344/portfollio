import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum ProjectKind { audioCutter, videoCutter, voiceCalculator, specialReminder }

class ProjectItem {
  const ProjectItem({
    required this.id,
    required this.kind,
    required this.title,
    required this.shortDescription,
    required this.fullDescription,
    required this.features,
    required this.techStack,
    required this.architectureHighlight,
    required this.accentColor,
    required this.tintBackground,
    required this.platformLabel,
    this.demoVideoAsset,
  });

  final String id;
  final ProjectKind kind;
  final String title;
  final String shortDescription;
  final String fullDescription;
  final List<String> features;
  final List<String> techStack;
  final String architectureHighlight;
  final Color accentColor;
  final Color tintBackground;
  final String platformLabel;
  final String? demoVideoAsset;
}

class SkillItem {
  const SkillItem({
    required this.name,
    required this.category,
    required this.description,
    required this.icon,
    required this.accentColor,
    required this.tintColor,
  });

  final String name;
  final String category;
  final String description;
  final IconData icon;
  final Color accentColor;
  final Color tintColor;
}

class ContactChannel {
  const ContactChannel({
    required this.title,
    required this.handle,
    required this.subtitle,
    required this.url,
    required this.icon,
    required this.accentColor,
    required this.tintColor,
  });

  final String title;
  final String handle;
  final String subtitle;
  final String url;
  final IconData icon;
  final Color accentColor;
  final Color tintColor;
}

class QualificationItem {
  const QualificationItem({
    required this.level,
    required this.boardOrUniversity,
    required this.passingYear,
    required this.percentage,
    required this.icon,
    required this.accentColor,
    required this.tintColor,
  });

  final String level;
  final String boardOrUniversity;
  final String passingYear;
  final String percentage;
  final IconData icon;
  final Color accentColor;
  final Color tintColor;
}

class PortfolioData {
  PortfolioData._();

  static const List<ProjectItem> featuredProjects = [
    ProjectItem(
      id: 'audio-cutter',
      kind: ProjectKind.audioCutter,
      title: 'Audio Cutter',
      shortDescription: 'Trim and edit audio with precision.',
      fullDescription:
          'A clean, responsive Flutter audio editing utility built for fast, accurate sound trimming. Users can visualize audio waveforms, scrub to exact timestamps, preview segments in real time, and export trimmed clips effortlessly.',
      features: [
        'Audio trimming and editing',
        'Interactive waveform visualization',
        'Precise millisecond-level audio selection',
        'Instant segment playback and export workflow',
      ],
      techStack: ['Flutter', 'Dart', 'CustomPainter', 'Audio Processing'],
      architectureHighlight:
          'Uses a custom-painted waveform timeline with smooth gesture scrubbing and decoupled playback state.',
      accentColor: AppColors.skyBlue,
      tintBackground: AppColors.iceBlue,
      platformLabel: 'Mobile & Desktop',
      demoVideoAsset: 'assets/videos/audio_cutter.mp4',
    ),
    ProjectItem(
      id: 'video-cutter',
      kind: ProjectKind.videoCutter,
      title: 'Video Cutter',
      shortDescription: 'Edit and trim videos easily.',
      fullDescription:
          'An intuitive video trimming application designed with a clutter-free editing interface. Built to help creators quickly select start and end frames, preview cuts, and save clean clips without heavy desktop software.',
      features: [
        'Smooth video trimming with frame handles',
        'Simple, distraction-free editing interface',
        'Real-time timeline scrubber and duration badge',
        'Optimized export presets for sharing',
      ],
      techStack: ['Flutter', 'Dart', 'Timeline UI', 'Media Pipeline'],
      architectureHighlight:
          'Responsive timeline controller with frame-accurate range selection and clean state separation.',
      accentColor: AppColors.cyanAccent,
      tintBackground: AppColors.softCyan,
      platformLabel: 'Android & iOS',
    ),
    ProjectItem(
      id: 'voice-calculator',
      kind: ProjectKind.voiceCalculator,
      title: 'Voice Calculator',
      shortDescription: 'Calculate using voice commands.',
      fullDescription:
          'A dual-mode calculator combining natural speech-to-expression parsing with a tactile standard calculator keypad. Speak everyday math queries hands-free or switch seamlessly to button input.',
      features: [
        'Hands-free voice-command calculations',
        'Clean standard calculator interface',
        'Natural expression parsing and live history',
        'Instant toggle between voice and keypad modes',
      ],
      techStack: ['Flutter', 'Dart', 'Speech Recognition', 'Expression Engine'],
      architectureHighlight:
          'Tokenizes spoken phrases into safe arithmetic AST evaluations with real-time visual feedback.',
      accentColor: AppColors.lavenderAccent,
      tintBackground: AppColors.lavenderGlow,
      platformLabel: 'Cross-Platform',
      demoVideoAsset: 'assets/videos/voice_calculator.mp4',
    ),
    ProjectItem(
      id: 'special-reminder',
      kind: ProjectKind.specialReminder,
      title: 'Special Reminder',
      shortDescription: 'Never miss important dates.',
      fullDescription:
          'An all-in-one personal companion app uniting special date reminders, structured notes and checklists, and daily weather & news snapshots inside a calm, organized Flutter interface.',
      features: [
        'Special date and milestone reminders',
        'Organized notes and interactive checklists',
        'Integrated local weather and news features',
        'Clean daily agenda view with priority tags',
      ],
      techStack: ['Flutter', 'Dart', 'SQL / Local DB', 'REST APIs'],
      architectureHighlight:
          'Local-first database persistence paired with lightweight weather and news feed synchronization.',
      accentColor: AppColors.mintAccent,
      tintBackground: AppColors.softMint,
      platformLabel: 'Multi-Platform',
      demoVideoAsset: 'assets/videos/special_reminder.mp4',
    ),
  ];

  static const List<SkillItem> skills = [
    SkillItem(
      name: 'Flutter',
      category: 'UI Framework',
      description:
          'Responsive multi-platform apps with custom widgets & animations.',
      icon: Icons.flutter_dash_rounded,
      accentColor: AppColors.skyBlue,
      tintColor: AppColors.iceBlue,
    ),
    SkillItem(
      name: 'Dart',
      category: 'Language',
      description: 'Clean, strongly typed, null-safe application architecture.',
      icon: Icons.code_rounded,
      accentColor: AppColors.cyanAccent,
      tintColor: AppColors.softCyan,
    ),
    SkillItem(
      name: 'MySQL',
      category: 'Relational DB',
      description:
          'Structured relational schemas, joins, indexing, and queries.',
      icon: Icons.storage_rounded,
      accentColor: Color(0xFF0284C7),
      tintColor: AppColors.iceBlue,
    ),
    SkillItem(
      name: 'SQL',
      category: 'Query Language',
      description:
          'Data modeling, aggregations, transactions, and optimization.',
      icon: Icons.table_chart_rounded,
      accentColor: AppColors.tealAccent,
      tintColor: AppColors.softMint,
    ),
    SkillItem(
      name: 'Database Design',
      category: 'Architecture',
      description:
          'Normalized ER modeling for scalable, maintainable data flows.',
      icon: Icons.schema_rounded,
      accentColor: AppColors.lavenderAccent,
      tintColor: AppColors.lavenderGlow,
    ),
    SkillItem(
      name: 'Supabase',
      category: 'Backend & Auth',
      description:
          'Postgres-backed auth, realtime sync, and row-level security.',
      icon: Icons.bolt_rounded,
      accentColor: AppColors.mintAccent,
      tintColor: AppColors.softMint,
    ),
    SkillItem(
      name: 'Firebase',
      category: 'Cloud Platform',
      description: 'Firestore, authentication, cloud storage, and app hosting.',
      icon: Icons.cloud_done_rounded,
      accentColor: Color(0xFFF59E0B),
      tintColor: Color(0xFFFEF3C7),
    ),
    SkillItem(
      name: 'HTML & CSS',
      category: 'Web Fundamentals',
      description:
          'Semantic markup, responsive layouts, and modern web styling.',
      icon: Icons.web_rounded,
      accentColor: AppColors.skyBlue,
      tintColor: AppColors.iceBlue,
    ),
  ];

  static const List<ContactChannel> contactChannels = [
    ContactChannel(
      title: 'Email',
      handle: 'khodiyarkritik97@gmail.com',
      subtitle: 'Direct project & freelance inquiries',
      url: 'mailto:khodiyarkritik97@gmail.com',
      icon: Icons.mail_outline_rounded,
      accentColor: AppColors.skyBlue,
      tintColor: AppColors.iceBlue,
    ),
    ContactChannel(
      title: 'Phone',
      handle: '+91 8102575318',
      subtitle: 'Call or WhatsApp for quick discussion',
      url: 'tel:+918102575318',
      icon: Icons.phone_outlined,
      accentColor: AppColors.tealAccent,
      tintColor: AppColors.softMint,
    ),
    ContactChannel(
      title: 'LinkedIn',
      handle: 'linkedin.com/in/kritik-khodiyar',
      subtitle: 'Connect professionally & view experience',
      url: 'https://www.linkedin.com/in/kritikkhodiyar',
      icon: Icons.work_outline_rounded,
      accentColor: Color(0xFF0284C7),
      tintColor: AppColors.iceBlue,
    ),
    ContactChannel(
      title: 'GitHub',
      handle: 'github.com/kritik-khodiyar',
      subtitle: 'Explore repositories & Flutter code',
      url: 'https://github.com/silent344',
      icon: Icons.code_rounded,
      accentColor: AppColors.primaryText,
      tintColor: AppColors.lavenderGlow,
    ),
    ContactChannel(
      title: 'Upwork',
      handle: 'upwork.com/freelancers/kritik',
      subtitle: 'Available for freelance contracts',
      url: 'https://www.upwork.com',
      icon: Icons.handshake_outlined,
      accentColor: AppColors.mintAccent,
      tintColor: AppColors.softMint,
    ),
  ];

  static const List<QualificationItem> qualifications = [
    QualificationItem(
      level: 'Graduation in BCA',
      boardOrUniversity: 'IGNOU',
      passingYear: '2026',
      percentage: '59.68%',
      icon: Icons.school_rounded,
      accentColor: AppColors.skyBlue,
      tintColor: AppColors.iceBlue,
    ),
    QualificationItem(
      level: '12th (Intermediate)',
      boardOrUniversity: 'Jharkhand Board',
      passingYear: '2022',
      percentage: '64.8%',
      icon: Icons.menu_book_rounded,
      accentColor: AppColors.cyanAccent,
      tintColor: AppColors.softCyan,
    ),
    QualificationItem(
      level: '10th (Matriculation)',
      boardOrUniversity: 'Jharkhand Board',
      passingYear: '2020',
      percentage: '64.8%',
      icon: Icons.workspace_premium_rounded,
      accentColor: AppColors.mintAccent,
      tintColor: AppColors.softMint,
    ),
  ];
}
