import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../models/project_model.dart';
import '../../theme/app_colors.dart';
import '../common/gradient_button.dart';

/// Interactive "Watch Demo" modal allowing prospective clients to test a
/// live simulated interaction for each featured project.
class ProjectDemoDialog extends StatefulWidget {
  const ProjectDemoDialog({super.key, required this.project});

  final ProjectItem project;

  static Future<void> show(BuildContext context, ProjectItem project) {
    return showDialog<void>(
      context: context,
      builder: (_) => ProjectDemoDialog(project: project),
    );
  }

  @override
  State<ProjectDemoDialog> createState() => _ProjectDemoDialogState();
}

class _ProjectDemoDialogState extends State<ProjectDemoDialog> {
  VideoPlayerController? _videoController;
  bool _videoInitialized = false;
  bool _videoError = false;
  bool _isMuted = false;

  // Interactive state per project type (fallback when no video asset is set)
  RangeValues _audioRange = const RangeValues(0.18, 0.72);
  double _videoPosition = 0.35;
  int _voicePresetIndex = 0;
  final List<bool> _checklistDone = [true, false, false];

  @override
  void initState() {
    super.initState();
    final asset = widget.project.demoVideoAsset;
    if (asset != null) {
      _initVideo(asset);
    }
  }

  Future<void> _initVideo(String asset) async {
    final controller = VideoPlayerController.asset(asset);
    _videoController = controller;
    controller.addListener(_onVideoTick);
    try {
      await controller.initialize();
      await controller.setLooping(true);
      await controller.play();
      if (!mounted) return;
      setState(() {
        _videoInitialized = true;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _videoError = true;
      });
    }
  }

  void _onVideoTick() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _videoController?.removeListener(_onVideoTick);
    _videoController?.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    final controller = _videoController;
    if (controller == null || !_videoInitialized) return;
    if (controller.value.isPlaying) {
      controller.pause();
    } else {
      controller.play();
    }
  }

  void _toggleMute() {
    final controller = _videoController;
    if (controller == null || !_videoInitialized) return;
    final nextMuted = !_isMuted;
    controller.setVolume(nextMuted ? 0.0 : 1.0);
    setState(() => _isMuted = nextMuted);
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  static const _voicePresets = [
    ('“Multiply 256 by 8”', '256 × 8', '2048'),
    ('“What is 15% of 4800?”', '4800 × 0.15', '720'),
    ('“1250 plus 375 minus 80”', '1250 + 375 − 80', '1545'),
  ];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 540),
        padding: const EdgeInsets.all(26),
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
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: widget.project.tintBackground,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            widget.project.demoVideoAsset != null
                                ? 'App Demo Video'
                                : 'Interactive Demo',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: widget.project.accentColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Text(
                            widget.project.title,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                    color: AppColors.secondaryText,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (widget.project.demoVideoAsset != null && !_videoError)
                _buildVideoPlayer(context)
              else
                _buildInteractiveCanvas(),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GradientButton(
                    label: 'Done',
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

  Widget _buildVideoPlayer(BuildContext context) {
    final controller = _videoController;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.56;

    if (controller == null || !_videoInitialized) {
      return Container(
        height: 280,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF0F172A),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(color: widget.project.accentColor),
              const SizedBox(height: 12),
              const Text(
                'Loading demo video...',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final value = controller.value;
    final aspect = value.aspectRatio > 0 ? value.aspectRatio : 9 / 16;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: GestureDetector(
                onTap: _togglePlayPause,
                child: AspectRatio(
                  aspectRatio: aspect,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      VideoPlayer(controller),
                      if (!value.isPlaying)
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.55),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.play_arrow_rounded,
                            color: Colors.white,
                            size: 34,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              IconButton(
                onPressed: _togglePlayPause,
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  value.isPlaying
                      ? Icons.pause_rounded
                      : Icons.play_arrow_rounded,
                  color: Colors.white,
                ),
              ),
              Expanded(
                child: VideoProgressIndicator(
                  controller,
                  allowScrubbing: true,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  colors: VideoProgressColors(
                    playedColor: widget.project.accentColor,
                    bufferedColor: Colors.white24,
                    backgroundColor: Colors.white12,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${_formatDuration(value.position)} / ${_formatDuration(value.duration)}',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 11.5,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
              IconButton(
                onPressed: _toggleMute,
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  _isMuted
                      ? Icons.volume_off_rounded
                      : Icons.volume_up_rounded,
                  color: Colors.white70,
                  size: 20,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInteractiveCanvas() {
    switch (widget.project.kind) {
      case ProjectKind.audioCutter:
        final startSec = (_audioRange.start * 60).round();
        final endSec = (_audioRange.end * 60).round();
        return Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.mainBackground,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Drag handles to trim audio segment',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryText,
                    ),
                  ),
                  Text(
                    '00:${startSec.toString().padLeft(2, '0')} – 00:${endSec.toString().padLeft(2, '0')}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.skyBlue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 54,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: List.generate(28, (i) {
                    final pos = i / 27;
                    final inRange =
                        pos >= _audioRange.start && pos <= _audioRange.end;
                    final h = 16.0 + ((i * 17) % 34);
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: 6,
                      height: h,
                      decoration: BoxDecoration(
                        color: inRange
                            ? AppColors.skyBlue
                            : AppColors.border,
                        borderRadius: BorderRadius.circular(99),
                      ),
                    );
                  }),
                ),
              ),
              RangeSlider(
                values: _audioRange,
                activeColor: AppColors.skyBlue,
                inactiveColor: AppColors.iceBlue,
                onChanged: (values) => setState(() => _audioRange = values),
              ),
            ],
          ),
        );

      case ProjectKind.videoCutter:
        final sec = (_videoPosition * 45).round();
        return Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.mainBackground,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              Container(
                height: 140,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    colors: [
                      AppColors.skyBlue,
                      AppColors.cyanAccent,
                      AppColors.tealAccent,
                    ],
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.movie_filter_rounded,
                        size: 38,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Frame Preview • 00:${sec.toString().padLeft(2, '0')} / 00:45',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Slider(
                value: _videoPosition,
                activeColor: AppColors.cyanAccent,
                inactiveColor: AppColors.iceBlue,
                onChanged: (v) => setState(() => _videoPosition = v),
              ),
            ],
          ),
        );

      case ProjectKind.voiceCalculator:
        final preset = _voicePresets[_voicePresetIndex];
        return Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.mainBackground,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.whiteSurface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.mic_rounded,
                          size: 16,
                          color: AppColors.lavenderAccent,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          preset.$1,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.secondaryText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      preset.$2,
                      style: const TextStyle(
                        fontSize: 15,
                        color: AppColors.secondaryText,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '= ${preset.$3}',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(_voicePresets.length, (i) {
                  final selected = i == _voicePresetIndex;
                  return ChoiceChip(
                    label: Text('Voice Sample ${i + 1}'),
                    selected: selected,
                    selectedColor: AppColors.lavenderGlow,
                    onSelected: (_) => setState(() => _voicePresetIndex = i),
                  );
                }),
              ),
            ],
          ),
        );

      case ProjectKind.specialReminder:
        const items = [
          'Project Milestone Review • 10:00 AM',
          'Prepare Flutter Release Notes',
          'Check Weekend Weather Forecast',
        ];
        return Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.mainBackground,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Material(
            type: MaterialType.transparency,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.softMint,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.wb_sunny_rounded,
                        size: 16,
                        color: Color(0xFFD97706),
                      ),
                      SizedBox(width: 8),
                      Text(
                        '26°C Sunny • Top Tech News Ready',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryText,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                ...List.generate(items.length, (i) {
                  return CheckboxListTile(
                    value: _checklistDone[i],
                    activeColor: AppColors.mintAccent,
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      items[i],
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        decoration: _checklistDone[i]
                            ? TextDecoration.lineThrough
                            : null,
                        color: _checklistDone[i]
                            ? AppColors.mutedText
                            : AppColors.primaryText,
                      ),
                    ),
                    onChanged: (val) =>
                        setState(() => _checklistDone[i] = val ?? false),
                  );
                }),
              ],
            ),
          ),
        );
    }
  }
}
