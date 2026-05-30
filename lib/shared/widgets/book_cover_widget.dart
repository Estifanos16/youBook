import 'package:flutter/material.dart';

/// Renders a colored book cover tile with gradient + title/author text overlay.
/// Used everywhere a cover image should appear.
class BookCoverWidget extends StatelessWidget {
  final String title;
  final String authorName;
  final String coverColorHex;
  final double width;
  final double height;
  final bool showText;

  const BookCoverWidget({
    super.key,
    required this.title,
    required this.authorName,
    required this.coverColorHex,
    this.width = 80,
    this.height = 115,
    this.showText = true,
  });

  Color _parseHex(String hex) {
    try {
      final h = hex.replaceAll('#', '');
      return Color(int.parse('FF$h', radix: 16));
    } catch (_) {
      return const Color(0xFF4F46E5);
    }
  }

  @override
  Widget build(BuildContext context) {
    final base = _parseHex(coverColorHex);
    final darker = HSLColor.fromColor(base).withLightness(
      (HSLColor.fromColor(base).lightness - 0.15).clamp(0.0, 1.0),
    ).toColor();

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [base, darker],
        ),
        boxShadow: [
          BoxShadow(
            color: base.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          children: [
            // Decorative lines
            Positioned(
              top: 12,
              left: 0,
              right: 0,
              child: Column(
                children: List.generate(
                  3,
                  (i) => Container(
                    margin: const EdgeInsets.only(bottom: 4, left: 10, right: 10),
                    height: 2,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ),
              ),
            ),
            // Gradient overlay at bottom for text readability
            if (showText)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                    ),
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        authorName,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.75),
                          fontSize: 7,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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

/// Avatar circle for author profile images — rendered from initials with a hex color.
class AuthorAvatarWidget extends StatelessWidget {
  final String name;
  final String colorHex;
  final double size;
  final bool showRing;

  const AuthorAvatarWidget({
    super.key,
    required this.name,
    required this.colorHex,
    this.size = 48,
    this.showRing = false,
  });

  Color _parseHex(String hex) {
    try {
      return Color(int.parse('FF${hex.replaceAll('#', '')}', radix: 16));
    } catch (_) {
      return const Color(0xFF4F46E5);
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _parseHex(colorHex);
    final initials = name.trim().split(' ').take(2).map((w) => w.isEmpty ? '' : w[0].toUpperCase()).join();

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        border: showRing
            ? Border.all(color: Theme.of(context).colorScheme.primary, width: 2)
            : null,
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.4), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.35,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
