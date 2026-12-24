import 'package:material_ui/material_ui.dart';

import '../core/storage/local_store.dart';
import '../data/heritage_library_data.dart';
import '../models/bookmark_entry.dart';
import '../models/heritage_book.dart';
import '../models/reader_settings.dart';

class TopicReference {
  const TopicReference({
    required this.topic,
    required this.book,
    required this.page,
  });

  final String topic;
  final HeritageBook book;
  final BookPageContent page;
}

class MarkivaController extends ChangeNotifier {
  MarkivaController({
    LocalStore? store,
    List<HeritageBook>? books,
  })  : _store = store ?? LocalStore(),
        _books = books ?? heritageLibraryBooks;

  final LocalStore _store;
  final List<HeritageBook> _books;

  final List<BookmarkEntry> _bookmarks = [];
  final Map<String, int> _lastPages = {};
  final Map<String, Set<int>> _readPages = {};
  ReaderSettings _settings = const ReaderSettings();
  bool _initialized = false;

  bool get initialized => _initialized;
  List<HeritageBook> get books => List.unmodifiable(_books);
  List<BookmarkEntry> get bookmarks => List.unmodifiable(_bookmarks);
  ReaderSettings get settings => _settings;

  Future<void> load() async {
    final loadedBookmarks = await _store.loadBookmarks();
    final loadedLastPages = await _store.loadLastPages();
    final loadedReadPages = await _store.loadReadPages();
    final loadedSettings = await _store.loadSettings();

    _bookmarks
      ..clear()
      ..addAll(loadedBookmarks);
    _bookmarks.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    _lastPages
      ..clear()
      ..addAll(loadedLastPages);
    _readPages
      ..clear()
      ..addAll(loadedReadPages);
    _settings = loadedSettings;

    // Seed one helpful starter bookmark on a brand-new install so the user
    // immediately understands how Markiva anchors interesting heritage topics.
    if (_bookmarks.isEmpty && _lastPages.isEmpty && _readPages.isEmpty) {
      final firstBook = _books.first;
      final firstPage = firstBook.pages.first;
      _bookmarks.add(
        BookmarkEntry(
          id: _bookmarkId(firstBook.id, firstPage.pageNumber),
          bookId: firstBook.id,
          bookTitle: firstBook.title,
          category: firstBook.category,
          pageNumber: firstPage.pageNumber,
          chapterTitle: firstPage.chapterTitle,
          topic: firstPage.keyTopics.first,
          topics: firstPage.keyTopics,
          excerpt: firstPage.highlightExcerpt,
          note:
              'Great example of cooling civic architecture built into the desert.',
          createdAt: DateTime.now(),
          isAutoSuggested: true,
        ),
      );
      _lastPages[firstBook.id] = 1;
      _readPages[firstBook.id] = {1};
      await _store.saveBookmarks(_bookmarks);
      await _store.saveLastPages(_lastPages);
      await _store.saveReadPages(_readPages);
    }

    _initialized = true;
    notifyListeners();
  }

  HeritageBook? findBook(String bookId) {
    for (final book in _books) {
      if (book.id == bookId) return book;
    }
    return null;
  }

  int lastPageFor(String bookId) => _lastPages[bookId] ?? 1;

  Set<int> readPagesFor(String bookId) =>
      Set.unmodifiable(_readPages[bookId] ?? const <int>{});

  double progressFor(HeritageBook book) {
    final readCount = _readPages[book.id]?.length ?? 0;
    if (book.totalPages == 0) return 0;
    return (readCount / book.totalPages).clamp(0.0, 1.0);
  }

  HeritageBook? get continueReadingBook {
    if (_lastPages.isEmpty) return _books.first;
    final lastId = _lastPages.keys.last;
    return findBook(lastId) ?? _books.first;
  }

  int bookmarkCountFor(String bookId) =>
      _bookmarks.where((entry) => entry.bookId == bookId).length;

  BookmarkEntry? bookmarkFor(String bookId, int pageNumber) {
    final id = _bookmarkId(bookId, pageNumber);
    for (final entry in _bookmarks) {
      if (entry.id == id) return entry;
    }
    return null;
  }

  bool isPageBookmarked(String bookId, int pageNumber) =>
      bookmarkFor(bookId, pageNumber) != null;

  List<String> get allTopics {
    final topics = <String>{};
    for (final book in _books) {
      for (final page in book.pages) {
        topics.addAll(page.keyTopics);
      }
    }
    for (final bookmark in _bookmarks) {
      topics.addAll(bookmark.topics);
      topics.add(bookmark.topic);
    }
    final sorted = topics.where((t) => t.trim().isNotEmpty).toList()..sort();
    return sorted;
  }

  List<String> get bookmarkedTopics {
    final topics = <String>{};
    for (final bookmark in _bookmarks) {
      topics.add(bookmark.topic);
      topics.addAll(bookmark.topics);
    }
    final sorted = topics.where((t) => t.trim().isNotEmpty).toList()..sort();
    return sorted;
  }

  List<TopicReference> referencesForTopic(String topic) {
    final q = topic.trim().toLowerCase();
    final results = <TopicReference>[];
    for (final book in _books) {
      for (final page in book.pages) {
        final match = page.keyTopics.any((t) => t.toLowerCase() == q);
        if (match) {
          results.add(TopicReference(topic: topic, book: book, page: page));
        }
      }
    }
    return results;
  }

  List<BookmarkEntry> filterBookmarks({
    String query = '',
    String category = 'All',
    String topic = 'All',
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    return _bookmarks.where((entry) {
      final matchesCategory = category == 'All' || entry.category == category;
      final matchesTopic = topic == 'All' ||
          entry.topic == topic ||
          entry.topics.contains(topic);
      final matchesQuery = normalizedQuery.isEmpty ||
          entry.bookTitle.toLowerCase().contains(normalizedQuery) ||
          entry.chapterTitle.toLowerCase().contains(normalizedQuery) ||
          entry.topic.toLowerCase().contains(normalizedQuery) ||
          entry.topics.any((t) => t.toLowerCase().contains(normalizedQuery)) ||
          entry.excerpt.toLowerCase().contains(normalizedQuery) ||
          entry.note.toLowerCase().contains(normalizedQuery) ||
          'page ${entry.pageNumber}'.contains(normalizedQuery);
      return matchesCategory && matchesTopic && matchesQuery;
    }).toList();
  }

  /// Marks a page as visited/read and optionally lets Markiva auto-bookmark
  /// featured cultural-heritage topic pages when the setting is enabled.
  /// Returns the auto-created [BookmarkEntry] if one was added.
  Future<BookmarkEntry?> recordPageRead(
    HeritageBook book,
    int pageNumber, {
    bool allowAutoBookmark = true,
  }) async {
    final clampedPage = pageNumber.clamp(1, book.totalPages);
    // Re-insert so iteration order reflects most recently opened book.
    _lastPages.remove(book.id);
    _lastPages[book.id] = clampedPage;
    final visited = _readPages.putIfAbsent(book.id, () => <int>{});
    final isFirstVisit = visited.add(clampedPage);

    BookmarkEntry? createdAuto;
    final page = book.pageAt(clampedPage);
    if (allowAutoBookmark &&
        isFirstVisit &&
        _settings.autoBookmarkKeyPages &&
        page.isFeaturedTopicPage &&
        !isPageBookmarked(book.id, clampedPage)) {
      createdAuto = BookmarkEntry(
        id: _bookmarkId(book.id, clampedPage),
        bookId: book.id,
        bookTitle: book.title,
        category: book.category,
        pageNumber: clampedPage,
        chapterTitle: page.chapterTitle,
        topic: page.keyTopics.first,
        topics: page.keyTopics,
        excerpt: page.highlightExcerpt,
        note: 'Auto-saved by Markiva while reading this featured heritage topic.',
        createdAt: DateTime.now(),
        isAutoSuggested: true,
      );
      _bookmarks.insert(0, createdAuto);
      await _store.saveBookmarks(_bookmarks);
    }

    await _store.saveLastPages(_lastPages);
    await _store.saveReadPages(_readPages);
    notifyListeners();
    return createdAuto;
  }

  Future<BookmarkEntry> saveBookmark({
    required HeritageBook book,
    required BookPageContent page,
    required String topic,
    required List<String> topics,
    required String excerpt,
    required String note,
    bool isAutoSuggested = false,
  }) async {
    final id = _bookmarkId(book.id, page.pageNumber);
    final cleanedTopic = topic.trim().isEmpty
        ? (page.keyTopics.isNotEmpty ? page.keyTopics.first : 'Heritage')
        : topic.trim();
    final cleanedTopics = <String>{
      cleanedTopic,
      ...topics.map((t) => t.trim()).where((t) => t.isNotEmpty),
    }.toList();

    final entry = BookmarkEntry(
      id: id,
      bookId: book.id,
      bookTitle: book.title,
      category: book.category,
      pageNumber: page.pageNumber,
      chapterTitle: page.chapterTitle,
      topic: cleanedTopic,
      topics: cleanedTopics,
      excerpt: excerpt.trim().isEmpty ? page.highlightExcerpt : excerpt.trim(),
      note: note.trim(),
      createdAt: DateTime.now(),
      isAutoSuggested: isAutoSuggested,
    );

    _bookmarks.removeWhere((item) => item.id == id);
    _bookmarks.insert(0, entry);
    await _store.saveBookmarks(_bookmarks);
    notifyListeners();
    return entry;
  }

  Future<void> removeBookmark(String id) async {
    _bookmarks.removeWhere((entry) => entry.id == id);
    await _store.saveBookmarks(_bookmarks);
    notifyListeners();
  }

  Future<void> removeBookmarkForPage(String bookId, int pageNumber) async {
    await removeBookmark(_bookmarkId(bookId, pageNumber));
  }

  Future<void> updateSettings(ReaderSettings next) async {
    _settings = next;
    await _store.saveSettings(next);
    notifyListeners();
  }

  Future<void> clearAllBookmarks() async {
    _bookmarks.clear();
    await _store.saveBookmarks(_bookmarks);
    notifyListeners();
  }

  Future<void> resetReadingProgress() async {
    _lastPages.clear();
    _readPages.clear();
    await _store.saveLastPages(_lastPages);
    await _store.saveReadPages(_readPages);
    notifyListeners();
  }

  String exportBookmarksText() {
    if (_bookmarks.isEmpty) {
      return 'No Markiva bookmarks saved yet.';
    }
    final buffer = StringBuffer('Markiva Cultural Heritage Bookmarks\n');
    buffer.writeln('====================================\n');
    for (final entry in _bookmarks) {
      buffer.writeln(
          '• ${entry.bookTitle} — Page ${entry.pageNumber}: ${entry.chapterTitle}');
      buffer.writeln('  Topic: ${entry.topic} (${entry.category})');
      if (entry.excerpt.isNotEmpty) {
        buffer.writeln('  Excerpt: "${entry.excerpt}"');
      }
      if (entry.note.isNotEmpty) {
        buffer.writeln('  Note: ${entry.note}');
      }
      buffer.writeln();
    }
    return buffer.toString().trim();
  }

  int get totalPagesRead {
    var count = 0;
    for (final pages in _readPages.values) {
      count += pages.length;
    }
    return count;
  }

  int get totalAvailablePages {
    var count = 0;
    for (final book in _books) {
      count += book.totalPages;
    }
    return count;
  }

  String _bookmarkId(String bookId, int pageNumber) => '${bookId}_p$pageNumber';
}
