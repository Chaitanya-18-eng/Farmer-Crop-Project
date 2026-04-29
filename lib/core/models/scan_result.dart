import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class ScanResult extends Equatable {
  final String id;
  final String plantName;
  final String diseaseName;
  final String severity;
  final List<String> symptoms;
  final String treatment;
  final String prevention;
  final String? localImagePath;
  final DateTime scannedAt;
  final String language;

  const ScanResult({
    required this.id,
    required this.plantName,
    required this.diseaseName,
    required this.severity,
    required this.symptoms,
    required this.treatment,
    required this.prevention,
    this.localImagePath,
    required this.scannedAt,
    required this.language,
  });

  // ── Factory from Gemini JSON response ────────────────────────────────────
  factory ScanResult.fromGeminiJson(
    Map<String, dynamic> json, {
    required String id,
    required String language,
    String? localImagePath,
  }) {
    return ScanResult(
      id: id,
      plantName: json['plantName'] as String? ?? 'Unknown Plant',
      diseaseName: json['diseaseName'] as String? ?? 'Unknown Disease',
      severity: json['severity'] as String? ?? 'Moderate',
      symptoms: (json['symptoms'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      treatment: json['treatment'] as String? ?? '',
      prevention: json['prevention'] as String? ?? '',
      localImagePath: localImagePath,
      scannedAt: DateTime.now(),
      language: language,
    );
  }

  // ── Factory from Firestore ─────────────────────────────────────────────
  factory ScanResult.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ScanResult(
      id: doc.id,
      plantName: data['plantName'] as String? ?? '',
      diseaseName: data['diseaseName'] as String? ?? '',
      severity: data['severity'] as String? ?? 'Moderate',
      symptoms: (data['symptoms'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      treatment: data['treatment'] as String? ?? '',
      prevention: data['prevention'] as String? ?? '',
      localImagePath: data['localImagePath'] as String?,
      scannedAt: (data['scannedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      language: data['language'] as String? ?? 'en',
    );
  }

  // ── toFirestore ──────────────────────────────────────────────────────────
  Map<String, dynamic> toFirestore() {
    return {
      'plantName': plantName,
      'diseaseName': diseaseName,
      'severity': severity,
      'symptoms': symptoms,
      'treatment': treatment,
      'prevention': prevention,
      if (localImagePath != null) 'localImagePath': localImagePath,
      'scannedAt': Timestamp.fromDate(scannedAt),
      'language': language,
    };
  }

  @override
  List<Object?> get props => [
        id,
        plantName,
        diseaseName,
        severity,
        symptoms,
        treatment,
        prevention,
        localImagePath,
        scannedAt,
        language,
      ];
}
