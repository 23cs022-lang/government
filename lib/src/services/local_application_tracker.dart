import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 📊 Application status for a scheme
enum ApplicationStatus {
  notStarted,
  documentsReady,
  applied,
  underReview,
  approved,
  rejected,
}

class ApplicationProgress {
  final String schemeId;
  final ApplicationStatus status;
  final DateTime updatedAt;

  ApplicationProgress({
    required this.schemeId,
    required this.status,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'schemeId': schemeId,
    'status': status.index,
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory ApplicationProgress.fromJson(Map<String, dynamic> json) {
    return ApplicationProgress(
      schemeId: json['schemeId'],
      status: ApplicationStatus.values[json['status']],
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  String get statusLabel {
    switch (status) {
      case ApplicationStatus.notStarted:
        return 'Not Started';
      case ApplicationStatus.documentsReady:
        return 'Documents Ready';
      case ApplicationStatus.applied:
        return 'Applied';
      case ApplicationStatus.underReview:
        return 'Under Review';
      case ApplicationStatus.approved:
        return 'Approved';
      case ApplicationStatus.rejected:
        return 'Rejected';
    }
  }

  int get stepIndex => status.index;
}

/// 📋 Application Tracker Service
class ApplicationTrackerService {
  static const _key = 'govconnect_applications';
  Map<String, ApplicationProgress> _applications = {};

  Map<String, ApplicationProgress> get applications =>
      Map.unmodifiable(_applications);

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString(_key);
    if (stored != null) {
      final map = jsonDecode(stored) as Map<String, dynamic>;
      _applications = map.map(
        (key, value) =>
            MapEntry(key, ApplicationProgress.fromJson(value)),
      );
    }
  }

  ApplicationProgress? getProgress(String schemeId) =>
      _applications[schemeId];

  bool hasApplied(String schemeId) => _applications.containsKey(schemeId);

  List<ApplicationProgress> getAllApplications() =>
      _applications.values.toList()
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

  Future<void> updateStatus(
      String schemeId, ApplicationStatus status) async {
    _applications[schemeId] = ApplicationProgress(
      schemeId: schemeId,
      status: status,
      updatedAt: DateTime.now(),
    );
    await _save();
  }

  Future<void> advanceStep(String schemeId) async {
    final current = _applications[schemeId];
    final currentIndex = current?.status.index ?? -1;
    if (currentIndex < ApplicationStatus.approved.index) {
      await updateStatus(
        schemeId,
        ApplicationStatus.values[currentIndex + 1],
      );
    }
  }

  Future<void> removeApplication(String schemeId) async {
    _applications.remove(schemeId);
    await _save();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final map = _applications.map(
      (key, value) => MapEntry(key, value.toJson()),
    );
    await prefs.setString(_key, jsonEncode(map));
  }
}

/// Riverpod providers
final applicationTrackerProvider =
    Provider<ApplicationTrackerService>((ref) {
  return ApplicationTrackerService();
});
