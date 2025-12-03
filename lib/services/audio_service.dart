import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

import 'dart:typed_data';

import 'api_service.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();
  final ApiService _apiService;

  AudioService({ApiService? apiService})
    : _apiService = apiService ?? ApiService();

  AudioPlayer get player => _player;

  // Play TTS audio
  Future<void> playTTS({
    required String khutbahId,
    required String text,
    required String languageCode,
    bool useCache = true,
  }) async {
    try {
      // Check cache first
      if (useCache) {
        final cachedPath = await _getCachedAudioPath(khutbahId, languageCode);
        if (cachedPath != null && await File(cachedPath).exists()) {
          await _player.setFilePath(cachedPath);
          await _player.play();
          return;
        }
      }

      // Generate TTS from API
      final audioBytes = await _apiService.generateTTS(
        text: text,
        languageCode: languageCode,
      );

      // Save to cache/temp file
      final filePath = await _saveAudioFile(
        audioBytes,
        khutbahId,
        languageCode,
      );

      // Play audio from file
      await _player.setFilePath(filePath);
      await _player.play();
    } catch (e) {
      throw Exception('Failed to play TTS: ${e.toString()}');
    }
  }

  // Stop playback
  Future<void> stop() async {
    await _player.stop();
  }

  // Pause playback
  Future<void> pause() async {
    await _player.pause();
  }

  // Resume playback
  Future<void> resume() async {
    await _player.play();
  }

  // Get cached audio path
  Future<String?> _getCachedAudioPath(
    String khutbahId,
    String languageCode,
  ) async {
    try {
      final cacheDir = await getApplicationCacheDirectory();
      final audioDir = Directory('${cacheDir.path}/audio_cache');
      if (!await audioDir.exists()) {
        return null;
      }

      final fileName = '${khutbahId}_$languageCode.mp3';
      final file = File('${audioDir.path}/$fileName');
      return file.existsSync() ? file.path : null;
    } catch (e) {
      return null;
    }
  }

  // Save audio bytes to file
  Future<String> _saveAudioFile(
    Uint8List audioBytes,
    String khutbahId,
    String languageCode,
  ) async {
    try {
      final cacheDir = await getApplicationCacheDirectory();
      final audioDir = Directory('${cacheDir.path}/audio_cache');
      if (!await audioDir.exists()) {
        await audioDir.create(recursive: true);
      }

      final fileName = '${khutbahId}_$languageCode.mp3';
      final file = File('${audioDir.path}/$fileName');

      await file.writeAsBytes(audioBytes);
      return file.path;
    } catch (e) {
      throw Exception('Failed to save audio file: ${e.toString()}');
    }
  }

  // Clear audio cache
  Future<void> clearCache() async {
    try {
      final cacheDir = await getApplicationCacheDirectory();
      final audioDir = Directory('${cacheDir.path}/audio_cache');
      if (await audioDir.exists()) {
        await audioDir.delete(recursive: true);
      }
    } catch (e) {
      // Silently fail
    }
  }

  // Dispose
  void dispose() {
    _player.dispose();
  }
}
