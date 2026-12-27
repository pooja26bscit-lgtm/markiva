import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:markiva/data/heritage_library_data.dart';
import 'package:markiva/models/ai_message.dart';
import 'package:markiva/services/markiva_ai_agent.dart';

void main() {
  late MarkivaAiAgent agent;

  setUp(() {
    agent = MarkivaAiAgent(books: heritageLibraryBooks);
  });

  test('explains unfamiliar heritage word with visual guide and citation', () {
    final reply = agent.answer(prompt: 'What does zellige mean?');

    expect(reply.role, AiMessageRole.assistant);
    expect(reply.kind, AiMessageKind.wordMeaning);
    expect(reply.title, contains('Zellige'));
    expect(reply.pronunciation, isNotNull);
    expect(reply.exampleUsage, isNotNull);
    expect(reply.visual, isNotNull);
    expect(reply.citation?.bookId, 'stones-that-remember');
    expect(reply.citation?.pageNumber, 3);
  });

  test('clarifies book doubt by matching chapter content and attaching image', () {
    final reply = agent.answer(
      prompt: 'Why do stepwells stay cool in desert towns?',
    );

    expect(reply.role, AiMessageRole.assistant);
    expect(reply.kind, AiMessageKind.bookDoubt);
    expect(reply.citation?.bookId, 'stones-that-remember');
    expect(reply.citation?.pageNumber, 1);
    expect(reply.visual, isNotNull);
  });

  test('handles scanned textbook page with question and visual diagram', () {
    final fakeBytes = Uint8List.fromList([1, 2, 3, 4]);
    final reply = agent.answer(
      prompt: 'Explain nixtamalization',
      scannedImageBytes: fakeBytes,
      scannedImageLabel: 'page_scan.jpg',
    );

    expect(reply.kind, AiMessageKind.scannedPage);
    expect(reply.title, contains('Nixtamalization'));
    expect(reply.visual, isNotNull);
    expect(reply.citation?.bookId, 'spice-and-grain-ledger');
    expect(reply.citation?.pageNumber, 3);
  });

  test('prompts clearly when image is scanned without text', () {
    final fakeBytes = Uint8List.fromList([9, 8, 7]);
    final reply = agent.answer(
      prompt: '',
      scannedImageBytes: fakeBytes,
      scannedImageLabel: 'camera_page.jpg',
    );

    expect(reply.kind, AiMessageKind.scannedPage);
    expect(reply.highlights.join(' ').toLowerCase(), contains('offline'));
    expect(reply.visual, isNotNull);
  });

  test('glossary search filters by keyword and category', () {
    final matches = agent.searchGlossary('shibori', category: 'Textiles & Crafts');
    expect(matches.length, 1);
    expect(matches.first.term, 'Shibori');
  });
}
