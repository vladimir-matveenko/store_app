import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/image_box.dart';
import 'package:store_app/features/products/presentation/widgets/price_widget.dart';
import 'package:store_app/features/products/presentation/widgets/product_rating_widget.dart';

import '../../../../app/routes/pages.dart';
import '../../domain/entity/product_entity.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key, required this.product});

  final ProductEntity product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final reviewsColor = product.reviews?.isNotEmpty == true
        ? theme.colorScheme.primary
        : theme.disabledColor;
    return GestureDetector(
      onTap: () {
        context.go('${Pages.products}/${product.id}');
      },
      child: AspectRatio(
        aspectRatio: 1.0,
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: .circular(12.0),
                child: ImageBox(
                  imageUrl: product.images?.first ?? product.thumbnail ?? '',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white24.withValues(alpha: 0.7),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(12.0),
                    bottomRight: Radius.circular(12.0),
                  ),
                ),
                child: Column(
                  spacing: 8.0,
                  mainAxisSize: .min,
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      product.title,
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.black,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      spacing: 4.0,
                      children: [
                        ProductRatingWidget(rating: product.rating),
                        Icon(Icons.comment, size: 16.0, color: reviewsColor),
                        Text(
                          (product.reviews?.length ?? 0).toString(),
                          style: textTheme.bodyMedium?.copyWith(
                            color: reviewsColor,
                          ),
                        ),
                      ],
                    ),
                    PriceWidget(
                      price: product.price,
                      discountPercentage: product.discountPercentage,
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
