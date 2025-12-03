import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'translation_model.dart';

class KhutbahModel extends Equatable {
  final String id;
  final String title;
  final String text; // Arabic text
  final Map<String, TranslationModel> translations;
  final String mosque;
  final DateTime date;
  final String speaker;
  final bool isApproved;
  final String? summary; // AI-generated summary (not stored in Firestore)

  const KhutbahModel({
    required this.id,
    required this.title,
    required this.text,
    required this.translations,
    required this.mosque,
    required this.date,
    required this.speaker,
    required this.isApproved,
    this.summary,
  });

  factory KhutbahModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return KhutbahModel.fromMap(data, id: doc.id);
  }

  factory KhutbahModel.fromMap(Map<String, dynamic> data, {String? id}) {
    // Parse translations
    final translationsMap = <String, TranslationModel>{};
    if (data['translations'] != null) {
      final translationsData = data['translations'] as Map<String, dynamic>;
      translationsData.forEach((key, value) {
        translationsMap[key] = TranslationModel.fromMap(
          value as Map<String, dynamic>,
        );
      });
    }

    DateTime parsedDate;
    final dateField = data['date'];
    if (dateField is Timestamp) {
      parsedDate = dateField.toDate();
    } else if (dateField is String) {
      parsedDate = DateTime.tryParse(dateField) ?? DateTime.now();
    } else {
      parsedDate = DateTime.now();
    }

    return KhutbahModel(
      id: id ?? data['id'] as String? ?? '',
      title: data['title'] as String? ?? '',
      text: data['text'] as String? ?? '',
      translations: translationsMap,
      mosque: data['mosque'] as String? ?? '',
      date: parsedDate,
      speaker: data['speaker'] as String? ?? '',
      isApproved: data['isApproved'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    final translationsMap = <String, Map<String, dynamic>>{};
    translations.forEach((key, value) {
      translationsMap[key] = value.toMap();
    });

    return {
      'title': title,
      'text': text,
      'translations': translationsMap,
      'mosque': mosque,
      'date': date.toIso8601String().split('T')[0],
      'speaker': speaker,
      'isApproved': isApproved,
    };
  }

  Map<String, dynamic> toJson() {
    final translationsMap = <String, Map<String, dynamic>>{};
    translations.forEach((key, value) {
      translationsMap[key] = value.toMap();
    });

    return {
      'id': id,
      'title': title,
      'text': text,
      'translations': translationsMap,
      'mosque': mosque,
      'date': date.toIso8601String(),
      'speaker': speaker,
      'isApproved': isApproved,
    };
  }

  KhutbahModel copyWith({
    String? id,
    String? title,
    String? text,
    Map<String, TranslationModel>? translations,
    String? mosque,
    DateTime? date,
    String? speaker,
    bool? isApproved,
    String? summary,
  }) {
    return KhutbahModel(
      id: id ?? this.id,
      title: title ?? this.title,
      text: text ?? this.text,
      translations: translations ?? this.translations,
      mosque: mosque ?? this.mosque,
      date: date ?? this.date,
      speaker: speaker ?? this.speaker,
      isApproved: isApproved ?? this.isApproved,
      summary: summary ?? this.summary,
    );
  }

  // Get translation for a specific language
  TranslationModel? getTranslation(String languageCode) {
    return translations[languageCode];
  }

  // Get title in specific language or fallback to Arabic
  String getTitle(String languageCode) {
    if (languageCode == 'ar') return title;
    return translations[languageCode]?.title ?? title;
  }

  // Get text in specific language or fallback to Arabic
  String getText(String languageCode) {
    if (languageCode == 'ar') return text;
    return translations[languageCode]?.text ?? text;
  }

  @override
  List<Object?> get props => [
    id,
    title,
    text,
    translations,
    mosque,
    date,
    speaker,
    isApproved,
    summary,
  ];
}
