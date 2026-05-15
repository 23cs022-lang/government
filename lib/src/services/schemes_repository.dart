import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/local_schemes_data.dart';
import '../models/models.dart';

/// 📋 Government Schemes Repository - Offline-First
/// Uses local data by default. Can be swapped to Firestore for production.
class SchemesRepository {
  List<GovernmentScheme>? _cachedSchemes;

  /// Get all schemes
  List<GovernmentScheme> getAllSchemes() {
    _cachedSchemes ??= LocalSchemesData.getAllSchemes();
    return _cachedSchemes!.where((s) => s.isActive).toList();
  }

  /// Get schemes by category
  List<GovernmentScheme> getSchemesByCategory(String category) {
    if (category == 'All') return getAllSchemes();
    return getAllSchemes()
        .where((s) => s.category == category)
        .toList();
  }

  /// Get schemes by state (null state = central scheme, available everywhere)
  List<GovernmentScheme> getSchemesByState(String? state) {
    if (state == null) return getAllSchemes();
    return getAllSchemes()
        .where((s) => s.state == null || s.state == state)
        .toList();
  }

  /// Get ONLY state-specific schemes for a given state
  List<GovernmentScheme> getOnlyStateSpecificSchemes(String state) {
    return getAllSchemes()
        .where((s) => s.state == state)
        .toList();
  }

  /// Search schemes by query
  List<GovernmentScheme> searchSchemes(String query) {
    final lowerQuery = query.toLowerCase().trim();
    if (lowerQuery.isEmpty) return getAllSchemes();
    return getAllSchemes()
        .where((s) =>
            s.name.toLowerCase().contains(lowerQuery) ||
            s.description.toLowerCase().contains(lowerQuery) ||
            s.category.toLowerCase().contains(lowerQuery) ||
            s.ministry.toLowerCase().contains(lowerQuery))
        .toList();
  }

  /// Get scheme by ID
  GovernmentScheme? getSchemeById(String schemeId) {
    try {
      return getAllSchemes().firstWhere((s) => s.id == schemeId);
    } catch (_) {
      return null;
    }
  }

  /// Get schemes with upcoming deadlines (sorted by nearest)
  List<GovernmentScheme> getSchemesWithDeadlines() {
    final now = DateTime.now();
    return getAllSchemes()
        .where((s) => s.deadline != null && s.deadline!.isAfter(now))
        .toList()
      ..sort((a, b) => a.deadline!.compareTo(b.deadline!));
  }

  /// Get recommended schemes based on user type
  List<GovernmentScheme> getRecommendedSchemes({String? userType, String? state}) {
    var schemes = getAllSchemes();

    // Filter by state if provided
    if (state != null) {
      schemes = schemes
          .where((s) => s.state == null || s.state == state)
          .toList();
    }

    // Filter by user type relevance
    if (userType != null) {
      final keywords = _userTypeKeywords[userType.toLowerCase()] ?? [];
      if (keywords.isNotEmpty) {
        schemes = schemes.where((s) {
          final text = '${s.name} ${s.description} ${s.category}'.toLowerCase();
          return keywords.any((k) => text.contains(k));
        }).toList();
      }
    }

    return schemes.take(6).toList();
  }

  /// Get unique categories
  List<String> getCategories() => LocalSchemesData.getCategories();

  /// Get unique states
  List<String> getStates() => LocalSchemesData.getStates();

  static final Map<String, List<String>> _userTypeKeywords = {
    'student': ['education', 'scholarship', 'student', 'credit card', 'loan'],
    'farmer': ['agriculture', 'farm', 'crop', 'kisan', 'farming'],
    'jobseeker': ['employment', 'job', 'skill', 'training', 'mudra', 'startup'],
    'startup': ['startup', 'business', 'entrepreneur', 'msme', 'mudra'],
    'women': ['women', 'girl', 'janani', 'ladli', 'sukanya', 'behna'],
  };
}

/// Riverpod providers
final schemesRepositoryProvider = Provider<SchemesRepository>((ref) {
  return SchemesRepository();
});

final allSchemesProvider = Provider<List<GovernmentScheme>>((ref) {
  return ref.read(schemesRepositoryProvider).getAllSchemes();
});

final schemesWithDeadlinesProvider = Provider<List<GovernmentScheme>>((ref) {
  return ref.read(schemesRepositoryProvider).getSchemesWithDeadlines();
});

final categoriesProvider = Provider<List<String>>((ref) {
  return ref.read(schemesRepositoryProvider).getCategories();
});
