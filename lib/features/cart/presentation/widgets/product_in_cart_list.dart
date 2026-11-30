import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:store_app/core/presentation/widgets/image_box.dart';
import 'package:store_app/core/presentation/widgets/scroll_up_wrapper.dart';
import 'package:store_app/core/presentation/widgets/value_counter.dart';
import 'package:store_app/features/cart/domain/entity/product_in_cart_entity.dart';
import 'package:store_app/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:store_app/features/cart/presentation/bloc/cart_event.dart';
import 'package:store_app/features/products/presentation/widgets/price_widget.dart';

class ProductInCartList extends StatelessWidget {
  const new({
    super.key,
    required this.products,
    required this.scrollController,
  });

  final List<ProductInCartEntity> products;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bloc = context.read<CartBloc>();
    return ScrollUpWrapper(
      controller: scrollController,
      child: ListView.separated(
        controller: scrollController,
        itemCount: products.length,
        physics: const ClampingScrollPhysics(),
        padding: const .symmetric(vertical: 16.0),
        shrinkWrap: true,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListItem(
            key: ValueKey(product.id),
            product: product,
            onQuantityChanged: (quantity) {
              bloc.add(
                CartUpdated(
                  cartId: bloc.state.cart?.id ?? 0,
                  products: [
                    ProductInCartEntity(id: product.id, quantity: quantity),
                  ],
                ),
              );
            },
          );
        },
        separatorBuilder: (context, index) => Divider(
          height: 16.0,
          thickness: 1.0,
          color: theme.unselectedWidgetColor,
        ),
      ),
    );
  }
}

class ListItem extends StatelessWidget {
  const ListItem({
    super.key,
    required this.product,
    required this.onQuantityChanged,
  });

  final ProductInCartEntity product;
  final Function(int) onQuantityChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Row(
          spacing: 12.0,
          crossAxisAlignment: .center,
          children: [
            SizedBox(
              width: 120.0,
              height: 120.0,
              child: ImageBox(
                imageUrl: product.thumbnail ?? '',
                fit: BoxFit.cover,
              ),
            ),
            Text(
              product.title ?? '',
              style: textTheme.bodyMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        Row(
          spacing: 12.0,
          mainAxisAlignment: .start,
          children: [
            ValueCounter(
              initialValue: product.quantity ?? 1,
              minValue: 1,
              onChanged: onQuantityChanged,
            ),
            PriceWidget(
              useBlackText: false,
              price: product.price ?? 0,
              discountPercentage: product.discountPercentage,
            ),
          ],
        ),
      ],
    );
  }
}
