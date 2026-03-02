abstract class UserHistoryRepository {
  /// Get list of recent song IDs in chronological order
  List<String> getRecentSongs();

  /// Add a song ID to user history
  void addSongToHistory(String songId);

  /// Clear all history
  void clearHistory();
}
