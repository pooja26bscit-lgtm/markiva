import 'package:material_ui/material_ui.dart';

import '../../models/heritage_book.dart';

class BookCover extends StatelessWidget {
  const BookCover({
    required this.book,
    this.width = 84,
    this.height = 118,
    this.showTitle = true,
    super.key,
  });

  final HeritageBook book;
  final double width;
  final double height;
  final bool showTitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(10),
          bottomRight: Radius.circular(10),
          topLeft: Radius.circular(4),
          bottomLeft: Radius.circular(4),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [book.accentColor, book.secondaryColor],
        ),
        boxShadow: [
          BoxShadow(
            color: book.accentColor.withValues(alpha: 0.22),
            blurRadius: 12,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(_motifIcon(book.motif), size: height * 0.24, color: Colors.white70),
            const Spacer(),
            if (showTitle)
              Text(
                book.title,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width < 70 ? 10 : 12,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
          ],
        ),
      ),
    );
  }

  IconData _motifIcon(CoverMotif motif) {
    switch (motif) {
      case CoverMotif.arch:
        return Icons.account_balance_rounded;
      case CoverMotif.loom:
        return Icons.grid_on_rounded;
      case CoverMotif.wave:
        return Icons.waves_rounded;
      case CoverMotif.scroll:
        return Icons.description_rounded;
      case CoverMotif.compass:
        return Icons.explore_rounded;
    }
  }
}
