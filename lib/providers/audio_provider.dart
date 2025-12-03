import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import '../services/audio_service.dart';

class AudioProvider with ChangeNotifier {
  final AudioService _audioService = AudioService();

  bool _isPlaying = false;
  bool _isLoading = false;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  String? _error;

  bool get isPlaying => _isPlaying;
  bool get isLoading => _isLoading;
  Duration get position => _position;
  Duration get duration => _duration;
  String? get error => _error;

  AudioProvider() {
    _init();
  }

  void _init() {
    // Listen to position updates
    _audioService.player.positionStream.listen((position) {
      _position = position;
      notifyListeners();
    });

    // Listen to duration updates
    _audioService.player.durationStream.listen((duration) {
      _duration = duration ?? Duration.zero;
      notifyListeners();
    });

    // Listen to player state changes
    _audioService.player.playerStateStream.listen((state) {
      _isPlaying = state.playing;
      _isLoading =
          state.processingState == ProcessingState.loading ||
          state.processingState == ProcessingState.buffering;
      notifyListeners();
    });
  }

  Future<void> playTTS({
    required String khutbahId,
    required String text,
    required String languageCode,
    bool useCache = true,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _audioService.playTTS(
        khutbahId: khutbahId,
        text: text,
        languageCode: languageCode,
        useCache: useCache,
      );

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> pause() async {
    await _audioService.pause();
    notifyListeners();
  }

  Future<void> resume() async {
    await _audioService.resume();
    notifyListeners();
  }

  Future<void> stop() async {
    await _audioService.stop();
    _position = Duration.zero;
    notifyListeners();
  }

  Future<void> seek(Duration position) async {
    await _audioService.player.seek(position);
    notifyListeners();
  }

  Future<void> clearCache() async {
    await _audioService.clearCache();
  }

  @override
  void dispose() {
    _audioService.dispose();
    super.dispose();
  }
}
