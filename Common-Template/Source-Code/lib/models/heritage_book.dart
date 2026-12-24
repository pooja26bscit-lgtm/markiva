import 'package:material_ui/material_ui.dart';

enum CoverMotif { arch, loom, wave, scroll, compass }

enum HeritageArtworkStyle {
  stepwell,
  relief,
  tilework,
  stoneWall,
  timber,
  cliff,
  silk,
  kente,
  andean,
  indigo,
  carpet,
  raga,
  kora,
  gamelan,
  flamenco,
  noh,
  fables,
  celtic,
  stars,
  inuit,
  caravan,
  pepper,
  fermentation,
  nixtamal,
  mezze,
  injera,
  atlas,
  festival,
  manuscript,
  landscape,
}

class BookPicture {
  const BookPicture({
    required this.style,
    required this.caption,
    required this.subject,
    this.variant = 0,
  });

  final HeritageArtworkStyle style;
  final String caption;
  final String subject;
  final int variant;
}

class BookSection {
  const BookSection({
    required this.heading,
    required this.paragraphs,
    this.picture,
    this.pullQuote,
  });

  final String heading;
  final List<String> paragraphs;
  final BookPicture? picture;
  final String? pullQuote;
}

class BookPageContent {
  const BookPageContent({
    required this.pageNumber,
    required this.chapterTitle,
    required this.sectionSubtitle,
    required this.eraLabel,
    required this.regionLabel,
    required this.paragraphs,
    required this.keyTopics,
    required this.highlightExcerpt,
    this.isFeaturedTopicPage = false,
    this.sections = const [],
    this.pictures = const [],
    this.chapterLead,
    this.closingReflection,
  });

  final int pageNumber;
  final String chapterTitle;
  final String sectionSubtitle;
  final String eraLabel;
  final String regionLabel;
  final List<String> paragraphs;
  final List<String> keyTopics;
  final String highlightExcerpt;
  final bool isFeaturedTopicPage;
  final List<BookSection> sections;
  final List<BookPicture> pictures;
  final String? chapterLead;
  final String? closingReflection;

  List<BookSection> get contentSections =>
      sections.isNotEmpty
          ? sections
          : [
              BookSection(
                heading: chapterTitle,
                paragraphs: paragraphs,
                picture: pictures.isNotEmpty ? pictures.first : null,
              ),
            ];

  List<BookPicture> get allPictures {
    if (pictures.isNotEmpty) return pictures;
    final fromSections = sections
        .map((section) => section.picture)
        .whereType<BookPicture>()
        .toList();
    if (fromSections.isNotEmpty) return fromSections;
    return const [];
  }
}

class HeritageBook {
  const HeritageBook({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.author,
    required this.category,
    required this.region,
    required this.era,
    required this.description,
    required this.accentColor,
    required this.secondaryColor,
    required this.motif,
    required this.pages,
    this.preface = '',
    this.editionNote = '',
  });

  final String id;
  final String title;
  final String subtitle;
  final String author;
  final String category;
  final String region;
  final String era;
  final String description;
  final Color accentColor;
  final Color secondaryColor;
  final CoverMotif motif;
  final List<BookPageContent> pages;
  final String preface;
  final String editionNote;

  int get totalPages => pages.length;

  int get totalWords => pages.fold(
        0,
        (sum, page) =>
            sum +
            page.contentSections.fold(
              0,
              (sectionSum, section) =>
                  sectionSum +
                  section.paragraphs.fold(
                    0,
                    (paragraphSum, text) =>
                        paragraphSum + text.trim().split(RegExp(r'\s+')).length,
                  ),
            ),
      );

  int get totalPictures => pages.fold(
        0,
        (sum, page) =>
            sum +
            page.contentSections
                .where((section) => section.picture != null)
                .length,
      );

  BookPageContent pageAt(int pageNumber) {
    final index = (pageNumber - 1).clamp(0, pages.length - 1);
    return pages[index];
  }
}
