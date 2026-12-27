import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../data/heritage_glossary_data.dart';
import '../../data/heritage_library_data.dart';
import '../../models/ai_message.dart';
import '../../models/heritage_book.dart';
import '../../services/markiva_ai_agent.dart';
import '../../state/markiva_controller.dart';
import '../widgets/heritage_artwork.dart';
import 'book_reader_screen.dart';

enum AiGuideMode { ask, dictionary, scan }

class AiGuideScreen extends StatefulWidget {
  const AiGuideScreen({
    this.contextBook,
    this.contextPage,
    this.initialPrompt,
    this.initialMode = AiGuideMode.ask,
    this.standalone = false,
    super.key,
  });

  final HeritageBook? contextBook;
  final int? contextPage;
  final String? initialPrompt;
  final AiGuideMode initialMode;
  final bool standalone;

  @override
  State<AiGuideScreen> createState() => _AiGuideScreenState();
}

class _AiGuideScreenState extends State<AiGuideScreen> {
  final TextEditingController _promptController = TextEditingController();
  final TextEditingController _dictionarySearchController =
      TextEditingController();
  final TextEditingController _scanNoteController = TextEditingController();
  final ScrollController _chatScrollController = ScrollController();
  final ImagePicker _imagePicker = ImagePicker();

  late AiGuideMode _mode;
  late MarkivaAiAgent _agent;
  final List<AiChatMessage> _messages = [];

  String _selectedDictionaryCategory = 'All';
  Uint8List? _pendingScanBytes;
  String? _pendingScanLabel;
  bool _pendingScanIsSample = false;
  HeritageArtworkStyle? _pendingSampleStyle;
  Color? _pendingSampleAccent;
  Color? _pendingSampleSecondary;
  String? _pendingSampleCaption;
  bool _isPickingImage = false;
  bool _initializedAgent = false;

  @override
  void initState() {
    super.initState();
    _mode = widget.initialMode;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initializedAgent) return;
    _initializedAgent = true;

    final controller = context.read<MarkivaController>();
    _agent = MarkivaAiAgent(books: controller.books);
    _seedWelcomeMessage(controller);

    final initialPrompt = widget.initialPrompt?.trim();
    if (initialPrompt != null && initialPrompt.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _submitPrompt(initialPrompt);
      });
    }
  }

  @override
  void dispose() {
    _promptController.dispose();
    _dictionarySearchController.dispose();
    _scanNoteController.dispose();
    _chatScrollController.dispose();
    super.dispose();
  }

  void _seedWelcomeMessage(MarkivaController controller) {
    final activeBook = widget.contextBook ?? controller.continueReadingBook;
    final activePageNumber = widget.contextPage ??
        (activeBook != null ? controller.lastPageFor(activeBook.id) : 1);
    final activePage = activeBook?.pageAt(activePageNumber);

    _messages.add(
      AiChatMessage(
        id: 'welcome',
        role: AiMessageRole.assistant,
        kind: AiMessageKind.general,
        title: activeBook != null
            ? 'Ask about "${activePage!.chapterTitle}" or any word'
            : 'Meet your Markiva AI Study Guide',
        text: activeBook != null
            ? 'I clarify doubts from ${activeBook.title}, explain tricky cultural-heritage words with pronunciation, and attach visual diagrams so concepts click faster. You can also scan a textbook page with your camera!'
            : 'Ask a doubt about any heritage book, look up a word meaning, or scan a textbook page with your camera to get an illustrated explanation.',
        visual: activeBook != null && activePage != null
            ? AiVisualCard(
                style: activePage.allPictures.isNotEmpty
                    ? activePage.allPictures.first.style
                    : HeritageArtworkStyle.stepwell,
                accentColor: activeBook.accentColor,
                secondaryColor: activeBook.secondaryColor,
                title: 'Visual Guide Ready',
                caption: activePage.sectionSubtitle,
              )
            : null,
        citation: activeBook != null && activePage != null
            ? AiCitation(
                bookId: activeBook.id,
                bookTitle: activeBook.title,
                pageNumber: activePage.pageNumber,
                chapterTitle: activePage.chapterTitle,
              )
            : null,
        relatedTopics: activePage?.keyTopics ??
            const ['Stepwells', 'Zellige', 'Kigumi', 'Raga', 'Nixtamalization'],
        timestamp: DateTime.now(),
      ),
    );
  }

  void _submitPrompt(
    String rawText, {
    bool forceWordLookup = false,
    bool switchToAsk = true,
  }) {
    final text = rawText.trim();
    final hasScan = _pendingScanBytes != null || _pendingScanIsSample;
    if (text.isEmpty && !hasScan) return;

    final scanBytes = _pendingScanBytes;
    final scanLabel = _pendingScanLabel;

    final userMessage = AiChatMessage(
      id: 'u_${DateTime.now().microsecondsSinceEpoch}',
      role: AiMessageRole.user,
      kind: hasScan ? AiMessageKind.scannedPage : AiMessageKind.general,
      text: text.isEmpty ? 'Clarify this scanned textbook page for me.' : text,
      attachedImageBytes: scanBytes,
      attachedImageLabel: scanLabel,
      timestamp: DateTime.now(),
    );

    final reply = _agent.answer(
      prompt: text,
      contextBook: widget.contextBook,
      contextPage: widget.contextPage,
      scannedImageBytes: scanBytes,
      scannedImageLabel: scanLabel,
      forceWordLookup: forceWordLookup,
    );

    setState(() {
      _messages.add(userMessage);
      _messages.add(reply);
      _promptController.clear();
      _scanNoteController.clear();
      _pendingScanBytes = null;
      _pendingScanLabel = null;
      _pendingScanIsSample = false;
      _pendingSampleStyle = null;
      _pendingSampleAccent = null;
      _pendingSampleSecondary = null;
      _pendingSampleCaption = null;
      if (switchToAsk) _mode = AiGuideMode.ask;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_chatScrollController.hasClients) {
        _chatScrollController.animateTo(
          _chatScrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _pickTextbookPage(ImageSource source) async {
    if (_isPickingImage) return;
    setState(() => _isPickingImage = true);
    try {
      final file = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 85,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() {
        _pendingScanBytes = bytes;
        _pendingScanLabel = file.name.isNotEmpty
            ? file.name
            : (source == ImageSource.camera
                ? 'Camera textbook capture'
                : 'Gallery textbook page');
        _pendingScanIsSample = false;
        _pendingSampleStyle = null;
        _mode = AiGuideMode.scan;
      });
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            source == ImageSource.camera
                ? 'Camera unavailable on this device. Try Gallery or Sample Page instead.'
                : 'Could not open image picker. Try a Sample Page instead.',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _isPickingImage = false);
    }
  }

  void _selectSampleScanPage({
    required String label,
    required String sampleText,
    required HeritageArtworkStyle style,
    required Color accent,
    required Color secondary,
    required String caption,
  }) {
    setState(() {
      _pendingScanBytes = null;
      _pendingScanIsSample = true;
      _pendingScanLabel = label;
      _pendingSampleStyle = style;
      _pendingSampleAccent = accent;
      _pendingSampleSecondary = secondary;
      _pendingSampleCaption = caption;
      _scanNoteController.text = sampleText;
      _mode = AiGuideMode.scan;
    });
  }

  void _openCitation(AiCitation citation) {
    final controller = context.read<MarkivaController>();
    final book = controller.findBook(citation.bookId);
    if (book == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            BookReaderScreen(book: book, initialPage: citation.pageNumber),
      ),
    );
  }

  Future<void> _bookmarkCitation(AiChatMessage message) async {
    final citation = message.citation;
    if (citation == null) return;
    final controller = context.read<MarkivaController>();
    final book = controller.findBook(citation.bookId);
    if (book == null) return;
    final page = book.pageAt(citation.pageNumber);
    await controller.saveBookmark(
      book: book,
      page: page,
      topic: message.title ?? page.keyTopics.first,
      topics: page.keyTopics,
      excerpt: message.exampleUsage ?? page.highlightExcerpt,
      note: 'Saved from Markiva AI Guide: ${message.text.split('\n').first}',
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Bookmarked ${book.title} — Page ${page.pageNumber}.',
        ),
      ),
    );
  }

  void _openVisualLightbox(AiVisualCard visual) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        insetPadding: const EdgeInsets.all(20),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HeritageArtwork(
              style: visual.style,
              variant: visual.variant,
              accent: visual.accentColor,
              secondary: visual.secondaryColor,
              caption: visual.caption,
              height: 300,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          visual.title,
                          style: Theme.of(dialogContext)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          visual.caption,
                          style: Theme.of(dialogContext).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('Close'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final content = Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.auto_awesome_rounded,
                      color: scheme.primary, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.contextBook != null
                          ? 'Studying: ${widget.contextBook!.title} (p.${widget.contextPage ?? 1})'
                          : 'AI Study Guide & Scanner',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: scheme.secondary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'On-Device',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: scheme.secondary,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: SegmentedButton<AiGuideMode>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment<AiGuideMode>(
                      value: AiGuideMode.ask,
                      icon: Icon(Icons.forum_outlined, size: 17),
                      label: Text('Ask Doubt'),
                    ),
                    ButtonSegment<AiGuideMode>(
                      value: AiGuideMode.dictionary,
                      icon: Icon(Icons.menu_book_outlined, size: 17),
                      label: Text('Word Meaning'),
                    ),
                    ButtonSegment<AiGuideMode>(
                      value: AiGuideMode.scan,
                      icon: Icon(Icons.document_scanner_outlined, size: 17),
                      label: Text('Scan Page'),
                    ),
                  ],
                  selected: {_mode},
                  onSelectionChanged: (selection) {
                    setState(() => _mode = selection.first);
                  },
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: switch (_mode) {
            AiGuideMode.ask => _buildAskTab(context),
            AiGuideMode.dictionary => _buildDictionaryTab(context),
            AiGuideMode.scan => _buildScanTab(context),
          },
        ),
      ],
    );

    if (!widget.standalone) return content;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Markiva AI Guide'),
      ),
      body: content,
    );
  }

  Widget _buildAskTab(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final quickPrompts = widget.contextBook != null
        ? [
            'What does ${widget.contextBook!.pageAt(widget.contextPage ?? 1).keyTopics.first} mean?',
            'Explain ${widget.contextBook!.pageAt(widget.contextPage ?? 1).chapterTitle}',
            'How does this topic connect to heritage?',
          ]
        : const [
            'What does zellige mean?',
            'Why do stepwells stay cool?',
            'Explain kigumi joinery',
            'Meaning of nixtamalization',
            'How do ragas differ from scales?',
          ];

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            controller: _chatScrollController,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            itemCount: _messages.length,
            itemBuilder: (context, index) =>
                _buildMessageCard(context, _messages[index]),
          ),
        ),
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: quickPrompts.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) => ActionChip(
              avatar: const Icon(Icons.auto_awesome_outlined, size: 15),
              label: Text(quickPrompts[index]),
              onPressed: () => _submitPrompt(quickPrompts[index]),
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            child: Row(
              children: [
                IconButton.filledTonal(
                  tooltip: 'Scan textbook page with camera',
                  onPressed: () => setState(() => _mode = AiGuideMode.scan),
                  icon: const Icon(Icons.camera_alt_outlined),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _promptController,
                    textInputAction: TextInputAction.send,
                    onSubmitted: _submitPrompt,
                    decoration: const InputDecoration(
                      hintText: 'Ask a book doubt or word meaning...',
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  tooltip: 'Ask AI Guide',
                  onPressed: () => _submitPrompt(_promptController.text),
                  style: IconButton.styleFrom(
                    backgroundColor: scheme.primary,
                    foregroundColor: scheme.onPrimary,
                  ),
                  icon: const Icon(Icons.send_rounded),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMessageCard(BuildContext context, AiChatMessage message) {
    final scheme = Theme.of(context).colorScheme;
    final isUser = message.role == AiMessageRole.user;

    if (isUser) {
      return Align(
        alignment: Alignment.centerRight,
        child: Container(
          margin: const EdgeInsets.only(bottom: 14, left: 48),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: scheme.primary,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(18),
              topRight: Radius.circular(18),
              bottomLeft: Radius.circular(18),
              bottomRight: Radius.circular(4),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (message.attachedImageBytes != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(
                    message.attachedImageBytes!,
                    height: 150,
                    width: 220,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
              ] else if (message.attachedImageLabel != null) ...[
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.document_scanner_outlined,
                        size: 15, color: scheme.onPrimary),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        message.attachedImageLabel!,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: scheme.onPrimary.withValues(alpha: 0.9),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
              ],
              Text(
                message.text,
                style: TextStyle(color: scheme.onPrimary, height: 1.45),
              ),
            ],
          ),
        ),
      );
    }

    final badgeLabel = switch (message.kind) {
      AiMessageKind.wordMeaning => 'WORD MEANING',
      AiMessageKind.bookDoubt => 'BOOK DOUBT CLARIFIED',
      AiMessageKind.scannedPage => 'SCANNED PAGE GUIDE',
      AiMessageKind.general => 'MARKIVA AI GUIDE',
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 16, right: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_awesome_rounded,
                    size: 16, color: scheme.primary),
                const SizedBox(width: 6),
                Text(
                  badgeLabel,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: scheme.primary,
                        letterSpacing: 0.9,
                      ),
                ),
                if (message.partOfSpeech != null) ...[
                  const Spacer(),
                  Text(
                    message.partOfSpeech!,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontStyle: FontStyle.italic,
                          color: scheme.onSurface.withValues(alpha: 0.65),
                        ),
                  ),
                ],
              ],
            ),
            if (message.title != null) ...[
              const SizedBox(height: 6),
              Text(
                message.title!,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ],
            if (message.pronunciation != null) ...[
              const SizedBox(height: 2),
              Text(
                'Pronounced: ${message.pronunciation}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: scheme.secondary,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
            const SizedBox(height: 8),
            Text(
              message.text,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(height: 1.55),
            ),
            if (message.exampleUsage != null) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHighest.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Example',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: scheme.onSurface.withValues(alpha: 0.7),
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '“${message.exampleUsage}”',
                      style: const TextStyle(
                        fontStyle: FontStyle.italic,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            if (message.visual != null) ...[
              const SizedBox(height: 12),
              HeritageArtwork(
                style: message.visual!.style,
                variant: message.visual!.variant,
                accent: message.visual!.accentColor,
                secondary: message.visual!.secondaryColor,
                caption: message.visual!.caption,
                height: 168,
                onTap: () => _openVisualLightbox(message.visual!),
              ),
            ],
            if (message.citation != null) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _openCitation(message.citation!),
                    icon: const Icon(Icons.menu_book_outlined, size: 16),
                    label: Text(
                      'Open ${message.citation!.bookTitle} (p.${message.citation!.pageNumber})',
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => _bookmarkCitation(message),
                    icon: const Icon(Icons.bookmark_add_outlined, size: 16),
                    label: const Text('Bookmark'),
                  ),
                ],
              ),
            ],
            if (message.relatedTopics.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: message.relatedTopics
                    .map(
                      (topic) => ActionChip(
                        visualDensity: VisualDensity.compact,
                        label: Text(topic),
                        onPressed: () => _submitPrompt('What does $topic mean?',
                            forceWordLookup: true),
                      ),
                    )
                    .toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDictionaryTab(BuildContext context) {
    final entries = _agent.searchGlossary(
      _dictionarySearchController.text,
      category: _selectedDictionaryCategory,
    );

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: TextField(
            controller: _dictionarySearchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search heritage words (e.g. zellige, vav, raga)...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _dictionarySearchController.text.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _dictionarySearchController.clear();
                        setState(() {});
                      },
                    ),
            ),
          ),
        ),
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: heritageCategories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final cat = heritageCategories[index];
              final selected = _selectedDictionaryCategory == cat;
              return ChoiceChip(
                label: Text(cat),
                selected: selected,
                onSelected: (_) =>
                    setState(() => _selectedDictionaryCategory = cat),
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        Expanded(
          child: entries.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'No matching heritage word yet. Try searching "stepwell", "kente", "gamelan", or "nixtamalization".',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
                  itemCount: entries.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) =>
                      _buildGlossaryCard(context, entries[index]),
                ),
        ),
      ],
    );
  }

  Widget _buildGlossaryCard(BuildContext context, GlossaryEntry entry) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 86,
                  height: 86,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: HeritageArtwork(
                      style: entry.artStyle,
                      accent: entry.accentColor,
                      secondary: entry.secondaryColor,
                      caption: '',
                      height: 86,
                      onTap: () => _openVisualLightbox(
                        AiVisualCard(
                          style: entry.artStyle,
                          accentColor: entry.accentColor,
                          secondaryColor: entry.secondaryColor,
                          title: entry.term,
                          caption: entry.visualCaption,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.term,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      Text(
                        '${entry.pronunciation} · ${entry.partOfSpeech}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: scheme.secondary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        entry.simpleMeaning,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(height: 1.4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                FilledButton.tonalIcon(
                  onPressed: () => _submitPrompt(
                    'What does ${entry.term.split(' (').first} mean?',
                    forceWordLookup: true,
                  ),
                  icon: const Icon(Icons.image_outlined, size: 16),
                  label: const Text('Explain with visual'),
                ),
                TextButton.icon(
                  onPressed: () => _openCitation(
                    AiCitation(
                      bookId: entry.bookId,
                      bookTitle: entry.bookTitle,
                      pageNumber: entry.pageNumber,
                      chapterTitle: entry.category,
                    ),
                  ),
                  icon: const Icon(Icons.menu_book_outlined, size: 16),
                  label: Text('${entry.bookTitle} · p.${entry.pageNumber}'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScanTab(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasPending = _pendingScanBytes != null || _pendingScanIsSample;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.document_scanner_rounded,
                        color: scheme.primary, size: 26),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Scan a textbook page',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Take a photo of any textbook page or pick one from your gallery. Attach it to your question and Markiva’s AI Guide will clarify the doubt with a visual diagram.',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(height: 1.45),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    FilledButton.icon(
                      onPressed: _isPickingImage
                          ? null
                          : () => _pickTextbookPage(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt_rounded),
                      label: const Text('Open Camera'),
                    ),
                    OutlinedButton.icon(
                      onPressed: _isPickingImage
                          ? null
                          : () => _pickTextbookPage(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library_outlined),
                      label: const Text('Choose Photo'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (hasPending) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.check_circle_rounded,
                          color: Colors.green, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _pendingScanLabel ?? 'Textbook page attached',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      TextButton(
                        onPressed: () => setState(() {
                          _pendingScanBytes = null;
                          _pendingScanIsSample = false;
                          _pendingScanLabel = null;
                        }),
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (_pendingScanBytes != null)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.memory(
                        _pendingScanBytes!,
                        height: 210,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    )
                  else if (_pendingSampleStyle != null)
                    HeritageArtwork(
                      style: _pendingSampleStyle!,
                      accent: _pendingSampleAccent ?? scheme.primary,
                      secondary: _pendingSampleSecondary ?? scheme.secondary,
                      caption: _pendingSampleCaption ?? 'Sample textbook page',
                      height: 180,
                    ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _scanNoteController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Word or line you didn’t understand',
                      hintText:
                          'e.g. "What does zellige mean?" or paste a sentence from the page',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Offline note: Automatic cloud OCR is not bundled yet, so typing the confusing word gives you the most accurate illustrated explanation.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface.withValues(alpha: 0.65),
                        ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () => _submitPrompt(_scanNoteController.text),
                    icon: const Icon(Icons.auto_awesome_rounded),
                    label: const Text('Clarify with visual guide'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
        Text(
          'No camera nearby? Try a sample textbook page',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 10),
        _SampleScanTile(
          title: 'Stepwells & Monsoon Aquifers',
          subtitle: 'Sample Architecture textbook excerpt',
          style: HeritageArtworkStyle.stepwell,
          accent: const Color(0xFF9C3D28),
          secondary: const Color(0xFFC48B3B),
          onTap: () => _selectSampleScanPage(
            label: 'Sample page: Stepwells of Gujarat',
            sampleText: 'What is a stepwell (vav) and why does it stay cool?',
            style: HeritageArtworkStyle.stepwell,
            accent: const Color(0xFF9C3D28),
            secondary: const Color(0xFFC48B3B),
            caption: 'Inverted subterranean galleries reaching monsoon aquifers.',
          ),
        ),
        const SizedBox(height: 10),
        _SampleScanTile(
          title: 'Alhambra Zellige Geometry',
          subtitle: 'Sample Art & Symmetry textbook excerpt',
          style: HeritageArtworkStyle.tilework,
          accent: const Color(0xFF2F5D62),
          secondary: const Color(0xFFC59B4A),
          onTap: () => _selectSampleScanPage(
            label: 'Sample page: Alhambra Zellige Tilework',
            sampleText: 'What does zellige mean?',
            style: HeritageArtworkStyle.tilework,
            accent: const Color(0xFF2F5D62),
            secondary: const Color(0xFFC59B4A),
            caption: 'Hand-chiseled glazed star mosaics with repeating symmetry.',
          ),
        ),
        const SizedBox(height: 10),
        _SampleScanTile(
          title: 'Nixtamalization & Maize Chemistry',
          subtitle: 'Sample Culinary Heritage textbook excerpt',
          style: HeritageArtworkStyle.nixtamal,
          accent: const Color(0xFF8C4A27),
          secondary: const Color(0xFFB59E42),
          onTap: () => _selectSampleScanPage(
            label: 'Sample page: Mesoamerican Nixtamalization',
            sampleText: 'Explain nixtamalization in simple words',
            style: HeritageArtworkStyle.nixtamal,
            accent: const Color(0xFF8C4A27),
            secondary: const Color(0xFFB59E42),
            caption: 'Alkaline simmering unlocks niacin and transforms corn.',
          ),
        ),
      ],
    );
  }
}

class _SampleScanTile extends StatelessWidget {
  const _SampleScanTile({
    required this.title,
    required this.subtitle,
    required this.style,
    required this.accent,
    required this.secondary,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final HeritageArtworkStyle style;
  final Color accent;
  final Color secondary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              SizedBox(
                width: 72,
                height: 58,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: HeritageArtwork(
                    style: style,
                    accent: accent,
                    secondary: secondary,
                    caption: '',
                    height: 58,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(subtitle,
                        style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}
