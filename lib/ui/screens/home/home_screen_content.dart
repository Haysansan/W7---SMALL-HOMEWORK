import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../model/songs/song.dart';
import '../../states/player_state.dart';
import '../../states/settings_state.dart';
import 'home_screen_view_model.dart';

class HomeScreenContent extends StatelessWidget {
  const HomeScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    PlayerState playerState = context.watch<PlayerState>();
    AppSettingsState settingsState = context.watch<AppSettingsState>();

    return Consumer<HomeScreenViewModel>(
      builder: (context, viewModel, _) {
        return Container(
          color: settingsState.theme.backgroundColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSection(
                          'Your recent songs',
                          viewModel.recentSongs,
                          viewModel,
                          playerState,
                        ),
                        const SizedBox(height: 32),
                        _buildSection(
                          'You might also like',
                          viewModel.recommendedSongs,
                          viewModel,
                          playerState,
                        ),
                        const SizedBox(height: 80),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSection(
    String title,
    List<Song> songs,
    HomeScreenViewModel viewModel,
    PlayerState playerState,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 12),
        if (songs.isEmpty)
          const Text('No songs')
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: songs.length,
            itemBuilder: (context, index) {
              final song = songs[index];
              return SongTile(
                song: song,
                isPlaying: playerState.currentSong == song,
                onTap: () => viewModel.playSong(song),
              );
            },
          ),
      ],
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
      subtitle: Text(song.artist),
      trailing: Text(
        isPlaying ? 'Playing' : '',
        style: const TextStyle(color: Colors.amber),
      ),
    );
  }
}
