import 'package:flutter_test/flutter_test.dart';
import 'package:markiva/data/heritage_library_data.dart';
import 'package:markiva/models/heritage_book.dart';

void main() {
  test('world heritage atlas is a full multi-chapter illustrated volume', () {
    final atlas = heritageLibraryBooks.firstWhere(
      (book) => book.id == 'world-heritage-atlas',
    );
    expect(atlas.pages.length, greaterThanOrEqualTo(12));
    expect(atlas.region, contains('Worldwide'));
    for (final page in atlas.pages) {
      expect(page.paragraphs, isNotEmpty);
      expect(page.keyTopics, isNotEmpty);
      expect(page.plateCaptions, isNotEmpty);
      expect(chapterArtwork.containsKey(page.chapterTitle), isTrue);
    }
  });

  test('every chapter in the library maps to a topic-specific illustration',
      () {
    for (final book in heritageLibraryBooks) {
      expect(book.pages, isNotEmpty);
      for (final page in book.pages) {
        expect(
          chapterArtwork[page.chapterTitle],
          isA<HeritageArtworkStyle>(),
          reason: 'Missing illustration for ${page.chapterTitle}',
        );
      }
    }
    expect(chapterArtwork.length, equals(39));
  });
}
