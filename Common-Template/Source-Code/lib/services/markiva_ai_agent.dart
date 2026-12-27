import 'dart:typed_data';

import '../data/heritage_glossary_data.dart';
import '../models/ai_message.dart';
import '../models/heritage_book.dart';

class MarkivaAiAgent {
  MarkivaAiAgent({
    required this.books,
    this.glossary = heritageGlossary,
  });

  final List<HeritageBook> books;
  final List<GlossaryEntry> glossary;

  static const Set<String> _stopWords = {
    'the', 'is', 'a', 'an', 'of', 'in', 'to', 'for', 'on', 'and', 'or', 'it',
    'this', 'that', 'with', 'as', 'at', 'by', 'from', 'about', 'what', 'why',
    'how', 'who', 'where', 'when', 'does', 'do', 'did', 'mean', 'meaning',
    'define', 'definition', 'word', 'explain', 'help', 'me', 'understand',
    'can', 'you', 'please', 'tell', 'my', 'doubt', 'page', 'book', 'chapter',
    'are', 'was', 'were', 'be', 'been', 'being', 'have', 'has', 'had', 'not',
    'i', 'we', 'they', 'their', 'its', 'used', 'like', 'some', 'more',
  };

  /// Answers a general doubt, a word-meaning lookup, or a question linked to
  /// a scanned textbook page photo. Always runs cleanly offline using
  /// Markiva's book manuscripts, glossary, and illustrated heritage plates.
  AiChatMessage answer({
    required String prompt,
    HeritageBook? contextBook,
    int? contextPage,
    Uint8List? scannedImageBytes,
    String? scannedImageLabel,
    bool forceWordLookup = false,
  }) {
    final trimmed = prompt.trim();
    final now = DateTime.now();
    final id = 'ai_${now.microsecondsSinceEpoch}';

    if (trimmed.isEmpty && scannedImageBytes != null) {
      return _replyForImageWithoutText(
        id: id,
        now: now,
        contextBook: contextBook,
        contextPage: contextPage,
        imageLabel: scannedImageLabel,
      );
    }

    // 1. Check glossary / word meaning intent first.
    final looksLikeDefinition = forceWordLookup ||
        _isWordMeaningQuestion(trimmed) ||
        trimmed.split(RegExp(r'\s+')).length <= 2;

    final matchedGlossary = _findBestGlossaryMatch(trimmed);
    if (matchedGlossary != null && (looksLikeDefinition || scannedImageBytes != null)) {
      final book = _findBook(matchedGlossary.bookId);
      final chapterTitle = book != null
          ? book.pageAt(matchedGlossary.pageNumber).chapterTitle
          : matchedGlossary.category;
      return AiChatMessage(
        id: id,
        role: AiMessageRole.assistant,
        kind: scannedImageBytes != null
            ? AiMessageKind.scannedPage
            : AiMessageKind.wordMeaning,
        title: matchedGlossary.term,
        pronunciation: matchedGlossary.pronunciation,
        partOfSpeech: matchedGlossary.partOfSpeech,
        text:
            '${matchedGlossary.simpleMeaning}\n\n${matchedGlossary.detailedExplanation}',
        exampleUsage: matchedGlossary.exampleUsage,
        highlights: [
          'Simple meaning: ${matchedGlossary.simpleMeaning}',
          'Found in ${matchedGlossary.bookTitle} (Page ${matchedGlossary.pageNumber})',
        ],
        visual: AiVisualCard(
          style: matchedGlossary.artStyle,
          accentColor: matchedGlossary.accentColor,
          secondaryColor: matchedGlossary.secondaryColor,
          title: 'Visual guide: ${matchedGlossary.term}',
          caption: matchedGlossary.visualCaption,
        ),
        citation: AiCitation(
          bookId: matchedGlossary.bookId,
          bookTitle: matchedGlossary.bookTitle,
          pageNumber: matchedGlossary.pageNumber,
          chapterTitle: chapterTitle,
        ),
        relatedTopics: _relatedTermsFor(matchedGlossary),
        timestamp: now,
      );
    }

    // 2. Search across all heritage books (giving a gentle boost to active page).
    final ranked = _rankBookPages(
      trimmed,
      contextBookId: contextBook?.id,
      contextPage: contextPage,
    );

    if (ranked.isNotEmpty && ranked.first.score >= 2) {
      final best = ranked.first;
      final page = best.book.pageAt(best.pageNumber);
      final picture = page.allPictures.isNotEmpty ? page.allPictures.first : null;
      final visualStyle = picture?.style ?? _fallbackStyleForCategory(best.book.category);
      final visualCaption = picture?.caption ?? page.sectionSubtitle;

      final explanation = _buildBookDoubtExplanation(
        question: trimmed,
        book: best.book,
        page: page,
        isFromScan: scannedImageBytes != null,
        scanLabel: scannedImageLabel,
      );

      final glossaryTip = matchedGlossary != null
          ? 'Word tip — ${matchedGlossary.term}: ${matchedGlossary.simpleMeaning}'
          : null;

      return AiChatMessage(
        id: id,
        role: AiMessageRole.assistant,
        kind: scannedImageBytes != null
            ? AiMessageKind.scannedPage
            : AiMessageKind.bookDoubt,
        title: page.chapterTitle,
        text: explanation,
        highlights: [
          page.highlightExcerpt,
          ?glossaryTip,
          'Era & Region: ${page.eraLabel} · ${page.regionLabel}',
        ],
        visual: AiVisualCard(
          style: visualStyle,
          accentColor: best.book.accentColor,
          secondaryColor: best.book.secondaryColor,
          title: 'Visual aid: ${page.chapterTitle}',
          caption: visualCaption,
          variant: picture?.variant ?? 0,
        ),
        citation: AiCitation(
          bookId: best.book.id,
          bookTitle: best.book.title,
          pageNumber: page.pageNumber,
          chapterTitle: page.chapterTitle,
        ),
        relatedTopics: page.keyTopics,
        timestamp: now,
      );
    }

    // 3. Fallback: if a glossary entry partially matched even when phrasing was long.
    if (matchedGlossary != null) {
      final book = _findBook(matchedGlossary.bookId);
      final chapterTitle = book != null
          ? book.pageAt(matchedGlossary.pageNumber).chapterTitle
          : matchedGlossary.category;
      return AiChatMessage(
        id: id,
        role: AiMessageRole.assistant,
        kind: AiMessageKind.wordMeaning,
        title: matchedGlossary.term,
        pronunciation: matchedGlossary.pronunciation,
        partOfSpeech: matchedGlossary.partOfSpeech,
        text:
            '${matchedGlossary.simpleMeaning}\n\n${matchedGlossary.detailedExplanation}',
        exampleUsage: matchedGlossary.exampleUsage,
        visual: AiVisualCard(
          style: matchedGlossary.artStyle,
          accentColor: matchedGlossary.accentColor,
          secondaryColor: matchedGlossary.secondaryColor,
          title: 'Visual guide: ${matchedGlossary.term}',
          caption: matchedGlossary.visualCaption,
        ),
        citation: AiCitation(
          bookId: matchedGlossary.bookId,
          bookTitle: matchedGlossary.bookTitle,
          pageNumber: matchedGlossary.pageNumber,
          chapterTitle: chapterTitle,
        ),
        relatedTopics: _relatedTermsFor(matchedGlossary),
        timestamp: now,
      );
    }

    // 4. Friendly guidance when the term isn't in our offline library yet.
    final fallbackBook = contextBook ?? books.first;
    final fallbackPage = fallbackBook.pageAt(contextPage ?? 1);
    final fallbackPicture = fallbackPage.allPictures.isNotEmpty
        ? fallbackPage.allPictures.first
        : null;

    return AiChatMessage(
      id: id,
      role: AiMessageRole.assistant,
      kind: scannedImageBytes != null
          ? AiMessageKind.scannedPage
          : AiMessageKind.general,
      title: 'Let’s clarify that together',
      text: scannedImageBytes != null
          ? 'I’ve attached your scanned textbook page! Because Markiva runs offline without a cloud OCR server, type the exact tricky word or sentence from the page (for example: "zellige", "stepwell", "kigumi", "raga", or "nixtamalization") and I’ll explain it clearly with a visual diagram.'
          : 'I couldn’t find an exact match for "$trimmed" in Markiva’s offline heritage dictionary yet. Try asking about a topic or word from your books—like "What does zellige mean?", "Why do stepwells stay cool?", "Explain kigumi joinery", or scan a textbook page with your camera and type the confusing line.',
      highlights: [
        'Tip: Switch to "Word Meaning" to browse all ${glossary.length} illustrated heritage terms.',
        'Current chapter: ${fallbackBook.title} — Page ${fallbackPage.pageNumber}: ${fallbackPage.chapterTitle}',
      ],
      visual: AiVisualCard(
        style: fallbackPicture?.style ?? HeritageArtworkStyle.manuscript,
        accentColor: fallbackBook.accentColor,
        secondaryColor: fallbackBook.secondaryColor,
        title: 'Explore: ${fallbackPage.chapterTitle}',
        caption: fallbackPicture?.caption ?? fallbackPage.sectionSubtitle,
      ),
      citation: AiCitation(
        bookId: fallbackBook.id,
        bookTitle: fallbackBook.title,
        pageNumber: fallbackPage.pageNumber,
        chapterTitle: fallbackPage.chapterTitle,
      ),
      relatedTopics: const [
        'Stepwells',
        'Zellige',
        'Kigumi',
        'Kente',
        'Raga',
        'Nixtamalization',
      ],
      timestamp: now,
    );
  }

  AiChatMessage _replyForImageWithoutText({
    required String id,
    required DateTime now,
    required HeritageBook? contextBook,
    required int? contextPage,
    required String? imageLabel,
  }) {
    final activeBook = contextBook ?? books.first;
    final activePage = activeBook.pageAt(contextPage ?? 1);
    final pic = activePage.allPictures.isNotEmpty ? activePage.allPictures.first : null;

    return AiChatMessage(
      id: id,
      role: AiMessageRole.assistant,
      kind: AiMessageKind.scannedPage,
      title: 'Page captured — tell me what’s confusing',
      text:
          'Your textbook photo${imageLabel != null ? ' ($imageLabel)' : ''} is attached above. '
          'Type any unfamiliar word or question from that page below (for example: "What does ${activePage.keyTopics.first.toLowerCase()} mean?" or paste a sentence), and I’ll explain it simply with a visual guide.',
      highlights: [
        'Because this prototype runs 100% offline, typing the tricky word lets me match it accurately without needing internet.',
        'Tap any quick topic chip below to see an illustrated explanation right away.',
      ],
      visual: AiVisualCard(
        style: pic?.style ?? _fallbackStyleForCategory(activeBook.category),
        accentColor: activeBook.accentColor,
        secondaryColor: activeBook.secondaryColor,
        title: 'Visual reference: ${activePage.chapterTitle}',
        caption: pic?.caption ?? activePage.sectionSubtitle,
      ),
      citation: AiCitation(
        bookId: activeBook.id,
        bookTitle: activeBook.title,
        pageNumber: activePage.pageNumber,
        chapterTitle: activePage.chapterTitle,
      ),
      relatedTopics: activePage.keyTopics,
      timestamp: now,
    );
  }

  List<GlossaryEntry> searchGlossary(String query, {String category = 'All'}) {
    final q = query.trim().toLowerCase();
    return glossary.where((entry) {
      final matchesCategory = category == 'All' || entry.category == category;
      if (!matchesCategory) return false;
      if (q.isEmpty) return true;
      return entry.term.toLowerCase().contains(q) ||
          entry.simpleMeaning.toLowerCase().contains(q) ||
          entry.detailedExplanation.toLowerCase().contains(q) ||
          entry.bookTitle.toLowerCase().contains(q) ||
          entry.aliases.any((a) => a.toLowerCase().contains(q));
    }).toList();
  }

  bool _isWordMeaningQuestion(String input) {
    final lower = input.toLowerCase();
    return lower.contains('mean') ||
        lower.contains('define') ||
        lower.contains('definition') ||
        lower.contains('what is a ') ||
        lower.contains('what is an ') ||
        lower.contains('word ') ||
        lower.contains('glossary') ||
        lower.contains('translate');
  }

  GlossaryEntry? _findBestGlossaryMatch(String input) {
    final lower = input.toLowerCase();
    GlossaryEntry? best;
    var bestScore = 0;

    for (final entry in glossary) {
      var score = 0;
      if (entry.matches(input)) {
        score += 12;
      }
      final termLower = entry.term.toLowerCase();
      if (lower.contains(termLower)) {
        score += 8;
      }
      for (final alias in entry.aliases) {
        final a = alias.toLowerCase();
        if (a.length < 3) continue;
        final pattern = RegExp(r'\b' + RegExp.escape(a) + r'\b');
        if (pattern.hasMatch(lower)) {
          score += a.length >= 6 ? 7 : 5;
        }
      }
      if (score > bestScore) {
        bestScore = score;
        best = entry;
      }
    }
    return best;
  }

  List<_RankedPage> _rankBookPages(
    String input, {
    String? contextBookId,
    int? contextPage,
  }) {
    final tokens = _extractKeywords(input);
    final results = <_RankedPage>[];

    for (final book in books) {
      for (final page in book.pages) {
        var score = 0;
        final title = page.chapterTitle.toLowerCase();
        final subtitle = page.sectionSubtitle.toLowerCase();
        final topics = page.keyTopics.map((t) => t.toLowerCase()).join(' ');
        final body = [
          ...page.paragraphs,
          ...page.contentSections.expand((s) => [s.heading, ...s.paragraphs]),
          page.highlightExcerpt,
          page.regionLabel,
          page.eraLabel,
          book.title,
          book.category,
        ].join(' ').toLowerCase();

        for (final token in tokens) {
          if (title.contains(token)) score += 6;
          if (topics.contains(token)) score += 5;
          if (subtitle.contains(token)) score += 3;
          if (body.contains(token)) score += 2;
        }

        if (score > 0 && contextBookId == book.id && contextPage == page.pageNumber) {
          score += 2;
        }

        if (score > 0) {
          results.add(_RankedPage(book: book, pageNumber: page.pageNumber, score: score));
        }
      }
    }

    results.sort((a, b) => b.score.compareTo(a.score));
    return results;
  }

  String _buildBookDoubtExplanation({
    required String question,
    required HeritageBook book,
    required BookPageContent page,
    required bool isFromScan,
    String? scanLabel,
  }) {
    final keywords = _extractKeywords(question);
    final allParagraphs = page.contentSections
        .expand((section) => section.paragraphs)
        .toList();
    if (allParagraphs.isEmpty) {
      allParagraphs.addAll(page.paragraphs);
    }

    final scoredSentences = <MapEntry<String, int>>[];
    for (final para in allParagraphs) {
      for (final rawSentence in para.split(RegExp(r'(?<=[.!?])\s+'))) {
        final s = rawSentence.trim();
        if (s.length < 25) continue;
        final lower = s.toLowerCase();
        var hits = 0;
        for (final kw in keywords) {
          if (lower.contains(kw)) hits++;
        }
        scoredSentences.add(MapEntry(s, hits));
      }
    }

    scoredSentences.sort((a, b) => b.value.compareTo(a.value));
    final picked = scoredSentences
        .take(2)
        .map((e) => e.key)
        .toList();

    final summary = picked.isNotEmpty
        ? picked.join(' ')
        : page.paragraphs.first;

    final prefix = isFromScan
        ? 'From your scanned page${scanLabel != null ? ' ($scanLabel)' : ''}, this connects closely to "${page.chapterTitle}" in ${book.title}:\n\n'
        : 'In "${page.chapterTitle}" (${book.title}, Page ${page.pageNumber}):\n\n';

    return '$prefix$summary\n\nTakeaway: ${page.sectionSubtitle}.';
  }

  List<String> _extractKeywords(String input) {
    final cleaned = input
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\s\-]'), ' ');
    return cleaned
        .split(RegExp(r'\s+'))
        .where((w) => w.length >= 3 && !_stopWords.contains(w))
        .toSet()
        .toList();
  }

  List<String> _relatedTermsFor(GlossaryEntry entry) {
    return glossary
        .where((g) => g.bookId == entry.bookId && g.term != entry.term)
        .take(3)
        .map((g) => g.term.split(' (').first)
        .toList();
  }

  HeritageBook? _findBook(String id) {
    for (final book in books) {
      if (book.id == id) return book;
    }
    return null;
  }

  HeritageArtworkStyle _fallbackStyleForCategory(String category) {
    switch (category) {
      case 'Architecture':
        return HeritageArtworkStyle.stepwell;
      case 'Textiles & Crafts':
        return HeritageArtworkStyle.silk;
      case 'Music & Arts':
        return HeritageArtworkStyle.raga;
      case 'Folklore':
        return HeritageArtworkStyle.fables;
      case 'Culinary':
        return HeritageArtworkStyle.pepper;
      default:
        return HeritageArtworkStyle.manuscript;
    }
  }
}

class _RankedPage {
  const _RankedPage({
    required this.book,
    required this.pageNumber,
    required this.score,
  });

  final HeritageBook book;
  final int pageNumber;
  final int score;
}
