import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/khutbah_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get all approved khutbahs
  Stream<List<KhutbahModel>> getApprovedKhutbahs({
    String? mosque,
    String? speaker,
    DateTime? startDate,
    DateTime? endDate,
    int? limit,
  }) {
    // Build query: all where clauses must come before orderBy
    Query query = _firestore
        .collection('khutbahs')
        .where('isApproved', isEqualTo: true);

    // Apply all where clauses first
    if (mosque != null && mosque.isNotEmpty) {
      query = query.where('mosque', isEqualTo: mosque);
    }

    if (speaker != null && speaker.isNotEmpty) {
      query = query.where('speaker', isEqualTo: speaker);
    }

    if (startDate != null) {
      query = query.where(
        'date',
        isGreaterThanOrEqualTo: startDate.toIso8601String().split('T')[0],
      );
    }

    if (endDate != null) {
      query = query.where(
        'date',
        isLessThanOrEqualTo: endDate.toIso8601String().split('T')[0],
      );
    }

    // orderBy must come after all where clauses
    // This requires a composite index in Firestore:
    // Collection: khutbahs
    // Fields: isApproved (Ascending), date (Descending)
    // (and potentially mosque/speaker if those filters are used)
    query = query.orderBy('date', descending: true);

    if (limit != null) {
      query = query.limit(limit);
    }

    return query
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => KhutbahModel.fromFirestore(doc))
              .toList();
        })
        .handleError((error) {
          // Log the error but don't crash - return empty list
          print('Firestore query error: $error');
          return <KhutbahModel>[];
        });
  }

  // Get all khutbahs (both approved and pending)
  Stream<List<KhutbahModel>> getAllKhutbahs({
    String? mosque,
    String? speaker,
    DateTime? startDate,
    DateTime? endDate,
    int? limit,
  }) {
    // Build query: all where clauses must come before orderBy
    Query query = _firestore.collection('khutbahs');

    // Apply all where clauses first
    if (mosque != null && mosque.isNotEmpty) {
      query = query.where('mosque', isEqualTo: mosque);
    }

    if (speaker != null && speaker.isNotEmpty) {
      query = query.where('speaker', isEqualTo: speaker);
    }

    if (startDate != null) {
      query = query.where(
        'date',
        isGreaterThanOrEqualTo: startDate.toIso8601String().split('T')[0],
      );
    }

    if (endDate != null) {
      query = query.where(
        'date',
        isLessThanOrEqualTo: endDate.toIso8601String().split('T')[0],
      );
    }

    // orderBy must come after all where clauses
    query = query.orderBy('date', descending: true);

    if (limit != null) {
      query = query.limit(limit);
    }

    return query
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) {
                try {
                  return KhutbahModel.fromFirestore(doc);
                } catch (e) {
                  print('Error parsing khutbah ${doc.id}: $e');
                  return null;
                }
              })
              .whereType<KhutbahModel>()
              .toList();
        })
        .handleError((error) {
          // Log the error but don't crash - return empty list
          print('Firestore query error: $error');
          return <KhutbahModel>[];
        });
  }

  // Get khutbah by ID
  Future<KhutbahModel?> getKhutbahById(String id) async {
    try {
      final doc = await _firestore.collection('khutbahs').doc(id).get();
      if (doc.exists) {
        return KhutbahModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get khutbah: ${e.toString()}');
    }
  }

  // Get khutbahs by IDs
  Future<List<KhutbahModel>> getKhutbahsByIds(List<String> ids) async {
    if (ids.isEmpty) return [];

    try {
      // Firestore 'whereIn' is limited to 10 values.
      // We need to chunk the IDs if there are more than 10.
      final List<KhutbahModel> allKhutbahs = [];
      final int chunkSize = 10;

      for (var i = 0; i < ids.length; i += chunkSize) {
        final end = (i + chunkSize < ids.length) ? i + chunkSize : ids.length;
        final chunk = ids.sublist(i, end);

        final snapshot = await _firestore
            .collection('khutbahs')
            .where(FieldPath.documentId, whereIn: chunk)
            .get();

        allKhutbahs.addAll(
          snapshot.docs.map((doc) => KhutbahModel.fromFirestore(doc)),
        );
      }

      return allKhutbahs;
    } catch (e) {
      throw Exception('Failed to get khutbahs by IDs: ${e.toString()}');
    }
  }

  // Get all mosques
  Future<List<String>> getMosques() async {
    try {
      final snapshot = await _firestore
          .collection('khutbahs')
          .where('isApproved', isEqualTo: true)
          .get();

      final mosques = <String>{};
      for (var doc in snapshot.docs) {
        final mosque = doc.data()['mosque'] as String?;
        if (mosque != null && mosque.isNotEmpty) {
          mosques.add(mosque);
        }
      }
      return mosques.toList()..sort();
    } catch (e) {
      throw Exception('Failed to get mosques: ${e.toString()}');
    }
  }

  // Get all speakers
  Future<List<String>> getSpeakers() async {
    try {
      final snapshot = await _firestore
          .collection('khutbahs')
          .where('isApproved', isEqualTo: true)
          .get();

      final speakers = <String>{};
      for (var doc in snapshot.docs) {
        final speaker = doc.data()['speaker'] as String?;
        if (speaker != null && speaker.isNotEmpty) {
          speakers.add(speaker);
        }
      }
      return speakers.toList()..sort();
    } catch (e) {
      throw Exception('Failed to get speakers: ${e.toString()}');
    }
  }

  // Admin: Add new khutbah
  Future<String> addKhutbah(KhutbahModel khutbah) async {
    try {
      final docRef = await _firestore
          .collection('khutbahs')
          .add(khutbah.toFirestore());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to add khutbah: ${e.toString()}');
    }
  }

  // Admin: Update khutbah
  Future<void> updateKhutbah(KhutbahModel khutbah) async {
    try {
      await _firestore
          .collection('khutbahs')
          .doc(khutbah.id)
          .update(khutbah.toFirestore());
    } catch (e) {
      throw Exception('Failed to update khutbah: ${e.toString()}');
    }
  }

  // Admin: Update approval status
  Future<void> updateApprovalStatus(String khutbahId, bool isApproved) async {
    try {
      await _firestore.collection('khutbahs').doc(khutbahId).update({
        'isApproved': isApproved,
      });
    } catch (e) {
      throw Exception('Failed to update approval status: ${e.toString()}');
    }
  }

  // Admin: Add translation to khutbah
  Future<void> addTranslation(
    String khutbahId,
    String languageCode,
    String title,
    String text,
  ) async {
    try {
      final translation = {'title': title, 'text': text};

      await _firestore.collection('khutbahs').doc(khutbahId).update({
        'translations.$languageCode': translation,
      });
    } catch (e) {
      throw Exception('Failed to add translation: ${e.toString()}');
    }
  }
}
