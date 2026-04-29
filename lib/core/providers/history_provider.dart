import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/scan_result.dart';
import '../services/firestore_service.dart';
import 'scan_provider.dart';

// ── State ─────────────────────────────────────────────────────────────────────
sealed class HistoryState {
  const HistoryState();
}

class HistoryLoading extends HistoryState {
  const HistoryLoading();
}

class HistoryLoaded extends HistoryState {
  final List<ScanResult> results;
  const HistoryLoaded(this.results);
}

class HistoryError extends HistoryState {
  final String message;
  const HistoryError(this.message);
}

// ── Stream Provider (live Firestore updates) ──────────────────────────────────
final historyStreamProvider = StreamProvider<List<ScanResult>>((ref) {
  final service = ref.watch(firestoreServiceProvider);
  return service.streamHistory();
});

// ── Delete action ─────────────────────────────────────────────────────────────
final deleteHistoryItemProvider =
    Provider.family<Future<void> Function(), String>((ref, id) {
  return () async {
    final service = ref.read(firestoreServiceProvider);
    await service.deleteScan(id);
  };
});
