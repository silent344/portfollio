import 'package:flutter/material.dart';
import '../../models/project_model.dart';
import '../../theme/app_colors.dart';

/// Custom-built mini smartphone mockup previews for each of the 4 featured projects,
/// matching the tilted/framed visual style of the reference image.
class ProjectMockupPreview extends StatelessWidget {
  const ProjectMockupPreview({
    super.key,
    required this.kind,
    this.compact = true,
  });

  final ProjectKind kind;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: compact ? 156 : 260,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: AppColors.cardPreviewGradient,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Subtle pastel glow inside preview frame
          Positioned(
            top: -18,
            left: -18,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.softCyan.withValues(alpha: 0.35),
              ),
            ),
          ),
          // Tilted phone screen
          Transform.rotate(
            angle: -0.06,
            child: Container(
              width: compact ? 168 : 228,
              height: compact ? 132 : 225,
              margin: const EdgeInsets.only(top: 12),
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF94A3B8), width: 1.2),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF101828).withValues(alpha: 0.16),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: MediaQuery.withNoTextScaling(
                  child: _buildScreenContent(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScreenContent() {
    switch (kind) {
      case ProjectKind.audioCutter:
        return const _AudioCutterScreen();
      case ProjectKind.videoCutter:
        return const _VideoCutterScreen();
      case ProjectKind.voiceCalculator:
        return const _VoiceCalculatorScreen();
      case ProjectKind.specialReminder:
        return const _SpecialReminderScreen();
    }
  }
}

class _AudioCutterScreen extends StatelessWidget {
  const _AudioCutterScreen();

  @override
  Widget build(BuildContext context) {
    const bars = [
      0.35, 0.55, 0.85, 0.45, 0.95, 0.72, 0.40, 0.88, 0.65, 0.92, 0.50, 0.76,
      0.38, 0.62,
    ];
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1E3A8A), Color(0xFF0F172A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Audio Cutter',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(width: 4),
              Text(
                '00:14-00:42',
                style: TextStyle(
                  color: AppColors.softCyan,
                  fontSize: 7.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const Spacer(),
          // Waveform bars
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.skyBlue.withValues(alpha: 0.4),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: List.generate(bars.length, (i) {
                final selected = i >= 3 && i <= 10;
                return Container(
                  width: 4,
                  height: 32 * bars[i],
                  decoration: BoxDecoration(
                    color: selected
                        ? AppColors.skyBlue
                        : Colors.white.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(99),
                  ),
                );
              }),
            ),
          ),
          const Spacer(),
          Center(
            child: Container(
              width: 26,
              height: 26,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.primaryCtaGradient,
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VideoCutterScreen extends StatelessWidget {
  const _VideoCutterScreen();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0F172A),
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          // Video frame preview
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF0EA5E9),
                    Color(0xFF38BDF8),
                    Color(0xFF2DD4BF),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    bottom: 6,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        '1080p • 00:28',
                        style: TextStyle(color: Colors.white, fontSize: 7),
                      ),
                    ),
                  ),
                  Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.play_arrow_rounded,
                      color: AppColors.skyBlue,
                      size: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 7),
          // Timeline trim bar
          Container(
            height: 20,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                Container(width: 4, height: 14, color: AppColors.cyanAccent),
                Expanded(
                  child: Container(
                    height: 10,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      color: AppColors.skyBlue.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
                Container(width: 4, height: 14, color: AppColors.cyanAccent),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VoiceCalculatorScreen extends StatelessWidget {
  const _VoiceCalculatorScreen();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF312E81)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '256 × 8 =',
                style: TextStyle(
                  color: AppColors.softCyan,
                  fontSize: 9,
                  fontWeight: FontWeight.w500,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 2),
              Text(
                '2048',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  height: 1.1,
                ),
              ),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [AppColors.skyBlue, AppColors.lavenderAccent],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.skyBlue.withValues(alpha: 0.45),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.mic_rounded,
                  color: Colors.white,
                  size: 17,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Tap & Speak',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 7.5,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SpecialReminderScreen extends StatelessWidget {
  const _SpecialReminderScreen();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.mainBackground,
      padding: const EdgeInsets.all(9),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'My Reminders',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.primaryText,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
              ),
              SizedBox(width: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.wb_sunny_rounded, size: 10, color: Color(0xFFF59E0B)),
                  SizedBox(width: 2),
                  Text(
                    '26°C',
                    style: TextStyle(
                      fontSize: 7.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.secondaryText,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ],
          ),
          _MiniReminderTile(
            dotColor: AppColors.skyBlue,
            text: 'Client Demo • 10 AM',
          ),
          _MiniReminderTile(
            dotColor: AppColors.mintAccent,
            text: 'Anniversary Date',
          ),
          _MiniReminderTile(
            dotColor: AppColors.lavenderAccent,
            text: 'Daily Checklist (3/4)',
          ),
        ],
      ),
    );
  }
}

class _MiniReminderTile extends StatelessWidget {
  const _MiniReminderTile({required this.dotColor, required this.text});

  final Color dotColor;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.whiteSurface,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 7.5,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
