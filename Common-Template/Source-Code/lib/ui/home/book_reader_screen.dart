import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/bookmark_entry.dart';
import '../../models/heritage_book.dart';
import '../../data/heritage_library_data.dart';
import '../../models/reader_settings.dart';
import '../../state/markiva_controller.dart';
import '../widgets/book_cover.dart';
import '../widgets/heritage_artwork.dart';
import 'ai_guide_screen.dart';

class BookReaderScreen extends StatefulWidget {
  const BookReaderScreen({
    required this.book,
    this.initialPage = 1,
    super.key,
  });

  final HeritageBook book;
  final int initialPage;

  @override
  State<BookReaderScreen> createState() => _BookReaderScreenState();
}

class _BookReaderScreenState extends State<BookReaderScreen> {
  late int _page;

  @override
  void initState() {
    super.initState();
    _page = widget.initialPage.clamp(1, widget.book.totalPages);
    WidgetsBinding.instance.addPostFrameCallback((_) => _recordRead());
  }

  Future<void> _recordRead() async {
    final created = await context.read<MarkivaController>().recordPageRead(
          widget.book,
          _page,
        );
    if (created != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Featured topic auto-saved to your bookmarks.'),
        ),
      );
    }
  }

  Future<void> _goToPage(int page) async {
    final next = page.clamp(1, widget.book.totalPages);
    if (next == _page) return;
    setState(() => _page = next);
    await _recordRead();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MarkivaController>();
    final settings = controller.settings;
    final scheme = Theme.of(context).colorScheme;
    final content = widget.book.pageAt(_page);
    final bookmark = controller.bookmarkFor(widget.book.id, _page);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.book.title,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
            Text(
              'Page $_page of ${widget.book.totalPages}',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: scheme.onSurface.withValues(alpha: 0.65),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Ask AI Guide & word meanings',
            icon: const Icon(Icons.auto_awesome_rounded),
            onPressed: () => _openAiGuide(
              initialPrompt:
                  'Explain ${content.chapterTitle} in simple words',
            ),
          ),
          IconButton(
            tooltip: 'Book cover & preface',
            icon: const Icon(Icons.menu_book_rounded),
            onPressed: _openTitlePage,
          ),
          IconButton(
            tooltip: 'Table of contents',
            icon: const Icon(Icons.list_alt_rounded),
            onPressed: _openContents,
          ),
          IconButton(
            tooltip: bookmark == null ? 'Bookmark this page' : 'Edit bookmark',
            icon: Icon(
              bookmark == null
                  ? Icons.bookmark_border_rounded
                  : Icons.bookmark_rounded,
              color: bookmark == null ? null : scheme.primary,
            ),
            onPressed: () => _openBookmarkEditor(content, bookmark),
          ),
          IconButton(
            tooltip: 'Reading settings',
            icon: const Icon(Icons.text_fields_rounded),
            onPressed: () => _openSettings(settings),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: [
          Text(
            'CHAPTER $_page',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: widget.book.accentColor,
                  letterSpacing: 1.4,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            content.chapterTitle,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: widget.book.accentColor,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            content.sectionSubtitle,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: scheme.onSurface.withValues(alpha: 0.75),
                ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              _InfoPill(Icons.history_edu_outlined, content.eraLabel),
              _InfoPill(Icons.place_outlined, content.regionLabel),
            ],
          ),
          const SizedBox(height: 16),
          HeritageGallery(
            page: content,
            accent: widget.book.accentColor,
            secondary: widget.book.secondaryColor,
          ),
          const Divider(height: 32),
          ...content.contentSections.expand(
            (section) => _buildSection(
              section,
              settings: settings,
              scheme: scheme,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: widget.book.accentColor.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: widget.book.accentColor.withValues(alpha: 0.25),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.format_quote_rounded,
                        size: 18, color: widget.book.accentColor),
                    const SizedBox(width: 6),
                    Text(
                      'PASSAGE TO REMEMBER',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: widget.book.accentColor,
                            letterSpacing: 0.9,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  content.highlightExcerpt,
                  style: TextStyle(
                    fontSize: settings.fontSize - 1,
                    height: 1.5,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Key topics (tap for word meaning & visual)',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: content.keyTopics
                .map((topic) => ActionChip(
                      label: Text(topic),
                      avatar: const Icon(Icons.auto_awesome_outlined, size: 15),
                      onPressed: () => _openAiGuide(
                        initialPrompt: 'What does $topic mean?',
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 20),
          Card(
            color: widget.book.accentColor.withValues(alpha: 0.08),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.auto_awesome_rounded,
                          color: widget.book.accentColor, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Have a doubt or unfamiliar word?',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Ask Markiva’s AI Study Guide for a plain-language explanation with a visual plate, or scan a textbook page with your camera.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilledButton.tonalIcon(
                        onPressed: () => _openAiGuide(
                          initialPrompt:
                              'Explain ${content.chapterTitle} in simple words',
                        ),
                        icon: const Icon(Icons.forum_outlined, size: 16),
                        label: const Text('Ask AI'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _openAiGuide(
                          initialMode: AiGuideMode.scan,
                        ),
                        icon: const Icon(Icons.camera_alt_outlined, size: 16),
                        label: const Text('Scan Page'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (_page < widget.book.totalPages) ...[
            const SizedBox(height: 28),
            FilledButton.icon(
              onPressed: () => _goToPage(_page + 1),
              icon: const Icon(Icons.arrow_forward_rounded),
              label: Text(
                  'Next chapter: ${widget.book.pageAt(_page + 1).chapterTitle}'),
            ),
          ],
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
          child: Row(
            children: [
              OutlinedButton.icon(
                onPressed: _page > 1 ? () => _goToPage(_page - 1) : null,
                icon: const Icon(Icons.arrow_back_rounded),
                label: const Text('Previous'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Slider(
                  value: _page.toDouble(),
                  min: 1,
                  max: widget.book.totalPages.toDouble(),
                  divisions: widget.book.totalPages > 1
                      ? widget.book.totalPages - 1
                      : null,
                  label: 'Page $_page',
                  onChanged: (value) => _goToPage(value.round()),
                ),
              ),
              const SizedBox(width: 12),
              FilledButton.icon(
                onPressed: _page < widget.book.totalPages
                    ? () => _goToPage(_page + 1)
                    : null,
                icon: const Icon(Icons.arrow_forward_rounded),
                label: const Text('Next'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildSection(
    BookSection section, {
    required ReaderSettings settings,
    required ColorScheme scheme,
  }) {
    final widgets = <Widget>[
      const SizedBox(height: 20),
      Text(
        section.heading,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: widget.book.accentColor,
            ),
      ),
      const SizedBox(height: 10),
      ...section.paragraphs.map(
        (paragraph) => Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Text(
            paragraph,
            style: TextStyle(
              fontSize: settings.fontSize,
              height: settings.lineHeight,
            ),
          ),
        ),
      ),
    ];
    if (section.pullQuote != null) {
      widgets.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(
            '“${section.pullQuote}”',
            style: TextStyle(
              fontSize: settings.fontSize + 1,
              height: 1.45,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w600,
              color: widget.book.accentColor,
            ),
          ),
        ),
      );
    }
    final picture = section.picture;
    if (picture != null) {
      final pictures = _chapterPictures;
      final initialIndex = pictures
          .indexWhere((item) => item.subject == picture.subject)
          .clamp(0, pictures.length - 1);
      widgets.addAll([
        const SizedBox(height: 4),
        HeritageArtwork(
          style: picture.style,
          variant: picture.variant,
          accent: widget.book.accentColor,
          secondary: widget.book.secondaryColor,
          caption: picture.caption,
          height: 188,
          onTap: () => openHeritageLightbox(
            context,
            pictures: pictures,
            initialIndex: initialIndex,
            page: widget.book.pageAt(_page),
            accent: widget.book.accentColor,
            secondary: widget.book.secondaryColor,
          ),
        ),
      ]);
    }
    return widgets;
  }

  void _openAiGuide({
    String? initialPrompt,
    AiGuideMode initialMode = AiGuideMode.ask,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AiGuideScreen(
          contextBook: widget.book,
          contextPage: _page,
          initialPrompt: initialPrompt,
          initialMode: initialMode,
          standalone: true,
        ),
      ),
    );
  }

  List<BookPicture> get _chapterPictures {
    final page = widget.book.pageAt(_page);
    final fromSections = page.contentSections
        .map((section) => section.picture)
        .whereType<BookPicture>()
        .toList();
    return fromSections.isNotEmpty ? fromSections : page.contentPictures;
  }

  Future<void> _openTitlePage() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        contentPadding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: BookCover(book: widget.book, width: 160, height: 224)),
              const SizedBox(height: 20),
              Text(
                widget.book.title,
                style: Theme.of(dialogContext).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: widget.book.accentColor,
                    ),
              ),
              const SizedBox(height: 6),
              Text(widget.book.subtitle,
                  style: Theme.of(dialogContext).textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(
                'Edited by ${widget.book.author} · ${widget.book.editionNote}',
                style: Theme.of(dialogContext).textTheme.bodySmall,
              ),
              const Divider(height: 24),
              Text(
                'Preface',
                style: Theme.of(dialogContext).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 8),
              Text(widget.book.preface),
              const SizedBox(height: 12),
              Text(
                '${widget.book.totalPages} full chapters · '
                '${widget.book.totalWords} words · '
                '${widget.book.totalPictures} topic illustrations',
                style: Theme.of(dialogContext).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: widget.book.accentColor,
                    ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
          FilledButton.icon(
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Begin reading'),
            onPressed: () {
              Navigator.pop(dialogContext);
              _goToPage(1);
            },
          ),
        ],
      ),
    );
  }

  Future<void> _openContents() async {
    final scheme = Theme.of(context).colorScheme;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        titlePadding: const EdgeInsets.fromLTRB(24, 20, 16, 8),
        contentPadding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Contents',
              style: Theme.of(dialogContext)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            Text(
              widget.book.title,
              style: Theme.of(dialogContext)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: scheme.onSurface.withValues(alpha: 0.7)),
            ),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: widget.book.pages.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (_, index) {
              final page = widget.book.pages[index];
              final picture = page.contentPictures.isNotEmpty
                  ? page.contentPictures.first
                  : null;
              return ListTile(
                leading: SizedBox(
                  width: 54,
                  height: 44,
                  child: picture == null
                      ? const Icon(Icons.menu_book_outlined)
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: HeritageArtwork(
                            style: picture.style,
                            variant: picture.variant,
                            accent: widget.book.accentColor,
                            secondary: widget.book.secondaryColor,
                            caption: '',
                            height: 44,
                          ),
                        ),
                ),
                title: Text(page.chapterTitle),
                subtitle: Text(
                  '${page.regionLabel} · ${page.contentSections.length} sections',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Text(
                  '${index + 1}',
                  style: Theme.of(dialogContext).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: widget.book.accentColor,
                      ),
                ),
                onTap: () {
                  Navigator.pop(dialogContext);
                  _goToPage(index + 1);
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> _openBookmarkEditor(
    BookPageContent page,
    BookmarkEntry? existing,
  ) async {
    final controller = context.read<MarkivaController>();
    final noteController = TextEditingController(text: existing?.note ?? '');
    final topicController = TextEditingController(
      text: existing?.topic ??
          (page.keyTopics.isNotEmpty ? page.keyTopics.first : 'Heritage'),
    );
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(existing == null ? 'Save bookmark' : 'Edit bookmark'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: topicController,
              decoration: const InputDecoration(labelText: 'Topic'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: noteController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Personal note',
                hintText: 'What stood out on this page?',
              ),
            ),
          ],
        ),
        actions: [
          if (existing != null)
            TextButton.icon(
              icon: const Icon(Icons.delete_outline_rounded),
              label: const Text('Remove'),
              onPressed: () async {
                await controller.removeBookmark(existing.id);
                if (dialogContext.mounted) Navigator.pop(dialogContext, true);
              },
            ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              await controller.saveBookmark(
                book: widget.book,
                page: page,
                topic: topicController.text,
                topics: page.keyTopics,
                excerpt: page.highlightExcerpt,
                note: noteController.text,
              );
              if (dialogContext.mounted) Navigator.pop(dialogContext, true);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
    noteController.dispose();
    topicController.dispose();
    if (result == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            existing == null ? 'Bookmark saved.' : 'Bookmark updated.',
          ),
        ),
      );
    }
  }

  Future<void> _openSettings(ReaderSettings settings) async {
    final controller = context.read<MarkivaController>();
    var fontSize = settings.fontSize;
    var autoBookmark = settings.autoBookmarkKeyPages;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (_, setDialogState) => AlertDialog(
          title: const Text('Reading settings'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Text('Text size'),
                  Expanded(
                    child: Slider(
                      value: fontSize,
                      min: 14,
                      max: 24,
                      divisions: 10,
                      label: fontSize.round().toString(),
                      onChanged: (value) =>
                          setDialogState(() => fontSize = value),
                    ),
                  ),
                  Text('${fontSize.round()}'),
                ],
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Auto-save featured topics'),
                value: autoBookmark,
                onChanged: (value) =>
                    setDialogState(() => autoBookmark = value),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                controller.updateSettings(
                  settings.copyWith(
                    fontSize: fontSize,
                    autoBookmarkKeyPages: autoBookmark,
                  ),
                );
                Navigator.pop(dialogContext);
              },
              child: const Text('Apply'),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      visualDensity: VisualDensity.compact,
      avatar: Icon(icon, size: 14),
      label: Text(label),
    );
  }
}
