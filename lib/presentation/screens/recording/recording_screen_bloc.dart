import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../bloc/recording/recording_bloc.dart';
import '../../bloc/recording/recording_event.dart';
import '../../bloc/recording/recording_state.dart';
import '../../widgets/waveform/waveform_widget.dart';

class RecordingScreenBloc extends StatelessWidget {
  const RecordingScreenBloc({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<RecordingBloc>()
        ..add(const SpeechInitialized())
        ..add(const RecordingStarted()),
      child: const _RecordingScreenView(),
    );
  }
}

class _RecordingScreenView extends StatelessWidget {
  const _RecordingScreenView();

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$hours:$minutes:$seconds';
  }

  void _stopRecording(BuildContext context) {
    context.read<RecordingBloc>().add(const SpeechStopped());
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceDark,
        title: const Text(
          'Stop Recording?',
          style: TextStyle(color: AppColors.white),
        ),
        content: const Text(
          'This will save your recording and return to the home screen.',
          style: TextStyle(color: AppColors.textSecondaryDark),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<RecordingBloc>().add(const SpeechStarted());
            },
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<RecordingBloc>().add(const RecordingStopped());
              context.pop();
            },
            child: const Text('Stop'),
          ),
        ],
      ),
    );
  }

  void _addBookmark(BuildContext context) {
    context.read<RecordingBloc>().add(const RecordingBookmarkAdded());
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Bookmark added'),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  void _togglePause(BuildContext context, bool isPaused) {
    if (isPaused) {
      context.read<RecordingBloc>().add(const RecordingResumed());
      context.read<RecordingBloc>().add(const SpeechStarted());
    } else {
      context.read<RecordingBloc>().add(const RecordingPaused());
      context.read<RecordingBloc>().add(const SpeechStopped());
    }
  }

  void _toggleListening(BuildContext context, bool isListening) {
    if (isListening) {
      context.read<RecordingBloc>().add(const SpeechStopped());
    } else {
      context.read<RecordingBloc>().add(const SpeechStarted());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RecordingBloc, RecordingState>(
      listenWhen: (previous, current) =>
          previous.speechStatus != current.speechStatus &&
          current.speechStatus == SpeechStatus.ready,
      listener: (context, state) {
        // Auto-start listening when speech is ready
        if (state.speechStatus == SpeechStatus.ready && state.isSpeechAvailable) {
          context.read<RecordingBloc>().add(const SpeechStarted());
        }
      },
      builder: (context, state) {
        final isListening = state.isSpeechListening;

        return Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.5,
                colors: [
                  AppColors.backgroundDark,
                  AppColors.backgroundDark,
                ],
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: MediaQuery.of(context).size.height * 0.33,
                  left: MediaQuery.of(context).size.width * 0.5 - 150,
                  child: Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          AppColors.primary.withValues(alpha: 0.2),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                SafeArea(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              onPressed: () => context.pop(),
                              icon: const Icon(
                                Icons.close,
                                color: AppColors.white,
                              ),
                            ),
                            Column(
                              children: [
                                Text(
                                  'Session #42',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.white.withValues(alpha: 0.9),
                                    letterSpacing: 1,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isListening
                                            ? AppColors.emerald
                                            : AppColors.orange,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      isListening ? 'AI Listening' : 'AI Standby',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500,
                                        color: isListening
                                            ? AppColors.emerald
                                            : AppColors.orange,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            GestureDetector(
                              onTap: () => _toggleListening(context, isListening),
                              child: Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isListening
                                      ? AppColors.emerald.withValues(alpha: 0.2)
                                      : AppColors.white.withValues(alpha: 0.1),
                                  border: Border.all(
                                    color: isListening
                                        ? AppColors.emerald
                                        : AppColors.white.withValues(alpha: 0.3),
                                    width: 2,
                                  ),
                                ),
                                child: Icon(
                                  isListening ? Icons.mic : Icons.mic_off,
                                  color: isListening
                                      ? AppColors.emerald
                                      : AppColors.white,
                                  size: 22,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              children: [
                                Text(
                                  _formatDuration(state.duration),
                                  style: const TextStyle(
                                    fontSize: 56,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.white,
                                    letterSpacing: -1,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(
                                      color: AppColors.primary.withValues(alpha: 0.2),
                                      width: 1,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (!state.isPaused) ...[
                                        Container(
                                          width: 8,
                                          height: 8,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: AppColors.red,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                      ],
                                      Text(
                                        state.isPaused ? 'PAUSED' : 'RECORDING',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: state.isPaused
                                              ? AppColors.orange
                                              : AppColors.primary,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 1,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 48),
                            SizedBox(
                              height: 192,
                              child: WaveformWidget(
                                isAnimating: state.isRecording && !state.isPaused,
                                barCount: 28,
                                maxHeight: 160,
                              ),
                            ),
                            const SizedBox(height: 32),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 32.0),
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                constraints: const BoxConstraints(
                                  minHeight: 80,
                                  maxHeight: 150,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.white.withValues(alpha: 0.05),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: AppColors.white.withValues(alpha: 0.1),
                                    width: 1,
                                  ),
                                ),
                                child: SingleChildScrollView(
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Text.rich(
                                          TextSpan(
                                            children: [
                                              if (state.transcription.isNotEmpty ||
                                                  state.liveTranscription.isNotEmpty)
                                                const TextSpan(text: '"'),
                                              TextSpan(
                                                text: state.transcription,
                                                style: const TextStyle(
                                                  color: AppColors.white,
                                                ),
                                              ),
                                              if (state.transcription.isNotEmpty &&
                                                  state.liveTranscription.isNotEmpty)
                                                const TextSpan(text: ' '),
                                              TextSpan(
                                                text: state.liveTranscription,
                                                style: const TextStyle(
                                                  color: AppColors.cyan,
                                                  fontStyle: FontStyle.italic,
                                                ),
                                              ),
                                              if (state.transcription.isEmpty &&
                                                  state.liveTranscription.isEmpty)
                                                TextSpan(
                                                  text: isListening
                                                      ? 'Listening... Start speaking'
                                                      : 'Tap mic button to start',
                                                  style: TextStyle(
                                                    color: AppColors.textSecondaryDark
                                                        .withValues(alpha: 0.5),
                                                  ),
                                                ),
                                            ],
                                          ),
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      if (state.liveTranscription.isNotEmpty) ...[
                                        const SizedBox(width: 4),
                                        const _BlinkingCursor(),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildControlButton(
                              icon: Icons.bookmark_border,
                              label: 'Mark',
                              onPressed: () => _addBookmark(context),
                            ),
                            GestureDetector(
                              onTap: () => _stopRecording(context),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 80,
                                    height: 80,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      color: AppColors.primary,
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.primary.withValues(alpha: 0.3),
                                          blurRadius: 20,
                                          spreadRadius: 4,
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: Container(
                                        width: 32,
                                        height: 32,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(6),
                                          color: AppColors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'STOP',
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.textSecondaryDark,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            _buildControlButton(
                              icon: state.isPaused ? Icons.play_arrow : Icons.pause,
                              label: state.isPaused ? 'Resume' : 'Pause',
                              onPressed: () => _togglePause(context, state.isPaused),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white.withValues(alpha: 0.1),
            ),
            child: Icon(
              icon,
              color: AppColors.white,
              size: 28,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 10,
              color: AppColors.textSecondaryDark,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _BlinkingCursor extends StatefulWidget {
  const _BlinkingCursor();

  @override
  State<_BlinkingCursor> createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<_BlinkingCursor>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _controller.value,
          child: Container(
            width: 2,
            height: 16,
            color: AppColors.primary,
          ),
        );
      },
    );
  }
}
