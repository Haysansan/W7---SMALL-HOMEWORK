import 'package:flutter/foundation.dart';
import '../../../model/songs/song.dart';
import '../../../data/repositories/songs/song_repository.dart';
import '../../../data/repositories/songs/user_history_repository.dart';
import '../../states/player_state.dart';

class HomeScreenViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final UserHistoryRepository userHistoryRepository;
  final PlayerState playerState;

  late List<Song> _recentSongs;
  late List<Song> _recommendedSongs;

  HomeScreenViewModel({
    required this.songRepository,
    required this.userHistoryRepository,
    required this.playerState,
  }) {
    _recentSongs = [];
    _recommendedSongs = [];
    _init();
    playerState.addListener(_onPlayerStateChanged);
  }

  void _init() {
    _loadRecentSongs();
    _loadRecommendedSongs();
  }

  void _loadRecentSongs() {
    try {
      final recentIds = userHistoryRepository.getRecentSongs().take(2).toList();
      _recentSongs = recentIds
          .map((id) => songRepository.fetchSongById(id))
          .whereType<Song>()
          .toList();
    } catch (e) {
      debugPrint('Error loading recent songs: $e');
      _recentSongs = [];
    }
  }

  void _loadRecommendedSongs() {
    try {
      final allSongs = songRepository.fetchSongs();
      final recentIds = _recentSongs.map((s) => s.id).toSet();
      final filtered = allSongs
          .where((s) => !recentIds.contains(s.id))
          .toList();
      _recommendedSongs = filtered.length > 3
          ? filtered.sublist(filtered.length - 3)
          : filtered;
    } catch (e) {
      debugPrint('Error loading recommended songs: $e');
      _recommendedSongs = [];
    }
  }

  void _onPlayerStateChanged() {
    notifyListeners();
  }

  List<Song> get recentSongs => _recentSongs;
  List<Song> get recommendedSongs => _recommendedSongs;
  Song? get currentPlayingSong => playerState.currentSong;

  void playSong(Song song) {
    playerState.start(song);
  }

  @override
  void dispose() {
    playerState.removeListener(_onPlayerStateChanged);
    super.dispose();
  }
}
