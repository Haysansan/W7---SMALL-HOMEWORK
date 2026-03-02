import 'package:provider/provider.dart';
import 'package:nested/nested.dart';

import 'main_common.dart';
import 'data/repositories/settings/app_settings_repository_mock.dart';
import 'data/repositories/songs/song_repository.dart';
import 'data/repositories/songs/song_repository_mock.dart';
import 'data/repositories/songs/user_history_repository.dart';
import 'data/repositories/songs/user_history_repository_mock.dart';
import 'ui/states/player_state.dart';
import 'ui/states/settings_state.dart';
import 'ui/screens/home/home_screen_view_model.dart';

/// Configure provider dependencies for dev environment
List<SingleChildWidget> get devProviders {
  final appSettingsRepository = AppSettingsRepositoryMock();

  return [
    // 1 - Inject the song repository
    Provider<SongRepository>(create: (_) => SongRepositoryMock()),

    // 2 - Inject the user history repository
    Provider<UserHistoryRepository>(create: (_) => UserHistoryRepositoryMock()),

    // 3 - Inject the player state
    ChangeNotifierProvider<PlayerState>(create: (_) => PlayerState()),

    // 4 - Inject the app setting state
    ChangeNotifierProvider<AppSettingsState>(
      create: (_) => AppSettingsState(repository: appSettingsRepository),
    ),

    // 5 - Inject the home screen view model
    ChangeNotifierProvider<HomeScreenViewModel>(
      create: (context) => HomeScreenViewModel(
        songRepository: context.read<SongRepository>(),
        userHistoryRepository: context.read<UserHistoryRepository>(),
        playerState: context.read<PlayerState>(),
      ),
    ),
  ];
}

void main() {
  mainCommon(devProviders);
}
