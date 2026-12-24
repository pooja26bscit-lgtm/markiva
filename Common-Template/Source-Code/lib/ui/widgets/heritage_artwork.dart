import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../data/heritage_library_data.dart';
import '../../models/heritage_book.dart';

class HeritageArtwork extends StatelessWidget {
  const HeritageArtwork({
    required this.style,
    required this.accent,
    required this.secondary,
    required this.caption,
    this.variant = 0,
    this.height = 196,
    this.onTap,
    super.key,
  });

  final HeritageArtworkStyle style;
  final Color accent;
  final Color secondary;
  final String caption;
  final int variant;
  final double height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(
              painter: _HeritagePlatePainter(
                style: style,
                accent: accent,
                secondary: secondary,
                variant: variant,
              ),
            ),
            if (onTap != null)
              Material(
                color: Colors.transparent,
                child: InkWell(onTap: onTap),
              ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.62),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        caption,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                    if (onTap != null)
                      const Icon(
                        Icons.open_in_full_rounded,
                        color: Colors.white,
                        size: 15,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HeritageGallery extends StatelessWidget {
  const HeritageGallery({
    required this.page,
    required this.accent,
    required this.secondary,
    super.key,
  });

  final BookPageContent page;
  final Color accent;
  final Color secondary;

  @override
  Widget build(BuildContext context) {
    final pictures = page.contentPictures;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HeritageArtwork(
          style: pictures.first.style,
          variant: pictures.first.variant,
          accent: accent,
          secondary: secondary,
          caption: pictures.first.caption,
          height: 205,
          onTap: () => openHeritageLightbox(
            context,
            pictures: pictures,
            initialIndex: 0,
            page: page,
            accent: accent,
            secondary: secondary,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 96,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: pictures.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (_, index) {
              final picture = pictures[index];
              return SizedBox(
                width: 132,
                child: HeritageArtwork(
                  style: picture.style,
                  variant: picture.variant,
                  accent: accent,
                  secondary: secondary,
                  caption: picture.caption,
                  height: 96,
                  onTap: () => openHeritageLightbox(
                    context,
                    pictures: pictures,
                    initialIndex: index,
                    page: page,
                    accent: accent,
                    secondary: secondary,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

Future<void> openHeritageLightbox(
  BuildContext context, {
  required List<BookPicture> pictures,
  required int initialIndex,
  required BookPageContent page,
  required Color accent,
  required Color secondary,
}) {
  return Navigator.of(context).push<void>(
    MaterialPageRoute<void>(
      builder: (_) => _ArtworkLightbox(
        pictures: pictures,
        initialIndex: initialIndex,
        page: page,
        accent: accent,
        secondary: secondary,
      ),
    ),
  );
}

class _ArtworkLightbox extends StatefulWidget {
  const _ArtworkLightbox({
    required this.pictures,
    required this.initialIndex,
    required this.page,
    required this.accent,
    required this.secondary,
  });

  final List<BookPicture> pictures;
  final int initialIndex;
  final BookPageContent page;
  final Color accent;
  final Color secondary;

  @override
  State<_ArtworkLightbox> createState() => _ArtworkLightboxState();
}

class _ArtworkLightboxState extends State<_ArtworkLightbox> {
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, widget.pictures.length - 1);
  }

  @override
  Widget build(BuildContext context) {
    final picture = widget.pictures[_index];
    return Scaffold(
      backgroundColor: const Color(0xFF14100D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF14100D),
        foregroundColor: Colors.white,
        title: Text(widget.page.chapterTitle),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AspectRatio(
                aspectRatio: 1.35,
                child: HeritageArtwork(
                  style: picture.style,
                  variant: picture.variant,
                  accent: widget.accent,
                  secondary: widget.secondary,
                  caption: picture.caption,
                  height: double.infinity,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                picture.caption,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${widget.page.eraLabel} · ${widget.page.regionLabel}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    color: Colors.white,
                    onPressed: () => setState(
                      () => _index =
                          (_index - 1) % widget.pictures.length,
                    ),
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  ),
                  ...List.generate(widget.pictures.length, (index) {
                    final active = index == _index;
                    return GestureDetector(
                      onTap: () => setState(() => _index = index),
                      child: Container(
                        width: active ? 28 : 10,
                        height: 10,
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          color: active
                              ? widget.secondary
                              : Colors.white.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    );
                  }),
                  IconButton(
                    color: Colors.white,
                    onPressed: () => setState(
                      () => _index =
                          (_index + 1) % widget.pictures.length,
                    ),
                    icon: const Icon(Icons.arrow_forward_ios_rounded),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeritagePlatePainter extends CustomPainter {
  _HeritagePlatePainter({
    required this.style,
    required this.accent,
    required this.secondary,
    required this.variant,
  });

  final HeritageArtworkStyle style;
  final Color accent;
  final Color secondary;
  final int variant;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final ink = accent.withValues(alpha: 0.85);
    final gold = secondary;
    final cream = const Color(0xFFF6EBD8);
    final deep = Color.lerp(accent, const Color(0xFF241812), 0.55)!;

    final background = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          cream,
          Color.lerp(cream, gold, 0.28)!,
          Color.lerp(cream, accent, 0.36)!,
        ],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Offset.zero & size, background);

    if (variant == 1) {
      _drawPatternPlate(canvas, w, h, ink, gold, cream);
    } else if (variant == 2) {
      _drawEmblemPlate(canvas, w, h, ink, gold, cream, deep);
    } else {
      _drawSunAndHorizon(canvas, w, h, gold, ink);
      _drawScene(canvas, w, h, ink, gold, cream, deep);
    }

    final frame = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1.5, w * 0.004)
      ..color = Colors.white.withValues(alpha: 0.55);
    final inset = math.min(w, h) * 0.045;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(inset, inset, w - 2 * inset, h - 2 * inset),
        Radius.circular(inset * 0.6),
      ),
      frame,
    );
  }

  void _drawSunAndHorizon(
    Canvas canvas,
    double w,
    double h,
    Color gold,
    Color ink,
  ) {
    final sunPaint = Paint()..color = gold.withValues(alpha: 0.72);
    canvas.drawCircle(
      Offset(w * 0.78, h * 0.26),
      math.min(w, h) * 0.115,
      sunPaint,
    );
    final rays = Paint()
      ..color = gold.withValues(alpha: 0.35)
      ..strokeWidth = 1.4;
    for (var i = 0; i < 12; i++) {
      final angle = i * math.pi / 6;
      final r1 = math.min(w, h) * 0.135;
      final r2 = math.min(w, h) * 0.17;
      final center = Offset(w * 0.78, h * 0.26);
      canvas.drawLine(
        center + Offset(math.cos(angle) * r1, math.sin(angle) * r1),
        center + Offset(math.cos(angle) * r2, math.sin(angle) * r2),
        rays,
      );
    }

    final hillPaint = Paint()
      ..color = ink.withValues(alpha: 0.22)
      ..style = PaintingStyle.fill;
    final hill = Path()
      ..moveTo(0, h * 0.82)
      ..quadraticBezierTo(w * 0.25, h * 0.62, w * 0.52, h * 0.79)
      ..quadraticBezierTo(w * 0.78, h * 0.94, w, h * 0.72)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(hill, hillPaint);
  }

  void _drawScene(
    Canvas canvas,
    double w,
    double h,
    Color ink,
    Color gold,
    Color cream,
    Color deep,
  ) {
    final solid = Paint()..color = ink;
    const stone = Color(0xFFB98A68);
    final stonePaint = Paint()..color = stone;
    final goldPaint = Paint()..color = gold;
    final c = Offset(w / 2, h * 0.56);

    switch (style) {
      case HeritageArtworkStyle.stepwell:
        for (var level = 0; level < 6; level++) {
          final y = h * (0.32 + level * 0.095);
          final inset = w * (0.08 + level * 0.035);
          canvas.drawRect(
            Rect.fromLTWH(inset, y, w - 2 * inset, h * 0.095),
            level.isEven ? stonePaint : solid,
          );
          for (var col = 0; col < 5; col++) {
            final x = inset + (w - 2 * inset) * (col + 0.5) / 5;
            canvas.drawRect(
              Rect.fromLTWH(x - w * 0.012, y + h * 0.02, w * 0.024, h * 0.055),
              goldPaint,
            );
          }
        }
        canvas.drawRect(
          Rect.fromLTWH(w * 0.3, h * 0.86, w * 0.4, h * 0.14),
          Paint()..color = Colors.teal.shade600.withValues(alpha: 0.75),
        );
        break;

      case HeritageArtworkStyle.relief:
        for (var i = 0; i < 3; i++) {
          final towerX = w * (0.22 + i * 0.28);
          final towerH = h * (i == 1 ? 0.55 : 0.42);
          canvas.drawRect(
            Rect.fromLTWH(towerX - w * 0.09, h * 0.82 - towerH, w * 0.18, towerH),
            stonePaint,
          );
          canvas.drawPath(
            Path()
              ..moveTo(towerX - w * 0.1, h * 0.82 - towerH)
              ..lineTo(towerX, h * 0.82 - towerH - h * 0.14)
              ..lineTo(towerX + w * 0.1, h * 0.82 - towerH)
              ..close(),
            solid,
          );
          for (var band = 0; band < 4; band++) {
            canvas.drawLine(
              Offset(towerX - w * 0.075, h * 0.82 - towerH + band * h * 0.055),
              Offset(towerX + w * 0.075, h * 0.82 - towerH + band * h * 0.055),
              goldPaint..strokeWidth = 2,
            );
          }
        }
        break;

      case HeritageArtworkStyle.tilework:
        _drawStarTessellation(canvas, w, h, ink, gold, cream, 4);
        break;

      case HeritageArtworkStyle.stoneWall:
        final wall = Path()
          ..moveTo(w * 0.1, h * 0.88)
          ..quadraticBezierTo(w * 0.45, h * 0.34, w * 0.9, h * 0.88)
          ..close();
        canvas.drawPath(wall, stonePaint);
        for (var row = 0; row < 6; row++) {
          final y = h * (0.46 + row * 0.07);
          final span = w * (0.16 + row * 0.055);
          final path = Path()
            ..moveTo(w / 2 - span, y)
            ..quadraticBezierTo(w / 2, y - h * 0.07, w / 2 + span, y);
          canvas.drawPath(
            path,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2
              ..color = ink.withValues(alpha: 0.6),
          );
        }
        canvas.drawLine(
          Offset(w * 0.2, h * 0.5),
          Offset(w * 0.8, h * 0.5),
          goldPaint..strokeWidth = 4,
        );
        break;

      case HeritageArtworkStyle.timber:
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.05, h * 0.55)
            ..quadraticBezierTo(w * 0.5, h * 0.36, w * 0.95, h * 0.55)
            ..lineTo(w * 0.88, h * 0.63)
            ..quadraticBezierTo(w * 0.5, h * 0.46, w * 0.12, h * 0.63)
            ..close(),
          Paint()..color = deep,
        );
        for (var col = 0; col < 7; col++) {
          final x = w * (0.1 + col * 0.13);
          canvas.drawRect(
            Rect.fromLTWH(x, h * 0.56, w * 0.035, h * 0.34),
            stonePaint,
          );
          canvas.drawRect(
            Rect.fromLTWH(x - w * 0.02, h * 0.53, w * 0.075, h * 0.035),
            goldPaint,
          );
        }
        break;

      case HeritageArtworkStyle.cliff:
        canvas.drawPath(
          Path()
            ..moveTo(0, h)
            ..lineTo(0, h * 0.3)
            ..lineTo(w * 0.28, h * 0.52)
            ..lineTo(w * 0.52, h * 0.28)
            ..lineTo(w, h * 0.46)
            ..lineTo(w, h)
            ..close(),
          Paint()..color = const Color(0xFFB56856),
        );
        canvas.drawRect(
          Rect.fromLTWH(w * 0.28, h * 0.42, w * 0.44, h * 0.48),
          Paint()..color = cream,
        );
        for (var i = 0; i < 4; i++) {
          final x = w * (0.32 + i * 0.11);
          canvas.drawRect(
            Rect.fromLTWH(x, h * 0.48, w * 0.035, h * 0.34),
            stonePaint,
          );
        }
        _drawArch(canvas, w * 0.5, h * 0.82, w * 0.1, h * 0.16, deep);
        break;

      case HeritageArtworkStyle.silk:
      case HeritageArtworkStyle.kente:
      case HeritageArtworkStyle.andean:
        _drawWeave(canvas, w, h, ink, gold, cream, style);
        break;

      case HeritageArtworkStyle.indigo:
        _drawShibori(canvas, w, h, ink, gold, cream);
        break;

      case HeritageArtworkStyle.carpet:
        _drawMedallion(canvas, w, h, ink, gold, cream);
        break;

      case HeritageArtworkStyle.raga:
        for (var i = 0; i < 5; i++) {
          final y = h * (0.3 + i * 0.09);
          final wave = Path()..moveTo(w * 0.08, y);
          for (var x = 0; x <= 20; x++) {
            wave.lineTo(
              w * (0.08 + x * 0.042),
              y + math.sin(x * 0.6 + i) * h * 0.035,
            );
          }
          canvas.drawPath(
            wave,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 3
              ..color = i.isEven ? ink : gold,
          );
        }
        _drawCircle(canvas, c, h * 0.16, gold);
        break;

      case HeritageArtworkStyle.kora:
        _drawArch(canvas, w * 0.5, h * 0.84, w * 0.19, h * 0.44, stone);
        for (var i = -4; i <= 4; i++) {
          canvas.drawLine(
            Offset(w * 0.5 + i * w * 0.032, h * 0.42),
            Offset(w * 0.5 + i * w * 0.022, h * 0.82),
            goldPaint..strokeWidth = 1.6,
          );
        }
        _drawCircle(canvas, Offset(w * 0.24, h * 0.72), h * 0.1, ink);
        _drawCircle(canvas, Offset(w * 0.76, h * 0.72), h * 0.08, deep);
        break;

      case HeritageArtworkStyle.gamelan:
        for (var i = 0; i < 5; i++) {
          final x = w * (0.15 + i * 0.175);
          final y = h * (i.isEven ? 0.64 : 0.58);
          final r = h * (i == 2 ? 0.17 : 0.13);
          canvas.drawCircle(Offset(x, y), r, goldPaint);
          _drawCircle(canvas, Offset(x, y), r * 0.72, ink);
          _drawCircle(canvas, Offset(x, y), r * 0.22, cream);
          canvas.drawLine(
            Offset(x, y + r),
            Offset(x, h * 0.9),
            Paint()..color = deep..strokeWidth = 4,
          );
        }
        break;

      case HeritageArtworkStyle.flamenco:
        final fan = Path()
          ..moveTo(w * 0.5, h * 0.86)
          ..arcToPoint(
            Offset(w * 0.18, h * 0.42),
            radius: Radius.circular(w * 0.36),
            largeArc: false,
          )
          ..lineTo(w * 0.5, h * 0.86)
          ..arcToPoint(
            Offset(w * 0.82, h * 0.42),
            radius: Radius.circular(w * 0.36),
            largeArc: false,
          )
          ..close();
        canvas.drawPath(fan, Paint()..color = ink);
        for (var i = 1; i < 8; i++) {
          final angle = math.pi + i * math.pi / 8;
          canvas.drawLine(
            Offset(w * 0.5, h * 0.86),
            Offset(
              w * 0.5 + math.cos(angle) * w * 0.34,
              h * 0.86 + math.sin(angle) * w * 0.34,
            ),
            goldPaint..strokeWidth = 2,
          );
        }
        break;

      case HeritageArtworkStyle.noh:
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.5, h * 0.22)
            ..quadraticBezierTo(w * 0.76, h * 0.26, w * 0.68, h * 0.7)
            ..quadraticBezierTo(w * 0.5, h * 0.9, w * 0.32, h * 0.7)
            ..quadraticBezierTo(w * 0.24, h * 0.26, w * 0.5, h * 0.22)
            ..close(),
          Paint()..color = cream,
        );
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.32, h * 0.26)
            ..quadraticBezierTo(w * 0.5, h * 0.1, w * 0.68, h * 0.26)
            ..lineTo(w * 0.68, h * 0.32)
            ..lineTo(w * 0.32, h * 0.32)
            ..close(),
          Paint()..color = deep,
        );
        canvas.drawLine(
          Offset(w * 0.39, h * 0.52),
          Offset(w * 0.46, h * 0.5),
          solid..strokeWidth = 3,
        );
        canvas.drawLine(
          Offset(w * 0.54, h * 0.5),
          Offset(w * 0.61, h * 0.52),
          solid..strokeWidth = 3,
        );
        canvas.drawArc(
          Rect.fromLTWH(w * 0.43, h * 0.62, w * 0.14, h * 0.09),
          0,
          math.pi,
          false,
          Paint()..color = ink..strokeWidth = 3..style = PaintingStyle.stroke,
        );
        break;

      case HeritageArtworkStyle.fables:
        canvas.drawLine(
          Offset(w * 0.5, h * 0.88),
          Offset(w * 0.5, h * 0.45),
          Paint()..color = deep..strokeWidth = w * 0.035,
        );
        _drawCircle(canvas, Offset(w * 0.5, h * 0.36), h * 0.2, ink);
        canvas.drawCircle(Offset(w * 0.34, h * 0.44), h * 0.13, goldPaint);
        canvas.drawCircle(Offset(w * 0.66, h * 0.44), h * 0.13, goldPaint);
        break;

      case HeritageArtworkStyle.celtic:
        _drawKnot(canvas, c, math.min(w, h) * 0.29, ink, gold);
        break;

      case HeritageArtworkStyle.stars:
        canvas.drawRect(
          Rect.fromLTWH(0, h * 0.68, w, h * 0.32),
          Paint()..color = Colors.indigo.shade800.withValues(alpha: 0.65),
        );
        for (var i = 0; i < 18; i++) {
          final x = w * ((i * 37 % 100) / 100);
          final y = h * (0.08 + (i * 23 % 55) / 100);
          canvas.drawCircle(Offset(x, y), 2.2 + (i % 3), goldPaint);
        }
        _drawStar(canvas, Offset(w * 0.5, h * 0.4), h * 0.22, cream, gold);
        break;

      case HeritageArtworkStyle.inuit:
        canvas.drawPath(
          Path()
            ..moveTo(w * 0.22, h * 0.82)
            ..quadraticBezierTo(w * 0.5, h * 0.4, w * 0.78, h * 0.82)
            ..close(),
          Paint()..color = cream,
        );
        _drawArch(canvas, w * 0.5, h * 0.82, w * 0.08, h * 0.13, deep);
        for (var i = 0; i < 3; i++) {
          canvas.drawLine(
            Offset(w * 0.05, h * (0.88 + i * 0.04)),
            Offset(w * 0.95, h * (0.88 + i * 0.04)),
            Paint()
              ..color = Colors.lightBlue.shade700.withValues(alpha: 0.45)
              ..strokeWidth = 2,
          );
        }
        break;

      case HeritageArtworkStyle.caravan:
        for (var i = 0; i < 3; i++) {
          final x = w * (0.2 + i * 0.28);
          final y = h * (0.66 + (i % 2) * 0.04);
          canvas.drawPath(
            Path()
              ..moveTo(x - w * 0.06, y)
              ..quadraticBezierTo(x - w * 0.04, y - h * 0.18, x, y - h * 0.14)
              ..quadraticBezierTo(x + w * 0.04, y - h * 0.22, x + w * 0.07, y)
              ..close(),
            Paint()..color = ink,
          );
          canvas.drawLine(
            Offset(x - w * 0.045, y),
            Offset(x - w * 0.045, y + h * 0.12),
            solid..strokeWidth = 3,
          );
          canvas.drawLine(
            Offset(x + w * 0.04, y),
            Offset(x + w * 0.04, y + h * 0.12),
            solid..strokeWidth = 3,
          );
        }
        break;

      case HeritageArtworkStyle.pepper:
        for (var i = 0; i < 3; i++) {
          final x = w * (0.24 + i * 0.26);
          _drawBowl(
            canvas,
            Offset(x, h * 0.72),
            w * 0.11,
            i == 1 ? ink : gold,
            cream,
          );
        }
        break;

      case HeritageArtworkStyle.fermentation:
        for (var i = 0; i < 4; i++) {
          final x = w * (0.17 + i * 0.22);
          final jarHeight = h * (i.isEven ? 0.38 : 0.3);
          _drawJar(
            canvas,
            Rect.fromLTWH(x - w * 0.06, h * 0.85 - jarHeight, w * 0.12, jarHeight),
            i.isEven ? stone : ink,
            gold,
          );
        }
        break;

      case HeritageArtworkStyle.nixtamal:
        for (var i = 0; i < 5; i++) {
          final x = w * (0.15 + i * 0.175);
          canvas.drawLine(
            Offset(x, h * 0.86),
            Offset(x + (i - 2) * w * 0.02, h * 0.34),
            Paint()..color = Colors.green.shade700..strokeWidth = 4,
          );
          canvas.drawOval(
            Rect.fromLTWH(x - w * 0.028, h * 0.4, w * 0.056, h * 0.09),
            Paint()..color = gold,
          );
        }
        break;

      case HeritageArtworkStyle.mezze:
        _drawBowl(canvas, Offset(w * 0.5, h * 0.58), w * 0.18, gold, ink);
        for (var i = 0; i < 6; i++) {
          final angle = i * math.pi / 3;
          _drawBowl(
            canvas,
            Offset(
              w * 0.5 + math.cos(angle) * w * 0.25,
              h * 0.58 + math.sin(angle) * h * 0.2,
            ),
            w * 0.075,
            i.isEven ? ink : stone,
            cream,
          );
        }
        break;

      case HeritageArtworkStyle.injera:
        _drawCircle(canvas, Offset(w * 0.5, h * 0.62), w * 0.34, cream);
        canvas.drawCircle(
          Offset(w * 0.5, h * 0.62),
          w * 0.34,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 5
            ..color = gold,
        );
        _drawBowl(canvas, Offset(w * 0.42, h * 0.56), w * 0.1, ink, cream);
        _drawBowl(canvas, Offset(w * 0.6, h * 0.68), w * 0.09, stone, cream);
        break;

      case HeritageArtworkStyle.festival:
        for (var i = 0; i < 7; i++) {
          final x = w * (0.12 + i * 0.126);
          final y = h * (0.28 + (i % 3) * 0.1);
          canvas.drawLine(
            Offset(x, 0),
            Offset(x, y - h * 0.06),
            Paint()..color = deep..strokeWidth = 1.5,
          );
          _drawCircle(canvas, Offset(x, y), h * 0.07, i.isEven ? gold : ink);
        }
        break;

      case HeritageArtworkStyle.manuscript:
        canvas.drawRect(
          Rect.fromLTWH(w * 0.24, h * 0.16, w * 0.52, h * 0.72),
          Paint()..color = cream,
        );
        for (var i = 0; i < 7; i++) {
          canvas.drawLine(
            Offset(w * 0.3, h * (0.28 + i * 0.07)),
            Offset(w * 0.7, h * (0.28 + i * 0.07)),
            Paint()
              ..color = ink.withValues(alpha: 0.6)
              ..strokeWidth = 2.5,
          );
        }
        _drawStar(canvas, Offset(w * 0.5, h * 0.22), h * 0.08, gold, ink);
        break;

      case HeritageArtworkStyle.atlas:
      case HeritageArtworkStyle.landscape:
        _drawGlobe(canvas, c, math.min(w, h) * 0.27, ink, gold, cream, deep);
        break;
    }
  }

  void _drawPatternPlate(
    Canvas canvas,
    double w,
    double h,
    Color ink,
    Color gold,
    Color cream,
  ) {
    switch (style) {
      case HeritageArtworkStyle.tilework:
        _drawStarTessellation(canvas, w, h, ink, gold, cream, 5);
        break;
      case HeritageArtworkStyle.silk:
      case HeritageArtworkStyle.kente:
      case HeritageArtworkStyle.andean:
        _drawWeave(canvas, w, h, ink, gold, cream, style);
        break;
      case HeritageArtworkStyle.indigo:
        _drawShibori(canvas, w, h, ink, gold, cream);
        break;
      case HeritageArtworkStyle.carpet:
        _drawMedallion(canvas, w, h, ink, gold, cream);
        break;
      case HeritageArtworkStyle.raga:
      case HeritageArtworkStyle.kora:
        for (var i = 0; i < 12; i++) {
          final x = w * (i + 0.5) / 12;
          canvas.drawLine(
            Offset(x, h * 0.08),
            Offset(x, h * 0.92),
            Paint()
              ..color = i.isEven ? ink : gold
              ..strokeWidth = 2,
          );
        }
        break;
      default:
        _drawStarTessellation(canvas, w, h, ink, gold, cream, 4);
    }
  }

  void _drawEmblemPlate(
    Canvas canvas,
    double w,
    double h,
    Color ink,
    Color gold,
    Color cream,
    Color deep,
  ) {
    final center = Offset(w / 2, h / 2);
    final radius = math.min(w, h) * 0.36;
    _drawCircle(canvas, center, radius, cream);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..color = ink,
    );
    _drawStar(canvas, center, radius * 0.78, gold, deep);
    _drawStar(canvas, center, radius * 0.42, cream, ink);
    for (var i = 0; i < 8; i++) {
      final angle = i * math.pi / 4;
      _drawCircle(
        canvas,
        center + Offset(math.cos(angle) * radius * 1.2, math.sin(angle) * radius * 1.2),
        3.5,
        gold,
      );
    }
  }

  void _drawStarTessellation(
    Canvas canvas,
    double w,
    double h,
    Color ink,
    Color gold,
    Color cream,
    int points,
  ) {
    final step = math.min(w, h) * 0.24;
    for (var y = step * 0.5; y < h + step; y += step) {
      for (var x = step * 0.5; x < w + step; x += step) {
        _drawStar(
          canvas,
          Offset(x, y),
          step * 0.42,
          x.round().isEven ? ink : gold,
          cream,
          points: points,
        );
      }
    }
  }

  void _drawWeave(
    Canvas canvas,
    double w,
    double h,
    Color ink,
    Color gold,
    Color cream,
    HeritageArtworkStyle style,
  ) {
    final palette = style == HeritageArtworkStyle.indigo
        ? [Colors.indigo.shade800, Colors.indigo.shade500, cream, gold]
        : style == HeritageArtworkStyle.andean
            ? [ink, gold, const Color(0xFF3E6B5C), cream]
            : [ink, gold, const Color(0xFFB23A2B), cream];

    final stripe = w / 14;
    for (var i = 0; i < 14; i++) {
      canvas.drawRect(
        Rect.fromLTWH(i * stripe, 0, stripe, h),
        Paint()..color = palette[i % palette.length].withValues(alpha: 0.85),
      );
      for (var j = 0; j < 7; j++) {
        final y = h * (j + 0.5) / 7;
        canvas.drawRect(
          Rect.fromLTWH(
            i * stripe + stripe * 0.22,
            y - h * 0.035,
            stripe * 0.56,
            h * 0.07,
          ),
          Paint()..color = palette[(i + j + 1) % palette.length],
        );
      }
    }
  }

  void _drawShibori(
    Canvas canvas,
    double w,
    double h,
    Color ink,
    Color gold,
    Color cream,
  ) {
    final indigo = Colors.indigo.shade900;
    canvas.drawRect(Offset.zero & Size(w, h), Paint()..color = indigo);
    final step = math.min(w, h) * 0.28;
    for (var y = step * 0.6; y < h + step; y += step) {
      for (var x = step * 0.6; x < w + step; x += step) {
        canvas.drawCircle(Offset(x, y), step * 0.36, Paint()..color = cream);
        canvas.drawCircle(
          Offset(x, y),
          step * 0.24,
          Paint()..color = indigo,
        );
        canvas.drawCircle(Offset(x, y), step * 0.11, Paint()..color = gold);
      }
    }
  }

  void _drawMedallion(
    Canvas canvas,
    double w,
    double h,
    Color ink,
    Color gold,
    Color cream,
  ) {
    final center = Offset(w / 2, h / 2);
    final r = math.min(w, h) * 0.34;
    canvas.drawRect(
      Rect.fromLTWH(w * 0.1, h * 0.14, w * 0.8, h * 0.72),
      Paint()..color = cream,
    );
    canvas.drawCircle(center, r, Paint()..color = ink);
    canvas.drawCircle(center, r * 0.76, Paint()..color = gold);
    _drawStar(canvas, center, r * 0.64, cream, ink, points: 8);
    _drawStar(canvas, center, r * 0.3, ink, gold, points: 8);
    for (var i = 0; i < 4; i++) {
      final angle = i * math.pi / 2 + math.pi / 4;
      _drawStar(
        canvas,
        center + Offset(math.cos(angle) * r * 1.32, math.sin(angle) * r * 1.12),
        r * 0.28,
        gold,
        ink,
        points: 8,
      );
    }
  }

  void _drawGlobe(
    Canvas canvas,
    Offset center,
    double radius,
    Color ink,
    Color gold,
    Color cream,
    Color deep,
  ) {
    canvas.drawCircle(center, radius, Paint()..color = cream);
    canvas.drawCircle(
      center,
      radius,
      Paint()..style = PaintingStyle.stroke..strokeWidth = 4..color = deep,
    );
    canvas.drawOval(
      Rect.fromCenter(center: center, width: radius, height: radius * 2),
      Paint()..style = PaintingStyle.stroke..strokeWidth = 2..color = ink,
    );
    canvas.drawLine(
      Offset(center.dx - radius, center.dy),
      Offset(center.dx + radius, center.dy),
      Paint()..color = ink..strokeWidth = 2,
    );
    final continents = [
      Offset(-0.35, -0.25),
      Offset(0.18, -0.38),
      Offset(0.3, 0.15),
      Offset(-0.2, 0.32),
    ];
    for (final offset in continents) {
      canvas.drawCircle(
        center + Offset(offset.dx * radius, offset.dy * radius),
        radius * 0.16,
        Paint()..color = gold,
      );
    }
    _drawStar(
      canvas,
      Offset(center.dx + radius * 1.3, center.dy - radius * 0.9),
      radius * 0.25,
      gold,
      deep,
    );
  }

  void _drawKnot(Canvas canvas, Offset center, double r, Color ink, Color gold) {
    for (var i = 0; i < 4; i++) {
      final angle = i * math.pi / 2;
      final c = center +
          Offset(math.cos(angle) * r * 0.5, math.sin(angle) * r * 0.5);
      canvas.drawCircle(
        c,
        r * 0.38,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 7
          ..color = i.isEven ? ink : gold,
      );
    }
    canvas.drawCircle(
      center,
      r * 0.2,
      Paint()..color = gold,
    );
  }

  void _drawBowl(
    Canvas canvas,
    Offset center,
    double r,
    Color fill,
    Color rim,
  ) {
    canvas.drawCircle(center, r, Paint()..color = fill);
    canvas.drawCircle(
      center,
      r * 0.78,
      Paint()..color = rim.withValues(alpha: 0.8),
    );
    canvas.drawCircle(center, r * 0.5, Paint()..color = fill);
  }

  void _drawJar(
    Canvas canvas,
    Rect rect,
    Color fill,
    Color rim,
  ) {
    final r = rect.width / 2;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(r * 0.7)),
      Paint()..color = fill,
    );
    canvas.drawRect(
      Rect.fromLTWH(rect.left + r * 0.35, rect.top - 5, rect.width * 0.3, 10),
      Paint()..color = rim,
    );
  }

  void _drawArch(
    Canvas canvas,
    double centerX,
    double bottomY,
    double halfWidth,
    double height,
    Color fill,
  ) {
    final path = Path()
      ..moveTo(centerX - halfWidth, bottomY)
      ..lineTo(centerX - halfWidth, bottomY - height * 0.55)
      ..arcToPoint(
        Offset(centerX + halfWidth, bottomY - height * 0.55),
        radius: Radius.circular(halfWidth),
      )
      ..lineTo(centerX + halfWidth, bottomY)
      ..close();
    canvas.drawPath(path, Paint()..color = fill);
  }

  void _drawCircle(Canvas canvas, Offset center, double r, Color fill) {
    canvas.drawCircle(center, r, Paint()..color = fill);
  }

  void _drawStar(
    Canvas canvas,
    Offset center,
    double radius,
    Color fill,
    Color outline, {
    int points = 8,
  }) {
    final path = Path();
    for (var i = 0; i < points * 2; i++) {
      final r = i.isEven ? radius : radius * 0.46;
      final angle = i * math.pi / points - math.pi / 2;
      final point = center + Offset(math.cos(angle) * r, math.sin(angle) * r);
      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    path.close();
    canvas.drawPath(path, Paint()..color = fill);
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = outline,
    );
  }

  @override
  bool shouldRepaint(covariant _HeritagePlatePainter oldDelegate) {
    return oldDelegate.style != style ||
        oldDelegate.accent != accent ||
        oldDelegate.secondary != secondary ||
        oldDelegate.variant != variant;
  }
}
