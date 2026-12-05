import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/app_colors.dart';
import 'gradient_button.dart';

/// Clean Resume preview modal triggered by the "Download Resume" header button.
class ResumeDialog extends StatelessWidget {
  const ResumeDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (_) => const ResumeDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 560),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: AppColors.whiteSurface,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColors.border),
          boxShadow: AppColors.hoverShadow,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.iceBlue,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.description_outlined,
                          color: AppColors.skyBlue,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Kritik Khodiyar',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primaryText,
                            ),
                          ),
                          Text(
                            'Flutter & Database Developer',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.secondaryText,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                    color: AppColors.secondaryText,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.mainBackground,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _ResumeRow(
                      title: 'Core Focus',
                      value:
                          'Multi-platform Flutter apps, responsive UI/UX, and database-driven architectures.',
                    ),
                    SizedBox(height: 12),
                    _ResumeRow(
                      title: 'Technologies',
                      value:
                          'Flutter, Dart, MySQL, SQL, Database Design, Supabase, Firebase, HTML & CSS',
                    ),
                    SizedBox(height: 12),
                    _ResumeRow(
                      title: 'Featured Work',
                      value:
                          'Audio Cutter, Video Cutter, Voice Calculator, Special Reminder',
                    ),
                    SizedBox(height: 12),
                    _ResumeRow(
                      title: 'Contact',
                      value:
                          'Phone: +91 8102575318  •  Email: khodiyarkritik97@gmail.com',
                    ),
                    SizedBox(height: 12),
                    _ResumeRow(
                      title: 'Qualifications',
                      value:
                          'Graduation in BCA (IGNOU, 2026 — 59.68%)\n12th (Jharkhand Board, 2022 — 64.8%)\n10th (Jharkhand Board, 2020 — 64.8%)',
                    ),
                    SizedBox(height: 12),
                    _ResumeRow(
                      title: 'Availability',
                      value: 'Open for freelance projects & client collaborations',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  GradientButton(
                    label: 'Copy Summary',
                    icon: Icons.copy_rounded,
                    onPressed: () async {
                      await Clipboard.setData(
                        const ClipboardData(
                          text:
                              'Kritik Khodiyar — Flutter Developer\nPhone: +91 8102575318\nEmail: khodiyarkritik97@gmail.com\nQualifications: BCA (IGNOU, 2026 — 59.68%), 12th (Jharkhand Board, 2022 — 64.8%), 10th (Jharkhand Board, 2020 — 64.8%)\nSkills: Flutter, Dart, MySQL, SQL, Database Design, Supabase, Firebase, HTML & CSS\nProjects: Audio Cutter, Video Cutter, Voice Calculator, Special Reminder',
                        ),
                      );
                      if (context.mounted) {
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text(
                              'Resume summary copied to clipboard!',
                            ),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: AppColors.primaryText,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  SoftOutlineButton(
                    label: 'Close',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResumeRow extends StatelessWidget {
  const _ResumeRow({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: AppColors.cyanAccent,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            height: 1.45,
            color: AppColors.primaryText,
          ),
        ),
      ],
    );
  }
}
