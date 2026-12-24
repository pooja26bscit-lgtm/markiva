import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../state/markiva_controller.dart';
import 'book_reader_screen.dart';

class TopicsScreen extends StatefulWidget {
  const TopicsScreen({super.key});

  @override
  State<TopicsScreen> createState() => _TopicsScreenState();
}

class _TopicsScreenState extends State<TopicsScreen> {
  String? _selectedTopic;

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MarkivaController>();
    final scheme = Theme.of(context).colorScheme;
    final topics = controller.allTopics;
    final topic = _selectedTopic;
    final references =
        topic == null ? const <TopicReference>[] : controller.referencesForTopic(topic);

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 96),
      children: [
        Text(
          'Heritage topics',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Trace a theme across every culture and volume in the library.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: scheme.onSurface.withValues(alpha: 0.68),
              ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: topics.map((item) {
            final selected = item == topic;
            final bookmarked = controller.bookmarkedTopics.contains(item);
            return FilterChip(
              label: Text(item),
              selected: selected,
              showCheckmark: false,
              avatar: bookmarked
                  ? Icon(Icons.bookmark_rounded,
                      size: 14, color: scheme.primary)
                  : null,
              onSelected: (_) =>
                  setState(() => _selectedTopic = selected ? null : item),
            );
          }).toList(),
        ),
        const SizedBox(height: 24),
        if (topic == null)
          _TopicPrompt(onPick: (picked) => setState(() => _selectedTopic = picked), topics: topics)
        else ...[
          Text(
            '$topic · ${references.length} ${references.length == 1 ? 'chapter' : 'chapters'}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: scheme.primary,
                ),
          ),
          const SizedBox(height: 12),
          if (references.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 36),
              child: Text('No chapters reference this topic yet.'),
            )
          else
            ...references.map(
              (reference) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(14),
                    leading: CircleAvatar(
                      backgroundColor:
                          reference.book.accentColor.withValues(alpha: 0.16),
                      foregroundColor: reference.book.accentColor,
                      child: const Icon(Icons.auto_stories_rounded),
                    ),
                    title: Text(
                      reference.page.chapterTitle,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      '${reference.book.title} · Page ${reference.page.pageNumber} · '
                      '${reference.page.regionLabel}',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => BookReaderScreen(
                            book: reference.book,
                            initialPage: reference.page.pageNumber,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
        ],
      ],
    );
  }
}

class _TopicPrompt extends StatelessWidget {
  const _TopicPrompt({required this.topics, required this.onPick});

  final List<String> topics;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        const SizedBox(height: 28),
        Icon(Icons.explore_outlined,
            size: 52, color: scheme.primary.withValues(alpha: 0.5)),
        const SizedBox(height: 14),
        Text(
          'Pick a topic to begin',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 6),
        Text(
          '${topics.length} themes connect the world heritage collection.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        if (topics.isNotEmpty) ...[
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: topics.take(6).map(
              (topic) => ActionChip(
                label: Text(topic),
                onPressed: () => onPick(topic),
              ),
            ).toList(),
          ),
        ],
      ],
    );
  }
}
