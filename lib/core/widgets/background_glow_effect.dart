import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:word_search_game_with_ai/core/utils/app_colors.dart';
import 'package:word_search_game_with_ai/core/utils/app_responsive.dart';

class BackgroundGlowEffect extends StatelessWidget {
  const BackgroundGlowEffect({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: -60,
      top: -120,
      child: RepaintBoundary(
        child: ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: 150, sigmaY: 80),
          child: Container(
            width: AppResponsive.spacing(context, 156),
            height: AppResponsive.spacing(context, 346),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.15),
            ),
          ),
        ),
      ),
    );
  }
}
