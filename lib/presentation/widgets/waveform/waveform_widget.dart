import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class WaveformWidget extends StatefulWidget {
  final bool isAnimating;
  final int barCount;
  final double maxHeight;

  const WaveformWidget({
    super.key,
    this.isAnimating = false,
    this.barCount = 28,
    this.maxHeight = 160,
  });

  @override
  State<WaveformWidget> createState() => _WaveformWidgetState();
}

class _WaveformWidgetState extends State<WaveformWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );

    if (widget.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(WaveformWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isAnimating != oldWidget.isAnimating) {
      if (widget.isAnimating) {
        _controller.repeat();
      } else {
        _controller.stop();
      }
    }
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
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: List.generate(widget.barCount, (index) {
            final baseHeight = widget.isAnimating
                ? _random.nextDouble() * widget.maxHeight * 0.8 + widget.maxHeight * 0.2
                : _generateStaticHeight(index, widget.barCount);

            final isPrimary = index % 3 == 0;
            final hasGlow = isPrimary && baseHeight > widget.maxHeight * 0.5;

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 1.5),
              width: 4,
              height: baseHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                color: isPrimary
                    ? AppColors.primary
                    : AppColors.cyan.withValues(alpha: 0.6),
                boxShadow: hasGlow
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.6),
                          blurRadius: 15,
                          spreadRadius: 2,
                        ),
                      ]
                    : null,
              ),
            );
          }),
        );
      },
    );
  }

  double _generateStaticHeight(int index, int total) {
    // Create a wave pattern for static display
    final normalized = index / total;
    final wave = sin(normalized * pi * 2) * 0.5 + 0.5;
    return wave * widget.maxHeight * 0.6 + widget.maxHeight * 0.2;
  }
}
