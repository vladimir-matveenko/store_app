import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_app/features/cart/domain/entity/product_in_cart_entity.dart';
import 'package:store_app/features/products/domain/entity/product_entity.dart';

part 'cart_event.freezed.dart';

@freezed
class CartEvent with _$CartEvent {
  const factory CartEvent.cartFetched() = CartFetched;

  const factory CartEvent.cartUpdated({
    required int cartId,
    required List<ProductInCartEntity> products,
  }) = CartUpdated;
}
