import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/rating_stars.dart';

class ProductRatingWidget extends StatelessWidget {
  const new({super.key, required this.rating, this.useBlackText = true});

  final double? rating;
  final bool useBlackText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return Row(
      spacing: 4.0,
      children: [
        RatingStars(rating: rating ?? 0, emptyColor: theme.disabledColor),
        if (rating != null)
          Text(
            rating.toString(),
            style: textTheme.bodyMedium?.copyWith(
              color: useBlackText ? Colors.black : null,
            ),
          ),
      ],
    );
  }
}
