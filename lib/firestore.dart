import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  CollectionReference<Map<String, dynamic>> _noteCollection(String userId) {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('notes');
  }

  Future<void> addNote(
    String userId,
    String title,
    String content,
    String label,
    DateTime date,
  ) {
    return _noteCollection(userId).add({
      'title': title,
      'content': content,
      'label': label,
      'date': Timestamp.fromDate(date),
      'createdAt': Timestamp.now(),
    });
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getNotes(String userId) {
    return _noteCollection(userId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> updateNote(
    String userId,
    String id,
    String title,
    String content,
    String label,
    DateTime date,
  ) {
    return _noteCollection(userId).doc(id).update({
      'title': title,
      'content': content,
      'label': label,
      'date': Timestamp.fromDate(date),
      'createdAt': Timestamp.now(),
    });
  }

  Future<void> deleteNote(String userId, String id) {
    return _noteCollection(userId).doc(id).delete();
  }
}
