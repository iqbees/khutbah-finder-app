import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String uid;
  final String? email;
  final String preferredLanguage;
  final List<String> bookmarks;
  final bool isAdmin;

  const UserModel({
    required this.uid,
    this.email,
    required this.preferredLanguage,
    required this.bookmarks,
    this.isAdmin = false,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      email: data['email'] as String?,
      preferredLanguage: data['preferredLanguage'] as String? ?? 'en',
      bookmarks: List<String>.from(data['bookmarks'] ?? []),
      isAdmin: data['isAdmin'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'preferredLanguage': preferredLanguage,
      'bookmarks': bookmarks,
      'isAdmin': isAdmin,
      if (email != null) 'email': email,
    };
  }

  UserModel copyWith({
    String? uid,
    String? email,
    String? preferredLanguage,
    List<String>? bookmarks,
    bool? isAdmin,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      bookmarks: bookmarks ?? this.bookmarks,
      isAdmin: isAdmin ?? this.isAdmin,
    );
  }

  @override
  List<Object?> get props => [uid, email, preferredLanguage, bookmarks, isAdmin];
}

