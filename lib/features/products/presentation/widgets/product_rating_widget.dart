import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/rating_stars.dart';
import 'package:store_app/features/products/domain/entity/product_entity.dart';

class ProductRatingWidget extends StatelessWidget {
  const new({super.key, required this.product});

  final ProductEntity product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return Row(
      spacing: 4.0,
      children: [
        RatingStars(
          rating: product.rating ?? 0,
          emptyColor: theme.disabledColor,
        ),
        if (product.rating != null)
          Text(
            product.rating.toString(),
            style: textTheme.bodyMedium?.copyWith(color: Colors.black),
          ),
      ],
    );
  }
}
