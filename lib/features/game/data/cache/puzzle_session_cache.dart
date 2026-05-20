import '../../domain/entities/game_session_entity.dart';

/// In-memory LRU cache of generated sessions keyed by topic.
class PuzzleSessionCache {
  PuzzleSessionCache({this.maxEntries = 3});

  final int maxEntries;
  final Map<String, GameSessionEntity> _entries = <String, GameSessionEntity>{};
  final List<String> _order = <String>[];

  GameSessionEntity? get(String topic) => _entries[topic];

  void put(String topic, GameSessionEntity session) {
    if (_entries.containsKey(topic)) {
      _order.remove(topic);
    }
    _entries[topic] = session;
    _order.add(topic);
    while (_order.length > maxEntries) {
      final String oldest = _order.removeAt(0);
      _entries.remove(oldest);
    }
  }

  void clear() {
    _entries.clear();
    _order.clear();
  }
}
