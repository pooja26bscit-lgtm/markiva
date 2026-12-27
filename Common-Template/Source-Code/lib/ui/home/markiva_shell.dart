import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../models/user_profile.dart';
import '../../state/markiva_controller.dart';
import '../profile/profile_screen.dart';
import 'ai_guide_screen.dart';
import 'book_reader_screen.dart';
import 'bookmarks_screen.dart';
import 'library_screen.dart';
import 'topics_screen.dart';

class MarkivaShell extends StatefulWidget {
  const MarkivaShell({required this.user, super.key});

  final UserProfile user;

  @override
  State<MarkivaShell> createState() => _MarkivaShellState();
}

class _MarkivaShellState extends State<MarkivaShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<MarkivaController>();
    final scheme = Theme.of(context).colorScheme;
    final pages = <Widget>[
      LibraryScreen(user: widget.user),
      const BookmarksScreen(),
      const AiGuideScreen(),
      const TopicsScreen(),
      ProfileScreen(user: widget.user),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Markiva'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => setState(() => _selectedIndex = 4),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: widget.user.avatarColor,
                child: Text(
                  widget.user.initials,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.library_books_outlined),
            selectedIcon: Icon(Icons.library_books_rounded),
            label: 'Library',
          ),
          NavigationDestination(
            icon: controller.bookmarks.isEmpty
                ? const Icon(Icons.bookmark_border_rounded)
                : Badge(
                    label: Text('${controller.bookmarks.length}'),
                    child: const Icon(Icons.bookmark_border_rounded),
                  ),
            selectedIcon: const Icon(Icons.bookmark_rounded),
            label: 'Bookmarks',
          ),
          const NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome_rounded),
            label: 'AI Guide',
          ),
          const NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore_rounded),
            label: 'Topics',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
      floatingActionButton: _selectedIndex == 0 && controller.continueReadingBook != null
          ? FloatingActionButton.extended(
              onPressed: () {
                final book = controller.continueReadingBook!;
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        BookReaderScreen(book: book, initialPage: controller.lastPageFor(book.id)),
                  ),
                );
              },
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('Continue reading'),
              backgroundColor: scheme.primary,
              foregroundColor: scheme.onPrimary,
            )
          : null,
    );
  }
}
