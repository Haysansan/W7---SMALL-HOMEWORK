import 'user_history_repository.dart';

class UserHistoryRepositoryMock implements UserHistoryRepository {
  final List<String> _recentSongIds = ['101', '102'];

  @override
  List<String> getRecentSongs() {
    return _recentSongIds;
  }

  @override
  void addSongToHistory(String songId) {
    _recentSongIds.insert(0, songId);
  }

  @override
  void clearHistory() {
    _recentSongIds.clear();
  }
}
