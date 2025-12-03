import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import '../models/search_result_model.dart';
import '../models/khutbah_model.dart';

import '../config/app_config.dart';

class ApiService {
  final String baseUrl;

  ApiService({String? baseUrl}) : baseUrl = baseUrl ?? AppConfig.apiBaseUrl;

  // Semantic search
  Future<List<SearchResultModel>> search({
    required String query,
    int topK = 5,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/search'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'query': query, 'top_k': topK}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final results = data['results'] as List<dynamic>;

        final searchResults = <SearchResultModel>[];

        for (var result in results) {
          final resultMap = result as Map<String, dynamic>;

          // Create KhutbahModel directly from API response
          // The API returns full khutbah details including id, title, text, etc.
          final khutbah = KhutbahModel.fromMap(resultMap);

          // We can assume the API only returns approved khutbahs or we can filter here
          // Based on the provided python code, it fetches from Firestore so it should have the data
          searchResults.add(SearchResultModel.fromMap(resultMap, khutbah));
        }

        return searchResults;
      } else {
        throw Exception('Search failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Search error: ${e.toString()}');
    }
  }

  // Generate TTS audio
  Future<Uint8List> generateTTS({
    required String text,
    required String languageCode,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/tts'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'text': text, 'language_code': languageCode}),
      );

      if (response.statusCode == 200) {
        return response.bodyBytes;
      } else {
        throw Exception('TTS generation failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('TTS error: ${e.toString()}');
    }
  }

  // Generate summary
  Future<String> generateSummary({
    required String khutbahText,
    required String languageCode,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/generate-summary'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'text': khutbahText, 'language_code': languageCode}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return data['summary'] as String;
      } else {
        throw Exception('Summary generation failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Summary error: ${e.toString()}');
    }
  }

  // Rebuild search index (Admin only)
  Future<void> rebuildIndex() async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/rebuild-index'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 200) {
        throw Exception('Rebuild index failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Rebuild index error: ${e.toString()}');
    }
  }
}
