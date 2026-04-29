import 'dart:convert';
import 'dart:typed_data';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter/foundation.dart';

import '../models/scan_result.dart';

class GeminiService {
  static const String _modelName = 'gemini-2.5-flash';

  late final GenerativeModel _model;

  GeminiService() {
    _model = FirebaseAI.googleAI().generativeModel(model: _modelName);
  }

  /// Analyzes plant image bytes and returns a structured [ScanResult].
  /// The [language] parameter ensures Gemini responds in the selected language.
  Future<Map<String, dynamic>> analyzePlantImage(
    Uint8List imageBytes, {
    required String language,
  }) async {
    final prompt = _buildPrompt(language);

    final imagePart = InlineDataPart('image/jpeg', imageBytes);
    final textPart = TextPart(prompt);

    final response = await _model.generateContent([
      Content.multi([imagePart, textPart]),
    ]);

    final text = response.text;
    if (text == null || text.isEmpty) {
      throw Exception('No response from AI model.');
    }

    // Strip markdown code fences if present
    final cleaned = _stripJsonFences(text);
    final decoded = jsonDecode(cleaned) as Map<String, dynamic>;
    return decoded;
  }

  String _buildPrompt(String language) {
    return '''
You are an expert plant pathologist AI. Carefully analyze the provided plant image.

Respond ONLY with a single valid JSON object. Do not include any explanatory text, markdown, or code fences outside the JSON.

The JSON must have exactly these fields:
{
  "plantName": "string - common name of the plant",
  "diseaseName": "string - name of the disease or 'Healthy' if no disease",
  "severity": "string - must be one of: Low, Moderate, High, Critical",
  "symptoms": ["array of strings - visible symptoms observed"],
  "treatment": "string - step-by-step treatment instructions",
  "prevention": "string - prevention and care recommendations"
}

CRITICAL: Provide ALL text content in the "$language" language only.
If the image does not show a plant, set plantName to "Not a plant" and diseaseName to "N/A".
''';
  }

  /// Maps locale code to full language name for the prompt.
  static String localeToLanguageName(String localeCode) {
    const map = {
      'en': 'English',
      'hi': 'Hindi',
      'es': 'Spanish',
      'mr': 'Marathi',
    };
    return map[localeCode] ?? 'English';
  }

  String _stripJsonFences(String text) {
    final trimmed = text.trim();
    if (trimmed.startsWith('```')) {
      final lines = trimmed.split('\n');
      // Remove first and last lines (``` markers)
      return lines.sublist(1, lines.length - 1).join('\n').trim();
    }
    return trimmed;
  }
}
