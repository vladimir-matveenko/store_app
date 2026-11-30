import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_app/features/cart/data/models/product_in_cart_model.dart';
import 'package:store_app/features/cart/domain/entity/cart_entity.dart';
import 'package:store_app/features/products/data/models/product_model.dart';

import '../../../../app/utils/utils.dart';

part 'cart_model.freezed.dart';

part 'cart_model.g.dart';

@freezed
abstract class CartModel with _$CartModel {
  const CartModel._();

  const factory CartModel({
    required int id,
    @JsonKey(defaultValue: []) required List<ProductInCartModel> products,
    @JsonKey(defaultValue: 0) required double total,
    double? discountedTotal,
    required int userId,
    required int totalProducts,
    required int totalQuantity,
  }) = _CartModel;

  factory CartModel.fromJson(Map<String, dynamic> json) =>
      _$CartModelFromJson(json);

  static List<CartModel> fromList(List<dynamic> list) {
    return AppUtils.parseList<CartModel>(list, CartModel.fromJson);
  }
}

extension CartModelExt on CartModel {
  CartEntity toEntity() => CartEntity(
    id: id,
    products: products.map((e) => e.toEntity()).toList(),
    total: total,
    discountedTotal: discountedTotal,
    userId: userId,
    totalProducts: totalProducts,
    totalQuantity: totalQuantity,
  );
}
