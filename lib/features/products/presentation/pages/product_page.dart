import 'package:carousel_slider/carousel_controller.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/carousel_slider.dart';
import 'package:store_app/core/presentation/widgets/full_screen_image.dart';
import 'package:store_app/features/products/presentation/bloc/products_bloc.dart';
import 'package:store_app/features/products/presentation/bloc/products_event.dart';
import 'package:store_app/features/products/presentation/widgets/carousel_slider_item.dart';
import 'package:store_app/features/products/presentation/widgets/price_widget.dart';
import 'package:store_app/features/products/presentation/widgets/product_rating_widget.dart';
import 'package:store_app/features/products/utils.dart';

import '../../../../core/presentation/widgets/app_loader.dart';
import '../bloc/products_state.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key, required this.id});

  final String id;

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final controller = CarouselSliderController();

  @override
  void initState() {
    super.initState();
    context.read<ProductsBloc>().add(ProductFetched(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return BlocBuilder<ProductsBloc, ProductsState>(
      builder: (context, state) {
        final reviews = state.product?.reviews?.length ?? 0;
        final reviewsColor = reviews > 0
            ? theme.colorScheme.primary
            : theme.disabledColor;
        return state.isProductLoading
            ? const AppLoader()
            : Padding(
                padding: const .all(16.0),
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: .start,
                    spacing: 8.0,
                    children: [
                      CarouselSliderWidget(
                        itemCount: state.product?.images?.length ?? 0,
                        initialPage: 0,
                        itemBuilder: (context, index, x) {
                          final image = state.product?.images?[index];
                          return GestureDetector(
                            onTap: () {
                              FullScreenImage.show(context, imageUrl: image!);
                            },
                            child: CarouselSliderItem(
                              image: image,
                              current: index,
                              total: state.product?.images?.length,
                            ),
                          );
                        },
                        controller: controller,
                      ),
                      Container(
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
                          crossAxisAlignment: .start,
                          children: [
                            Row(
                              mainAxisAlignment: .spaceBetween,
                              children: [
                                Text(
                                  '${state.product?.title}',
                                  style: textTheme.bodyLarge?.copyWith(
                                    color: Colors.black,
                                    fontWeight: .w600,
                                  ),
                                ),
                                if (state.product?.availabilityStatus != null)
                                  Text(
                                    state.product!.availabilityStatus!,
                                    style: textTheme.bodyLarge?.copyWith(
                                      color: ProductsUtils.getAvailabilityColor(
                                        context,
                                        availability:
                                            state.product!.availabilityStatus!,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: .spaceBetween,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: '${'productScreen.brand'.tr()}: ',
                                        style: textTheme.bodyLarge?.copyWith(
                                          color: Colors.black,
                                        ),
                                      ),
                                      TextSpan(
                                        text:
                                            state.product?.brand ?? 'No brand',
                                        style: textTheme.bodyLarge?.copyWith(
                                          color: Colors.black,
                                          fontStyle: .italic,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (state.product?.shippingInformation != null)
                                  Text(
                                    state.product!.shippingInformation!,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: Colors.black,
                                    ),
                                  ),
                              ],
                            ),
                            PriceWidget(
                              price: state.product?.price ?? 0,
                              discountPercentage:
                                  state.product?.discountPercentage,
                            ),
                            Row(
                              spacing: 4.0,
                              children: [
                                if (state.product != null)
                                  ProductRatingWidget(product: state.product!),
                                Text(
                                  'productScreen.reviews'.plural(reviews),
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: reviewsColor,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              '${'productScreen.category'.tr()}: ${state.product?.category}',
                              style: textTheme.bodyLarge?.copyWith(
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              '${state.product?.description}',
                              style: textTheme.bodyMedium?.copyWith(
                                color: Colors.black,
                              ),
                            ),
                            if (state.product?.warrantyInformation != null)
                              Text(
                                '${'productScreen.warranty'.tr()}: ${state.product?.warrantyInformation}',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: Colors.black,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
      },
    );
  }
}
