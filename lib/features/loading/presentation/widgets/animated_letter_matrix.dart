import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_text_styles.dart';

class AnimatedLetterMatrix extends StatefulWidget {
  const AnimatedLetterMatrix({super.key});

  @override
  State<AnimatedLetterMatrix> createState() => _AnimatedLetterMatrixState();
}

class _AnimatedLetterMatrixState extends State<AnimatedLetterMatrix> {
  static const String _letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  late List<String> _currentLetters;
  late Set<int> _highlightedIndices;
  Timer? _timer;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _currentLetters = List.generate(
      24,
      (_) => _letters[_random.nextInt(_letters.length)],
    );
    _highlightedIndices = {1, 4, 8, 12, 15, 21};
    _startAnimation();
  }

  void _startAnimation() {
    _timer = Timer.periodic(const Duration(milliseconds: 800), (timer) {
      if (!mounted) return;
      setState(() {
        // Change 2-3 random letters each tick for a dynamic "matrix" feel
        for (int i = 0; i < 3; i++) {
          final index = _random.nextInt(24);
          _currentLetters[index] = _letters[_random.nextInt(_letters.length)];
        }

        // Randomly shift one highlight
        final removeList = _highlightedIndices.toList();
        final toRemove = removeList[_random.nextInt(removeList.length)];
        _highlightedIndices.remove(toRemove);

        int toAdd;
        do {
          toAdd = _random.nextInt(24);
        } while (_highlightedIndices.contains(toAdd));
        _highlightedIndices.add(toAdd);
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 24,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 6,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1.0,
      ),
      itemBuilder: (context, index) {
        return _MatrixCell(
          index: index,
          letter: _currentLetters[index],
          isHighlighted: _highlightedIndices.contains(index),
        );
      },
    );
  }
}

class _MatrixCell extends StatelessWidget {
  const _MatrixCell({
    required this.index,
    required this.letter,
    required this.isHighlighted,
  });

  final int index;
  final String letter;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final double dimOpacity = switch (index % 5) {
      0 => 0.2,
      1 => 0.1,
      2 => 0.4,
      3 => 0.3,
      _ => 0.6,
    };

    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: isHighlighted
            ? AppColors.primary
            : AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(8),
        boxShadow: isHighlighted
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      alignment: Alignment.center,
      child: Text(
        letter,
        style:
            (isHighlighted
                    ? AppTextStyles.gridLetter.copyWith(
                        color: AppColors.onPrimary,
                      )
                    : AppTextStyles.gridLetter.copyWith(
                        color: AppColors.onSurfaceVariant.withValues(
                          alpha: dimOpacity,
                        ),
                      ))
                .copyWith(fontSize: 20),
      ),
    );
  }
}
