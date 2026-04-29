import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/widgets.dart';

// ── Provider ─────────────────────────────────────────────────────────────────
final languageProvider =
    StateNotifierProvider<LanguageNotifier, Locale>((ref) {
  return LanguageNotifier();
});

// ── Notifier ──────────────────────────────────────────────────────────────────
class LanguageNotifier extends StateNotifier<Locale> {
  static const String _key = 'selected_locale';

  LanguageNotifier() : super(const Locale('en')) {
    _loadSavedLocale();
  }

  Future<void> _loadSavedLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final code = prefs.getString(_key) ?? 'en';
      state = Locale(code);
    } catch (e) {
      debugPrint('[LanguageNotifier] load error: $e');
    }
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, locale.languageCode);
    } catch (e) {
      debugPrint('[LanguageNotifier] save error: $e');
    }
  }

  String get currentLanguageName {
    const map = {
      'en': 'English',
      'hi': 'Hindi',
      'es': 'Spanish',
      'mr': 'Marathi',
    };
    return map[state.languageCode] ?? 'English';
  }
}
