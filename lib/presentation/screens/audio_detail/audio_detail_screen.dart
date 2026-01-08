import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/audio_file.dart';
import '../../bloc/audio_detail/audio_detail_bloc.dart';
import '../../bloc/audio_detail/audio_detail_event.dart';
import '../../bloc/audio_detail/audio_detail_state.dart';

class AudioDetailScreen extends StatelessWidget {
  final AudioFile? audioFile;

  const AudioDetailScreen({super.key, this.audioFile});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final bloc = getIt<AudioDetailBloc>();
        if (audioFile != null) {
          bloc.add(AudioDetailLoaded(audioFile!));
        }
        return bloc;
      },
      child: const _AudioDetailView(),
    );
  }
}

class _AudioDetailView extends StatefulWidget {
  const _AudioDetailView();

  @override
  State<_AudioDetailView> createState() => _AudioDetailViewState();
}

class _AudioDetailViewState extends State<_AudioDetailView> {
  late TextEditingController _titleController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AudioDetailBloc, AudioDetailState>(
      listener: (context, state) {
        if (state.isLoaded && _titleController.text.isEmpty) {
          _titleController.text = state.displayTitle;
        }
        if (state.isSaved) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Changes saved'),
              backgroundColor: AppColors.emerald,
            ),
          );
          setState(() {
            _isEditing = false;
          });
        }
        if (state.hasError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.error ?? 'An error occurred'),
              backgroundColor: AppColors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        if (state.isLoading || state.audioFile == null) {
          return Scaffold(
            backgroundColor: AppColors.backgroundDark,
            body: const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }

        final audioFile = state.audioFile!;

        return Scaffold(
          backgroundColor: AppColors.backgroundDark,
          body: Stack(
            children: [
              // Top ambient glow
              Positioned(
                top: -100,
                left: 0,
                right: 0,
                child: Container(
                  height: 400,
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
                    // Header
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () => context.pop(),
                            icon: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.white.withValues(alpha: 0.1),
                              ),
                              child: const Icon(
                                Icons.arrow_back_ios_new,
                                color: AppColors.white,
                                size: 16,
                              ),
                            ),
                          ),
                          const Text(
                            'DETAILS',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondaryDark,
                              letterSpacing: 1.5,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                _isEditing = !_isEditing;
                              });
                            },
                            icon: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _isEditing
                                    ? AppColors.primary.withValues(alpha: 0.2)
                                    : AppColors.white.withValues(alpha: 0.1),
                              ),
                              child: Icon(
                                _isEditing ? Icons.close : Icons.edit,
                                color: _isEditing ? AppColors.primary : AppColors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Content
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          children: [
                            const SizedBox(height: 8),

                            // Badges
                            Wrap(
                              alignment: WrapAlignment.center,
                              spacing: 8,
                              children: [
                                if (audioFile.isProcessed)
                                  _buildBadge(
                                    icon: Icons.auto_awesome,
                                    label: 'AI PROCESSED',
                                    color: AppColors.primary,
                                  ),
                                _buildBadge(
                                  icon: Icons.input,
                                  label: 'IMPORTED AUDIO',
                                  color: AppColors.textSecondaryDark,
                                ),
                              ],
                            ),

                            const SizedBox(height: 16),

                            // Title (editable)
                            if (_isEditing)
                              TextField(
                                controller: _titleController,
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.white,
                                  height: 1.2,
                                ),
                                textAlign: TextAlign.center,
                                decoration: InputDecoration(
                                  hintText: 'Enter title',
                                  hintStyle: TextStyle(
                                    color: AppColors.white.withValues(alpha: 0.3),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: AppColors.primary.withValues(alpha: 0.3),
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: AppColors.white.withValues(alpha: 0.1),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  filled: true,
                                  fillColor: AppColors.surfaceDark,
                                ),
                                onChanged: (value) {
                                  context.read<AudioDetailBloc>().add(
                                        AudioDetailTitleChanged(value),
                                      );
                                },
                              )
                            else
                              Text(
                                state.displayTitle,
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.white,
                                  height: 1.2,
                                ),
                                textAlign: TextAlign.center,
                              ),

                            const SizedBox(height: 8),

                            // Original file info
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.folder_open,
                                  size: 14,
                                  color: AppColors.textSecondaryDark,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'Original file: ${audioFile.name}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondaryDark,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 32),

                            // Waveform with progress
                            Container(
                              height: 128,
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: List.generate(20, (index) {
                                  final heights = [32.0, 48.0, 24.0, 40.0, 64.0, 32.0, 80.0, 48.0, 16.0, 56.0, 40.0, 96.0, 32.0, 20.0, 48.0, 80.0, 56.0, 24.0, 36.0, 48.0];
                                  final progress = audioFile.duration.inMilliseconds > 0
                                      ? state.currentPosition.inMilliseconds / audioFile.duration.inMilliseconds
                                      : 0.0;
                                  final isActive = index < (20 * progress);
                                  return Container(
                                    width: 6,
                                    height: heights[index],
                                    margin: const EdgeInsets.symmetric(horizontal: 2),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(999),
                                      color: isActive
                                          ? AppColors.primary
                                          : AppColors.white.withValues(alpha: 0.2),
                                      boxShadow: isActive && index == ((20 * progress).floor() - 1)
                                          ? [
                                              BoxShadow(
                                                color: AppColors.primary.withValues(alpha: 0.5),
                                                blurRadius: 10,
                                              ),
                                            ]
                                          : null,
                                    ),
                                  );
                                }),
                              ),
                            ),

                            const SizedBox(height: 16),

                            // Time indicators
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _formatDuration(state.currentPosition),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.textSecondaryDark,
                                    ),
                                  ),
                                  Text(
                                    _formatDuration(audioFile.duration),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.textSecondaryDark,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 32),

                            // Playback controls
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    final newPosition = state.currentPosition - const Duration(seconds: 10);
                                    context.read<AudioDetailBloc>().add(
                                          AudioDetailSeekTo(
                                            newPosition.isNegative ? Duration.zero : newPosition,
                                          ),
                                        );
                                  },
                                  icon: const Icon(
                                    Icons.replay_10,
                                    size: 32,
                                    color: AppColors.textSecondaryDark,
                                  ),
                                ),
                                const SizedBox(width: 32),
                                GestureDetector(
                                  onTap: () {
                                    context.read<AudioDetailBloc>().add(
                                          const AudioDetailPlayToggled(),
                                        );
                                  },
                                  child: Container(
                                    width: 80,
                                    height: 80,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: const LinearGradient(
                                        colors: [AppColors.primary, Color(0xFF6C40F7)],
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.primary.withValues(alpha: 0.4),
                                          blurRadius: 20,
                                          spreadRadius: 4,
                                        ),
                                      ],
                                    ),
                                    child: Icon(
                                      state.isPlaying ? Icons.pause : Icons.play_arrow,
                                      size: 40,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 32),
                                IconButton(
                                  onPressed: () {
                                    final newPosition = state.currentPosition + const Duration(seconds: 10);
                                    context.read<AudioDetailBloc>().add(
                                          AudioDetailSeekTo(
                                            newPosition > audioFile.duration ? audioFile.duration : newPosition,
                                          ),
                                        );
                                  },
                                  icon: const Icon(
                                    Icons.forward_10,
                                    size: 32,
                                    color: AppColors.textSecondaryDark,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 32),

                            // Metadata chips
                            Wrap(
                              alignment: WrapAlignment.center,
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                _buildMetadataChip(
                                  Icons.calendar_today,
                                  DateFormat('MMM d, yyyy').format(audioFile.importedAt),
                                ),
                                _buildMetadataChip(Icons.timer, audioFile.formattedDuration),
                                _buildMetadataChip(Icons.audio_file, audioFile.extension),
                                _buildMetadataChip(Icons.storage, audioFile.formattedSize),
                              ],
                            ),

                            const SizedBox(height: 24),

                            // Save button (when editing)
                            if (_isEditing)
                              SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: state.isSaving
                                      ? null
                                      : () {
                                          context.read<AudioDetailBloc>().add(
                                                const AudioDetailSaved(),
                                              );
                                        },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.emerald,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: state.isSaving
                                      ? const SizedBox(
                                          width: 24,
                                          height: 24,
                                          child: CircularProgressIndicator(
                                            color: AppColors.white,
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : const Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.save, size: 20),
                                            SizedBox(width: 8),
                                            Text(
                                              'Save Changes',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                ),
                              )
                            else ...[
                              // Action buttons
                              Column(
                                children: [
                                  // AI Analyze button
                                  Container(
                                    width: double.infinity,
                                    height: 80,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      gradient: const LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [AppColors.primary, Color(0xFF6C40F7)],
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.primary.withValues(alpha: 0.3),
                                          blurRadius: 20,
                                        ),
                                      ],
                                    ),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        onTap: () {
                                          // TODO: Implement AI analysis
                                        },
                                        borderRadius: BorderRadius.circular(16),
                                        child: Padding(
                                          padding: const EdgeInsets.all(20),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              const Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Analyze with AI',
                                                    style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight: FontWeight.bold,
                                                      color: AppColors.white,
                                                    ),
                                                  ),
                                                  SizedBox(height: 4),
                                                  Text(
                                                    'Generate summary & key points',
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.white70,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Container(
                                                width: 40,
                                                height: 40,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: AppColors.white.withValues(alpha: 0.2),
                                                ),
                                                child: const Icon(
                                                  Icons.auto_awesome,
                                                  color: AppColors.white,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 16),

                                  // Secondary action buttons
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _buildSecondaryButton(
                                          icon: Icons.description,
                                          title: 'Transcript',
                                          subtitle: 'Read full text',
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: _buildSecondaryButton(
                                          icon: Icons.ios_share,
                                          title: 'Share',
                                          subtitle: 'Export audio',
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],

                            const SizedBox(height: 32),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBadge({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: color.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: color,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetadataChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.white.withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.textSecondaryDark),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecondaryButton({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.white.withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white.withValues(alpha: 0.05),
            ),
            child: Icon(icon, color: AppColors.white),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondaryDark,
            ),
          ),
        ],
      ),
    );
  }
}
