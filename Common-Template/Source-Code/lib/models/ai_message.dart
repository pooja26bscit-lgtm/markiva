import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import 'heritage_book.dart';

enum AiMessageRole { user, assistant }

enum AiMessageKind { general, wordMeaning, bookDoubt, scannedPage }

class AiVisualCard {
  const AiVisualCard({
    required this.style,
    required this.accentColor,
    required this.secondaryColor,
    required this.title,
    required this.caption,
    this.variant = 0,
  });

  final HeritageArtworkStyle style;
  final Color accentColor;
  final Color secondaryColor;
  final String title;
  final String caption;
  final int variant;
}

class AiCitation {
  const AiCitation({
    required this.bookId,
    required this.bookTitle,
    required this.pageNumber,
    required this.chapterTitle,
  });

  final String bookId;
  final String bookTitle;
  final int pageNumber;
  final String chapterTitle;
}

class AiChatMessage {
  const AiChatMessage({
    required this.id,
    required this.role,
    required this.kind,
    required this.text,
    required this.timestamp,
    this.title,
    this.pronunciation,
    this.partOfSpeech,
    this.exampleUsage,
    this.highlights = const [],
    this.visual,
    this.citation,
    this.attachedImageBytes,
    this.attachedImageLabel,
    this.relatedTopics = const [],
  });

  final String id;
  final AiMessageRole role;
  final AiMessageKind kind;
  final String text;
  final DateTime timestamp;
  final String? title;
  final String? pronunciation;
  final String? partOfSpeech;
  final String? exampleUsage;
  final List<String> highlights;
  final AiVisualCard? visual;
  final AiCitation? citation;
  final Uint8List? attachedImageBytes;
  final String? attachedImageLabel;
  final List<String> relatedTopics;
}
