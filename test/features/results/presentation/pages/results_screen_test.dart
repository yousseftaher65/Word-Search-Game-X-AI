import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:word_search_game_with_ai/core/utils/app_strings.dart';
import 'package:word_search_game_with_ai/features/results/domain/results_route_args.dart';
import 'package:word_search_game_with_ai/features/results/presentation/pages/results_screen.dart';

void main() {
  testWidgets('renders result summary and play again action', (
    WidgetTester tester,
  ) async {
    bool tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: ResultsScreen(
          args: const ResultsRouteArgs(
            topic: 'Software Development',
            category: 'Software Development',
            foundWords: <String>['DART', 'CODE'],
            elapsedSeconds: 90,
          ),
          onPlayAgain: () => tapped = true,
          onNewQuest: () {},
          onPrefetch: () {},
        ),
      ),
    );

    expect(find.text(AppStrings.resultVictoryBadge), findsOneWidget);
    expect(find.text(AppStrings.resultPlayAgain), findsOneWidget);

    await tester.ensureVisible(find.text(AppStrings.resultPlayAgain));
    await tester.tap(find.text(AppStrings.resultPlayAgain));
    await tester.pump();

    expect(tapped, isTrue);
  });
}
