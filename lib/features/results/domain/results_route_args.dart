class ResultsRouteArgs {
  const ResultsRouteArgs({
    required this.topic,
    required this.category,
    required this.foundWords,
    required this.elapsedSeconds,
  });

  final String topic;
  final String category;
  final List<String> foundWords;
  final int elapsedSeconds;
}
