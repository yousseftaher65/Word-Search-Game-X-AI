import 'package:flutter/material.dart';
import 'package:word_search_game_with_ai/core/widgets/background_glow_effect.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_responsive.dart';
import '../../../../core/utils/app_spacing.dart';
import '../../../../core/utils/app_strings.dart';
import '../../../../core/utils/app_text_styles.dart';
import '../../../../core/utils/assets.gen.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/widgets/points_chip.dart';
import '../widgets/topic_input_field.dart';
import '../widgets/trending_topic_chip.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({required this.onGeneratePuzzle, super.key});

  final ValueChanged<String> onGeneratePuzzle;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const List<String> _topics = <String>[
    AppStrings.homeTopicAncientCivilizations,
    AppStrings.homeTopicCyberpunkCities,
    AppStrings.homeTopicDeepSeaMysteries,
    AppStrings.homeTopicQuantumPhysics,
    AppStrings.homeTopicRetroArcadeLegends,
    AppStrings.homeTopicMythicCreatures,
  ];

  final TextEditingController _controller = TextEditingController();
  String _selectedTopic = _topics.first;

  @override
  void initState() {
    super.initState();
    _controller.text = _selectedTopic;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final EdgeInsets pagePadding = AppResponsive.pagePadding(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          top: false,
          bottom: false,
          child: Stack(
            children: [
              const BackgroundGlowEffect(),
              Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: pagePadding.copyWith(bottom: 128),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: AppResponsive.spacing(
                              context,
                              AppSpacing.xl,
                            ),
                          ),
                          const _HomeHeader(),
                          SizedBox(
                            height: AppResponsive.spacing(
                              context,
                              AppSpacing.xxxl,
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              style: AppTextStyles.displayLg,
                              children: const [
                                TextSpan(text: "What's your\n"),
                                TextSpan(
                                  text: 'Quest?',
                                  style: TextStyle(color: AppColors.primary),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: AppResponsive.spacing(
                              context,
                              AppSpacing.lg,
                            ),
                          ),
                          Text(
                            AppStrings.homeSubtitle,
                            style: AppTextStyles.titleMd.copyWith(
                              fontSize: 18,
                              height: 1.65,
                              color: const Color(0xFFBACBBB),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(
                            height: AppResponsive.spacing(
                              context,
                              AppSpacing.xxl,
                            ),
                          ),
                          TopicInputField(
                            controller: _controller,
                            onChanged: (String value) => _selectedTopic = value,
                          ),
                          SizedBox(
                            height: AppResponsive.spacing(
                              context,
                              AppSpacing.xl,
                            ),
                          ),
                          Text(
                            AppStrings.homeTrendingTitle.toUpperCase(),
                            style: AppTextStyles.labelMd.copyWith(
                              letterSpacing: 1.2,
                              color: const Color(0xFF859586),
                            ),
                          ),
                          SizedBox(
                            height: AppResponsive.spacing(
                              context,
                              AppSpacing.md,
                            ),
                          ),
                          Wrap(
                            spacing: AppSpacing.sm,
                            runSpacing: AppSpacing.sm,
                            children: _topics.map((String topic) {
                              return TrendingTopicChip(
                                label: topic,
                                isSelected: topic == _selectedTopic,
                                onTap: () => setState(() {
                                  _selectedTopic = topic;
                                  _controller.text = topic;
                                }),
                              );
                            }).toList(),
                          ),
                          SizedBox(
                            height: AppResponsive.spacing(
                              context,
                              AppSpacing.xxxl,
                            ),
                          ),
                          GradientButton(
                            label: AppStrings.homeGenerateButton,
                            subtitle: AppStrings.homeEnergyLabel,
                            onPressed: () => widget.onGeneratePuzzle(
                              _controller.text.trim(),
                            ),
                          ),
                        ],
                      ),
                    ),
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

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Assets.images.icons.gridView.svg(
              width: 18,
              height: 18,
              colorFilter: const ColorFilter.mode(
                AppColors.primaryContainer,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              AppStrings.homeBrand,
              style: AppTextStyles.headlineMd.copyWith(
                fontSize: 28,
                color: AppColors.primaryContainer,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        PointsChip(),
      ],
    );
  }
}
