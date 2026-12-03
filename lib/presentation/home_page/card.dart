part of 'home_page.dart';

typedef OnLikeCallback = void Function(String title, bool isLiked)?;

class CardData {
  final String text;
  final String descriptionText;
  final IconData icon;
  final String? imageUrl;
  final VoidCallback? onLike;

  const CardData({
    required this.text,
    required this.descriptionText,
    this.icon = Icons.eighteen_up_rating_rounded,
    this.imageUrl,
    this.onLike,
  });
}

class Card1 extends StatefulWidget {
  final String text;
  final String descriptionText;
  final IconData icon;
  final String? imageUrl;
  final OnLikeCallback onLike;
  final VoidCallback? onTap;

  const Card1(
      this.text, {
        super.key,
        this.icon = Icons.eighteen_up_rating_rounded,
        required this.descriptionText,
        this.imageUrl,
        this.onLike,
        this.onTap
      });

  factory Card1.fromData(
      CardData data, {
        OnLikeCallback onLike,
        VoidCallback? onTap,
  }) => Card1(
    data.text,
    descriptionText: data.descriptionText,
    icon: data.icon,
    imageUrl: data.imageUrl,
    onLike: onLike,
    onTap: onTap,
  );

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
          margin: const EdgeInsets.all(16),
      constraints: const BoxConstraints(minHeight: 140),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.black,
          width: 2,
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.amber,
            spreadRadius: 5,
            offset: Offset(0, 5),
            blurRadius: 50,
          ),
        ],
        gradient: const RadialGradient(
          colors: [Colors.red, Colors.blue],
        ),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                width: 100,
                height: 120,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.network(
                        widget.imageUrl ?? '',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                        const Placeholder(),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.orangeAccent,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(20),
                          ),
                        ),
                        padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                        child: Text(
                          'скидка 20%',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: Colors.black),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Flexible(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.text,
                      style: Theme.of(context)
                          .textTheme
                          .headlineLarge,
                    ),
                    Text(
                      widget.descriptionText,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 8.0,
                      right: 16,
                      bottom: 16,
                    ),
                    child: Icon(widget.icon),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isLiked = !isLiked;
                        });
                        widget.onLike?.call(widget.text, isLiked);
                      },

                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isLiked = !isLiked;
                            rotationCount++;
                          });

                          widget.onLike?.call(widget.text, isLiked);
                        },
                        child: TweenAnimationBuilder<double>(
                          key: ValueKey(rotationCount),
                          tween: Tween(begin: 0, end: 1),
                          duration: const Duration(milliseconds: 1000),
                          curve: Curves.easeInOut,
                          builder: (context, value, child) {
                            final scale = 1.0 + 5.5 * math.sin(value * math.pi);

                            return Transform.rotate(
                              angle: value * 2 * math.pi * 10,
                              child: Transform.scale(
                                scale: scale,
                                child: child,
                              ),
                            );
                          },
                          child: Icon(
                            isLiked ? Icons.favorite : Icons.favorite_border,
                            color: isLiked ? Colors.redAccent : Colors.black,
                            size: 28,
                          ),
                        ),
                      ),

                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    )
    );
  }
}
