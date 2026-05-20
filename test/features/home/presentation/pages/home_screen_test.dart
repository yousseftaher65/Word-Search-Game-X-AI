import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:word_search_game_with_ai/core/utils/app_strings.dart';
import 'package:word_search_game_with_ai/features/home/presentation/pages/home_screen.dart';

void main() {
  testWidgets('renders headline and forwards topic generation', (
    WidgetTester tester,
  ) async {
    String? submittedTopic;

    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          onGeneratePuzzle: (String topic) => submittedTopic = topic,
        ),
      ),
    );

    expect(find.byType(RichText), findsWidgets);
    expect(find.text(AppStrings.homeGenerateButton), findsOneWidget);

    await tester.enterText(
      find.byType(TextField),
      AppStrings.homeTopicQuantumPhysics,
    );
    await tester.ensureVisible(find.text(AppStrings.homeGenerateButton));
    await tester.tap(find.text(AppStrings.homeGenerateButton));
    await tester.pump();

    expect(submittedTopic, AppStrings.homeTopicQuantumPhysics);
  });
}
