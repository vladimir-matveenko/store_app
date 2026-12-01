import 'package:carousel_slider/carousel_controller.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/app/routes/pages.dart';
import 'package:store_app/core/presentation/widgets/app_loader.dart';
import 'package:store_app/core/presentation/widgets/carousel_slider.dart';
import 'package:store_app/core/presentation/widgets/full_screen_image.dart';
import 'package:store_app/features/cart/domain/entity/product_in_cart_entity.dart';
import 'package:store_app/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:store_app/features/cart/presentation/bloc/cart_event.dart';
import 'package:store_app/features/products/presentation/bloc/products_bloc.dart';
import 'package:store_app/features/products/presentation/bloc/products_state.dart';
import 'package:store_app/features/products/presentation/widgets/carousel_slider_item.dart';
import 'package:store_app/features/products/presentation/widgets/price_widget.dart';
import 'package:store_app/features/products/presentation/widgets/product_rating_widget.dart';
import 'package:store_app/features/products/utils.dart';

class AboutProduct extends StatefulWidget {
  const new({super.key});

  @override
  State<AboutProduct> createState() => _AboutProductState();
}

class _AboutProductState extends State<AboutProduct> {
  late CartBloc bloc;
  final controller = CarouselSliderController();

  @override
  void initState() {
    super.initState();
    bloc = context.read<CartBloc>();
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
            : state.product != null
            ? Padding(
                padding: const .all(16.0),
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Column(
                    spacing: 8.0,
                    crossAxisAlignment: .start,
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
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          Text(
                            state.product?.title ?? '',
                            style: textTheme.bodyLarge?.copyWith(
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
                                  style: textTheme.bodyLarge,
                                ),
                                TextSpan(
                                  text: state.product?.brand ?? 'No brand',
                                  style: textTheme.bodyLarge?.copyWith(
                                    fontStyle: .italic,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (state.product?.shippingInformation != null)
                            Text(
                              state.product!.shippingInformation!,
                              style: textTheme.bodyMedium,
                            ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          PriceWidget(
                            useBlackText: false,
                            price: state.product?.price ?? 0,
                            discountPercentage:
                                state.product?.discountPercentage,
                          ),
                          ElevatedButton(
                            onPressed: () {
                              if (bloc.state.cart?.products.contains(
                                    state.product,
                                  ) ==
                                  false) {
                                bloc.add(
                                  CartUpdated(
                                    cartId: bloc.state.cart?.id ?? 0,
                                    products: [
                                      ProductInCartEntity(
                                        id: state.product?.id,
                                        quantity: 1,
                                      ),
                                    ],
                                  ),
                                );
                              }
                              context.push(Pages.cart);
                            },
                            child: Text('productScreen.toCart'.tr()),
                          ),
                        ],
                      ),
                      Row(
                        spacing: 4.0,
                        children: [
                          ProductRatingWidget(rating: state.product?.rating),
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
                        style: textTheme.bodyLarge,
                      ),
                      Text(
                        '${state.product?.description}',
                        style: textTheme.bodyMedium,
                      ),
                      if (state.product?.warrantyInformation != null)
                        Text(
                          '${'productScreen.warranty'.tr()}: ${state.product?.warrantyInformation}',
                          style: textTheme.bodyMedium,
                        ),
                    ],
                  ),
                ),
              )
            : const SizedBox();
      },
    );
  }
}
