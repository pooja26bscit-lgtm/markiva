import 'package:flutter_test/flutter_test.dart';
import 'package:markiva/data/heritage_book_manuscripts.dart';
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

  test('every book is a full-length illustrated volume', () {
    expect(heritageLibraryBooks.length, equals(6));
    for (final book in heritageLibraryBooks) {
      expect(book.preface, isNotEmpty, reason: 'Missing preface for ${book.title}');
      expect(book.editionNote, isNotEmpty);
      expect(book.totalPages, greaterThanOrEqualTo(5));
      expect(
        book.totalWords,
        greaterThanOrEqualTo(2000),
        reason: '${book.title} is too short: ${book.totalWords} words',
      );
      expect(book.totalPictures, equals(book.pages.length * 4));
      for (final page in book.pages) {
        expect(page.contentSections.length, equals(4));
        expect(page.chapterLead, isNotEmpty);
        expect(page.closingReflection, isNotEmpty);
        expect(page.contentPictures.length, equals(4));
        for (final section in page.contentSections) {
          expect(section.paragraphs.length, greaterThanOrEqualTo(2));
          final picture = section.picture;
          expect(picture, isNotNull);
          expect(picture!.caption, isNotEmpty);
          expect(picture.subject, isNotEmpty);
          expect(picture.caption, isNot(equals(picture.subject)));
        }
      }
    }
  });

  test('every chapter manuscript has a matching illustrated chapter', () {
    final titles = heritageLibraryBooks
        .expand((book) => book.pages)
        .map((page) => page.chapterTitle)
        .toSet();
    expect(chapterManuscripts.keys.toSet(), equals(titles));
    expect(chapterGenres.keys.toSet(), equals(titles));
  });
}
