import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../model/songs/song.dart';
import '../../../states/settings_state.dart';
import '../../../states/player_state.dart';
import '../../../theme/theme.dart';
import '../view_model/library_view_model.dart';

class LibraryContent extends StatelessWidget {
  const LibraryContent({super.key});

  @override
  Widget build(BuildContext context) {
    // Read the settings state
    AppSettingsState settingsState = context.read<AppSettingsState>();

    // Watch the player state
    PlayerState playerState = context.watch<PlayerState>();

    // Watch the viewModel
    return Consumer<LibraryViewModel>(
      builder: (context, viewModel, _) {
        return Container(
          color: settingsState.theme.backgroundColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 16),
              Text("Library", style: AppTextStyles.heading),
              SizedBox(height: 50),
              Expanded(
                child: ListView.builder(
                  itemCount: viewModel.songs.length,
                  itemBuilder: (context, index) => SongTile(
                    song: viewModel.songs[index],
                    isPlaying:
                        playerState.currentSong == viewModel.songs[index],
                    onTap: () {
                      viewModel.playSong(viewModel.songs[index]);
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class SongTile extends StatelessWidget {
  const SongTile({
    super.key,
    required this.song,
    required this.isPlaying,
    required this.onTap,
  });

  final Song song;
  final bool isPlaying;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      title: Text(song.title),
      trailing: Text(
        isPlaying ? "Playing" : "",
        style: TextStyle(color: Colors.amber),
      ),
    );
  }
}
