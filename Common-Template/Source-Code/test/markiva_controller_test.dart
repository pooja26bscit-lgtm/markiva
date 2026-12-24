import 'package:flutter_test/flutter_test.dart';
import 'package:markiva/core/storage/local_store.dart';
import 'package:markiva/state/markiva_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('loads library and seeds a starter bookmark on first run', () async {
    final controller = MarkivaController(store: LocalStore(userId: 'user-one'));
    await controller.load();
    expect(controller.initialized, isTrue);
    expect(controller.books, isNotEmpty);
    expect(controller.bookmarks, hasLength(1));
    expect(controller.allTopics, isNotEmpty);
  });

  test('per-user stores keep bookmarks separate', () async {
    final first = MarkivaController(store: LocalStore(userId: 'alice'));
    await first.load();
    final second = MarkivaController(store: LocalStore(userId: 'bob'));
    await second.load();
    expect(first.bookmarks, hasLength(1));
    expect(second.bookmarks, hasLength(1));

    final book = first.books.first;
    await first.saveBookmark(
      book: book,
      page: book.pages[1],
      topic: 'Private Topic',
      topics: book.pages[1].keyTopics,
      excerpt: book.pages[1].highlightExcerpt,
      note: 'Alice only',
    );
    expect(first.filterBookmarks(query: 'Alice only'), hasLength(1));
    expect(second.filterBookmarks(query: 'Alice only'), isEmpty);
  });
}
