/// Firebase AI generation settings for puzzle creation.
abstract final class AiConfig {
  static const String modelName = 'gemini-3.5-flash-lite';

  static const Duration requestTimeout = Duration(seconds: 30);
  static const int maxTransientAttempts = 2;

  static const int minWordCount = 4;
  static const int maxWordCount = 6;
  static const int minWordLength = 4;
  static const int maxWordLength = 12;

  static const int minGridSize = 6;
  static const int maxGridSize = 16;
  static const int gridPaddingBeyondLongest = 2;

  static const int defaultStartingEnergy = 1250;
  static const int placerMaxAttempts = 80;
  static const double intersectionProbability = 0.3;
  static const String arabicLetters = 'ابتثجحخدذرزسشصضطظعغفقكلمنهوي';
  static const String englishLetters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
}
