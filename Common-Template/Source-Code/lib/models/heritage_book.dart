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

  int get totalPages => pages.length;

  BookPageContent pageAt(int pageNumber) {
    final index = (pageNumber - 1).clamp(0, pages.length - 1);
    return pages[index];
  }
}
