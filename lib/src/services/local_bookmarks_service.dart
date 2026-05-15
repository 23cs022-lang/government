import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 🔖 Local Bookmarks Service - Persists bookmarks via SharedPreferences
class BookmarksService {
  static const _key = 'govconnect_bookmarks';
  List<String> _bookmarkedIds = [];

  List<String> get bookmarkedIds => List.unmodifiable(_bookmarkedIds);

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(_key);
    _bookmarkedIds = stored ?? [];
  }

  bool isBookmarked(String schemeId) => _bookmarkedIds.contains(schemeId);

  Future<void> toggle(String schemeId) async {
    if (_bookmarkedIds.contains(schemeId)) {
      _bookmarkedIds.remove(schemeId);
    } else {
      _bookmarkedIds.add(schemeId);
    }
    await _save();
  }

  Future<void> add(String schemeId) async {
    if (!_bookmarkedIds.contains(schemeId)) {
      _bookmarkedIds.add(schemeId);
      await _save();
    }
  }

  Future<void> remove(String schemeId) async {
    _bookmarkedIds.remove(schemeId);
    await _save();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, _bookmarkedIds);
  }
}

/// Riverpod providers
final bookmarksServiceProvider = Provider<BookmarksService>((ref) {
  return BookmarksService();
});

final bookmarkedIdsProvider = StateProvider<List<String>>((ref) {
  return ref.read(bookmarksServiceProvider).bookmarkedIds;
});
