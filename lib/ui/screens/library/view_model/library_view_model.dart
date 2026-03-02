import 'package:flutter/foundation.dart';

import '../../../../data/repositories/songs/song_repository.dart';
import '../../../../model/songs/song.dart';
import '../../../states/player_state.dart';
import '../../../states/settings_state.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final PlayerState playerState;
  final AppSettingsState settingsState;

  late List<Song> _songs;

  LibraryViewModel({
    required this.songRepository,
    required this.playerState,
    required this.settingsState,
  }) {
    _songs = [];
    _init();
    playerState.addListener(_onPlayerStateChanged);
  }

  void _init() {
    _songs = songRepository.fetchSongs();
  }

  void _onPlayerStateChanged() {
    notifyListeners();
  }

  List<Song> get songs => _songs;

  void playSong(Song song) {
    playerState.start(song);
  }

  @override
  void dispose() {
    playerState.removeListener(_onPlayerStateChanged);
    super.dispose();
  }
}
