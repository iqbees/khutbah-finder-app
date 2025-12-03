import 'package:equatable/equatable.dart';

class TranslationModel extends Equatable {
  final String title;
  final String text;

  const TranslationModel({
    required this.title,
    required this.text,
  });

  factory TranslationModel.fromMap(Map<String, dynamic> map) {
    return TranslationModel(
      title: map['title'] as String? ?? '',
      text: map['text'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'text': text,
    };
  }

  @override
  List<Object?> get props => [title, text];
}

