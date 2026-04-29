import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../models/scan_result.dart';
import '../services/firestore_service.dart';
import '../services/gemini_service.dart';
import 'language_provider.dart';

// ── Dependencies ──────────────────────────────────────────────────────────────
final geminiServiceProvider = Provider((ref) => GeminiService());
final firestoreServiceProvider = Provider((ref) => FirestoreService());

// ── State ─────────────────────────────────────────────────────────────────────
sealed class ScanState {
  const ScanState();
}

class ScanIdle extends ScanState {
  const ScanIdle();
}

class ScanLoading extends ScanState {
  const ScanLoading();
}

class ScanSuccess extends ScanState {
  final ScanResult result;
  const ScanSuccess(this.result);
}

class ScanError extends ScanState {
  final String message;
  const ScanError(this.message);
}

// ── Provider ─────────────────────────────────────────────────────────────────
final scanProvider = StateNotifierProvider<ScanNotifier, ScanState>((ref) {
  return ScanNotifier(ref);
});

// ── Notifier ──────────────────────────────────────────────────────────────────
class ScanNotifier extends StateNotifier<ScanState> {
  final Ref _ref;

  ScanNotifier(this._ref) : super(const ScanIdle());

  Future<void> analyzeImage(Uint8List imageBytes,
      {String? localImagePath, required String languageCode}) async {
    state = const ScanLoading();
    try {
      final gemini = _ref.read(geminiServiceProvider);
      final firestore = _ref.read(firestoreServiceProvider);
      final languageName = GeminiService.localeToLanguageName(languageCode);

      final jsonResult = await gemini.analyzePlantImage(
        imageBytes,
        language: languageName,
      );

      const uuid = Uuid();
      final result = ScanResult.fromGeminiJson(
        jsonResult,
        id: uuid.v4(),
        language: languageCode,
        localImagePath: localImagePath,
      );

      // Persist to Firestore
      await firestore.saveScan(result);

      state = ScanSuccess(result);
    } catch (e) {
      state = ScanError(e.toString());
    }
  }

  void reset() {
    state = const ScanIdle();
  }
}
