import 'package:equatable/equatable.dart';
import 'khutbah_model.dart';

class SearchResultModel extends Equatable {
  final KhutbahModel khutbah;
  final double score; // Relevance score from semantic search

  const SearchResultModel({
    required this.khutbah,
    required this.score,
  });

  factory SearchResultModel.fromMap(Map<String, dynamic> map, KhutbahModel khutbah) {
    return SearchResultModel(
      khutbah: khutbah,
      score: (map['score'] as num?)?.toDouble() ?? 0.0,
    );
  }

  @override
  List<Object?> get props => [khutbah, score];
}

