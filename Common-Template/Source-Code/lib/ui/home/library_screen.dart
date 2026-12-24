import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../data/heritage_library_data.dart';
import '../../models/heritage_book.dart';
import '../../models/user_profile.dart';
import '../../state/markiva_controller.dart';
import 'book_reader_screen.dart';
import '../widgets/book_cover.dart';
import '../widgets/heritage_artwork.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({required this.user, super.key});

  final UserProfile user;

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  String _category = 'All';

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MarkivaController>();
    final scheme = Theme.of(context).colorScheme;
    final books = _category == 'All'
        ? controller.books
        : controller.books.where((b) => b.category == _category).toList();
    final continueBook = controller.continueReadingBook;

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 96),
      children: [
        Text(
          'Welcome back, ${widget.user.displayName.split(' ').first}',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          '${controller.books.length} curated volumes · '
          '${controller.totalPagesRead} pages explored',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: scheme.onSurface.withValues(alpha: 0.68),
              ),
        ),
        if (continueBook != null) ...[
          const SizedBox(height: 20),
          _ContinueReadingCard(
            book: continueBook,
            page: controller.lastPageFor(continueBook.id),
            progress: controller.progressFor(continueBook),
            onOpen: () => _openBook(continueBook, controller),
          ),
        ],
        const SizedBox(height: 24),
        Text(
          'Explore the collection',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: heritageCategories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final category = heritageCategories[index];
              final selected = category == _category;
              return ChoiceChip(
                label: Text(category),
                selected: selected,
                onSelected: (_) => setState(() => _category = category),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        ...books.map(
          (book) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _BookCard(
              book: book,
              progress: controller.progressFor(book),
              bookmarkCount: controller.bookmarkCountFor(book.id),
              onOpen: () => _openBook(book, controller),
            ),
          ),
        ),
      ],
    );
  }

  void _openBook(HeritageBook book, MarkivaController controller) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BookReaderScreen(
          book: book,
          initialPage: controller.lastPageFor(book.id),
        ),
      ),
    );
  }
}

class _ContinueReadingCard extends StatelessWidget {
  const _ContinueReadingCard({
    required this.book,
    required this.page,
    required this.progress,
    required this.onOpen,
  });

  final HeritageBook book;
  final int page;
  final double progress;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              BookCover(book: book, width: 72, height: 100, showTitle: false),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CONTINUE READING',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.1,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      book.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Page $page of ${book.totalPages} · ${book.pageAt(page).chapterTitle}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: scheme.onSurface.withValues(alpha: 0.7),
                          ),
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: progress,
                      minHeight: 5,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right_rounded, color: scheme.primary),
            ],
          ),
        ),
      ),
    );
  }
}

class _BookCard extends StatelessWidget {
  const _BookCard({
    required this.book,
    required this.progress,
    required this.bookmarkCount,
    required this.onOpen,
  });

  final HeritageBook book;
  final double progress;
  final int bookmarkCount;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
              child: HeritageArtwork(
                style: book.pages.first.illustration,
                accent: book.accentColor,
                secondary: book.secondaryColor,
                caption: book.pages.first.chapterTitle,
                height: 104,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BookCover(
                    book: book,
                    width: 78,
                    height: 110,
                    showTitle: false,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                book.category.toUpperCase(),
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: book.accentColor,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.8,
                                    ),
                              ),
                            ),
                            if (bookmarkCount > 0)
                              Icon(Icons.bookmark_rounded,
                                  size: 16, color: scheme.primary),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          book.title,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          book.subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color:
                                    scheme.onSurface.withValues(alpha: 0.7),
                              ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 10,
                          children: [
                            _MetaChip(Icons.place_outlined, book.region),
                            _MetaChip(Icons.history_edu_outlined, book.era),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: LinearProgressIndicator(
                                value: progress,
                                minHeight: 4,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              '${(progress * 100).round()}%',
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 4),
        Text(
          text,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: 0.7),
              ),
        ),
      ],
    );
  }
}
