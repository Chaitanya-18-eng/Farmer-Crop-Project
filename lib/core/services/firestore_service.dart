import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../models/scan_result.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String _collection = 'scan_history';

  /// Saves a [ScanResult] to the Firestore [scan_history] collection.
  Future<void> saveScan(ScanResult result) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(result.id)
          .set(result.toFirestore());
    } catch (e) {
      debugPrint('[FirestoreService] saveScan error: $e');
      rethrow;
    }
  }

  /// Streams all scan history documents ordered by [scannedAt] descending.
  Stream<List<ScanResult>> streamHistory() {
    return _firestore
        .collection(_collection)
        .orderBy('scannedAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map(ScanResult.fromFirestore).toList());
  }

  /// Fetches all scan results once (future).
  Future<List<ScanResult>> fetchHistory() async {
    final snapshot = await _firestore
        .collection(_collection)
        .orderBy('scannedAt', descending: true)
        .get();
    return snapshot.docs.map(ScanResult.fromFirestore).toList();
  }

  /// Deletes a scan by [id].
  Future<void> deleteScan(String id) async {
    await _firestore.collection(_collection).doc(id).delete();
  }
}
