import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/bookmark_entry.dart';
import '../../models/reader_settings.dart';

class LocalStore {
  static const String _bookmarksKey = 'markiva_bookmarks_v1';
  static const String _progressKey = 'markiva_progress_v1';
  static const String _readPagesKey = 'markiva_read_pages_v1';
  static const String _settingsKey = 'markiva_settings_v1';

  LocalStore({String? userId})
      : _scope = (userId == null || userId.isEmpty)
            ? ''
            : '${sha256.convert(utf8.encode(userId)).toString().substring(0, 16)}_';

  final String _scope;

  SharedPreferences? _prefs;

  String _key(String name) => '$_scope$name';

  Future<SharedPreferences> _instance() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  Future<List<BookmarkEntry>> loadBookmarks() async {
    final prefs = await _instance();
    final raw = prefs.getString(_key(_bookmarksKey));
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw);
    if (decoded is! List) return [];
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(BookmarkEntry.fromJson)
        .toList();
  }

  Future<void> saveBookmarks(List<BookmarkEntry> bookmarks) async {
    final prefs = await _instance();
    final encoded = jsonEncode(bookmarks.map((b) => b.toJson()).toList());
    await prefs.setString(_key(_bookmarksKey), encoded);
  }

  Future<Map<String, int>> loadLastPages() async {
    final prefs = await _instance();
    final raw = prefs.getString(_key(_progressKey));
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw);
    if (decoded is! Map) return {};
    return decoded.map(
      (key, value) => MapEntry(key.toString(), (value as num).toInt()),
    );
  }

  Future<void> saveLastPages(Map<String, int> pages) async {
    final prefs = await _instance();
    await prefs.setString(_key(_progressKey), jsonEncode(pages));
  }

  Future<Map<String, Set<int>>> loadReadPages() async {
    final prefs = await _instance();
    final raw = prefs.getString(_key(_readPagesKey));
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw);
    if (decoded is! Map) return {};
    return decoded.map((key, value) {
      final list = value is List
          ? value.map((item) => (item as num).toInt()).toSet()
          : <int>{};
      return MapEntry(key.toString(), list);
    });
  }

  Future<void> saveReadPages(Map<String, Set<int>> readPages) async {
    final prefs = await _instance();
    final serializable = readPages.map(
      (key, value) => MapEntry(key, value.toList()..sort()),
    );
    await prefs.setString(_key(_readPagesKey), jsonEncode(serializable));
  }

  Future<ReaderSettings> loadSettings() async {
    final prefs = await _instance();
    final raw = prefs.getString(_key(_settingsKey));
    if (raw == null || raw.isEmpty) return const ReaderSettings();
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) return const ReaderSettings();
    return ReaderSettings.fromJson(decoded);
  }

  Future<void> saveSettings(ReaderSettings settings) async {
    final prefs = await _instance();
    await prefs.setString(_key(_settingsKey), jsonEncode(settings.toJson()));
  }

  Future<void> clearAll() async {
    final prefs = await _instance();
    for (final key in [
      _bookmarksKey,
      _progressKey,
      _readPagesKey,
      _settingsKey,
    ]) {
      await prefs.remove(_key(key));
    }
  }
}
