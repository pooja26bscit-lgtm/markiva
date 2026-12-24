import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../data/heritage_library_data.dart';
import '../../models/bookmark_entry.dart';
import '../../state/markiva_controller.dart';
import 'book_reader_screen.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  String _category = 'All';
  String _topic = 'All';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() => setState(() => _query = _searchController.text));
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MarkivaController>();
    final scheme = Theme.of(context).colorScheme;
    final items = controller.filterBookmarks(
      query: _query,
      category: _category,
      topic: _topic,
    );
    final topics = ['All', ...controller.bookmarkedTopics];
    final categories = ['All', ...heritageCategories.skip(1)];

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 96),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Bookmarks',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ),
            IconButton(
              tooltip: 'Export bookmarks',
              icon: const Icon(Icons.ios_share_rounded),
              onPressed: controller.bookmarks.isEmpty
                  ? null
                  : () => _showExport(controller.exportBookmarksText()),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '${controller.bookmarks.length} saved passages in your private shelf',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: scheme.onSurface.withValues(alpha: 0.68),
              ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: 'Search notes, topics, passages...',
            prefixIcon: Icon(Icons.search_rounded),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (_, index) {
              final item = categories[index];
              return ChoiceChip(
                visualDensity: VisualDensity.compact,
                label: Text(item),
                selected: item == _category,
                onSelected: (_) => setState(() => _category = item),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: topics.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (_, index) {
              final item = topics[index];
              return ChoiceChip(
                visualDensity: VisualDensity.compact,
                label: Text(item),
                selected: item == _topic,
                onSelected: (_) => setState(() => _topic = item),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        if (items.isEmpty)
          _EmptyState(
            hasAny: controller.bookmarks.isNotEmpty,
            onClearFilters: () => setState(() {
              _query = '';
              _searchController.clear();
              _category = 'All';
              _topic = 'All';
            }),
          )
        else
          ...items.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _BookmarkCard(
                entry: entry,
                onOpen: () => _openReferencedPage(entry, controller),
                onDelete: () =>
                    controller.removeBookmark(entry.id),
              ),
            ),
          ),
      ],
    );
  }

  void _openReferencedPage(BookmarkEntry entry, MarkivaController controller) {
    final book = controller.findBook(entry.bookId);
    if (book == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BookReaderScreen(
          book: book,
          initialPage: entry.pageNumber,
        ),
      ),
    );
  }

  Future<void> _showExport(String text) async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Export bookmarks'),
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(child: SelectableText(text)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          FilledButton.icon(
            icon: const Icon(Icons.copy_rounded),
            label: const Text('Copy'),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: text));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Bookmarks copied to clipboard.')),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _BookmarkCard extends StatelessWidget {
  const _BookmarkCard({
    required this.entry,
    required this.onOpen,
    required this.onDelete,
  });

  final BookmarkEntry entry;
  final VoidCallback onOpen;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        onTap: onOpen,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.bookmark_rounded,
                      size: 16, color: scheme.primary),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '${entry.bookTitle} · Page ${entry.pageNumber}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: scheme.primary,
                          ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Remove bookmark',
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(Icons.delete_outline_rounded, size: 19),
                    onPressed: onDelete,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                entry.chapterTitle,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  Chip(
                    visualDensity: VisualDensity.compact,
                    label: Text(entry.topic),
                  ),
                  ...entry.topics
                      .where((t) => t != entry.topic)
                      .take(2)
                      .map(
                        (t) => Chip(
                          visualDensity: VisualDensity.compact,
                          label: Text(t),
                        ),
                      ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                '"${entry.excerpt}"',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontStyle: FontStyle.italic,
                      color: scheme.onSurface.withValues(alpha: 0.8),
                      height: 1.45,
                    ),
              ),
              if (entry.note.isNotEmpty) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    entry.note,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.hasAny, required this.onClearFilters});

  final bool hasAny;
  final VoidCallback onClearFilters;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 56),
      child: Column(
        children: [
          Icon(
            Icons.bookmark_border_rounded,
            size: 48,
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 14),
          Text(
            hasAny ? 'No bookmarks match your filters' : 'Your shelf is empty',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            hasAny
                ? 'Try clearing your search or filters.'
                : 'Open a book and tap the bookmark icon to save a passage.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          if (hasAny) ...[
            const SizedBox(height: 14),
            TextButton(onPressed: onClearFilters, child: const Text('Clear filters')),
          ],
        ],
      ),
    );
  }
}
