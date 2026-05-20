import '../../domain/entities/clue_entity.dart';
import '../../domain/entities/game_session_entity.dart';

class MockGameDataSource {
  const MockGameDataSource();

  GameSessionEntity buildSession({required String topic}) {
    return GameSessionEntity(
      topic: topic,
      category: _softwareDevCategory,
      gridSize: 7,
      gridLetters: _softwareDevLetters,
      clues: _softwareDevClues,
      startingEnergy: 1250,
    );
  }
}

const String _softwareDevCategory = 'Software Development';

const List<String> _softwareDevLetters = [
  'F',
  'L',
  'U',
  'T',
  'T',
  'E',
  'R',
  'W',
  'Q',
  'M',
  'N',
  'B',
  'V',
  'C',
  'P',
  'O',
  'C',
  'O',
  'D',
  'E',
  'Z',
  'D',
  'L',
  'K',
  'O',
  'H',
  'G',
  'F',
  'A',
  'S',
  'D',
  'I',
  'D',
  'Y',
  'T',
  'R',
  'E',
  'W',
  'Q',
  'A',
  'E',
  'D',
  'T',
  'Z',
  'G',
  'A',
  'M',
  'E',
  'K',
];

const List<ClueEntity> _softwareDevClues = [
  ClueEntity(
    word: 'FLUTTER',
    description:
        'Google\'s open-source UI toolkit for building natively compiled applications.',
    letterCount: 7,
    difficulty: 1,
  ),
  ClueEntity(
    word: 'DART',
    description:
        'A client-optimized programming language for fast apps on any platform.',
    letterCount: 4,
    difficulty: 1,
  ),
  ClueEntity(
    word: 'CODE',
    description:
        'Instructions written in a programming language for a computer to execute.',
    letterCount: 4,
    difficulty: 1,
  ),
  ClueEntity(
    word: 'GAME',
    description:
        'A structured form of play, usually for entertainment or challenge.',
    letterCount: 4,
    difficulty: 2,
  ),
];
