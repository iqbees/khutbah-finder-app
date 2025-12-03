import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/audio_provider.dart';
import '../l10n/app_localizations.dart';

class AudioPlayerControl extends StatelessWidget {
  const AudioPlayerControl({super.key});

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final audioProvider = context.watch<AudioProvider>();
    final l10n = AppLocalizations.of(context)!;

    return Card(
      elevation: 8,
      margin: EdgeInsets.zero,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Progress Bar
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 4,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
              ),
              child: Slider(
                value: audioProvider.duration.inMilliseconds > 0
                    ? audioProvider.position.inMilliseconds /
                          audioProvider.duration.inMilliseconds
                    : 0.0,
                onChanged: (value) {
                  final newPosition = Duration(
                    milliseconds:
                        (value * audioProvider.duration.inMilliseconds).round(),
                  );
                  audioProvider.seek(newPosition);
                },
              ),
            ),

            // Time Labels and Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatDuration(audioProvider.position),
                  style: Theme.of(context).textTheme.bodySmall,
                ),

                // Controls
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.stop),
                      onPressed: () => audioProvider.stop(),
                      tooltip: l10n.stop,
                    ),
                    const SizedBox(width: 16),
                    Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: Icon(
                          audioProvider.isPlaying
                              ? Icons.pause
                              : Icons.play_arrow,
                          color: Colors.white,
                        ),
                        onPressed: audioProvider.isPlaying
                            ? () => audioProvider.pause()
                            : () => audioProvider.resume(),
                        tooltip: audioProvider.isPlaying
                            ? l10n.pause
                            : l10n.play,
                      ),
                    ),
                  ],
                ),

                Text(
                  _formatDuration(audioProvider.duration),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
