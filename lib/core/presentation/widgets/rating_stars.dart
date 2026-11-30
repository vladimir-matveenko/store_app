import 'package:material_ui/material_ui.dart';

class RatingStars extends StatelessWidget {
  const RatingStars({
    super.key,
    required this.rating,
    this.size = 20,
    this.color = Colors.amber,
    this.emptyColor = Colors.grey,
  });

  final double rating;
  final double size;
  final Color color;
  final Color emptyColor;

  @override
  Widget build(BuildContext context) {
    final normalizedRating = rating.clamp(0.0, 5.0);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final fill = (normalizedRating - index).clamp(0.0, 1.0);

        return Stack(
          children: [
            Icon(Icons.star, size: size, color: emptyColor),
            ClipRect(
              child: Align(
                alignment: Alignment.centerLeft,
                widthFactor: fill,
                child: Icon(Icons.star, size: size, color: color),
              ),
            ),
          ],
        );
      }),
    );
  }
}
