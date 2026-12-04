
part of 'home_page.dart';

typedef OnLikeCallback = void Function(String title, bool isLiked);

class Card1 extends StatefulWidget {
  final CardData data;
  final OnLikeCallback? onLike;
  final VoidCallback? onTap;

  const Card1({
    super.key,
    required this.data,
    this.onLike,
    this.onTap,
  });

  @override
  State<Card1> createState() => _Card1State();
}

class _Card1State extends State<Card1> {
  bool isLiked = false;
  int rotationCount = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.black12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 90,
                height: 110,
                child: Image.asset(
                  widget.data.imageUrl ?? '',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                  const ColoredBox(
                    color: Color(0xFFE0E0E0),
                    child: Center(
                      child: Icon(Icons.movie, size: 45),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.data.text,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.data.descriptionText,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Icon(widget.data.icon),
                const SizedBox(height: 40),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isLiked = !isLiked;
                      rotationCount++;
                    });

                    widget.onLike?.call(
                      widget.data.text,
                      isLiked,
                    );
                  },
                  child: TweenAnimationBuilder<double>(
                    key: ValueKey(rotationCount),
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(
                      milliseconds: 1200,
                    ),
                    builder: (context, value, child) {
                      final scale =
                          1.0 + 1.0 * math.sin(value * math.pi);

                      return Transform.rotate(
                        angle: value * 2 * math.pi * 5,
                        child: Transform.scale(
                          scale: scale,
                          child: child,
                        ),
                      );
                    },
                    child: Icon(
                      isLiked
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: isLiked
                          ? Colors.red
                          : Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
