import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_app/features/cart/domain/entity/product_in_cart_entity.dart';

import '../../../../app/utils/utils.dart';

part 'product_in_cart_model.freezed.dart';

part 'product_in_cart_model.g.dart';

@freezed
abstract class ProductInCartModel with _$ProductInCartModel {
  const ProductInCartModel._();

  const factory ProductInCartModel({
    int? id,
    String? title,
    double? price,
    int? quantity,
    double? total,
    double? discountPercentage,
    double? discountedTotal,
    String? thumbnail,
  }) = _ProductInCartModel;

  factory ProductInCartModel.fromJson(Map<String, dynamic> json) =>
      _$ProductInCartModelFromJson(json);

  static List<ProductInCartModel> fromList(List<dynamic> list) {
    return AppUtils.parseList<ProductInCartModel>(
      list,
      ProductInCartModel.fromJson,
    );
  }
}

extension ProductInCartModelExt on ProductInCartModel {
  ProductInCartEntity toEntity() => ProductInCartEntity(
    id: id,
    title: title,
    price: price,
    quantity: quantity,
    total: total,
    discountPercentage: discountPercentage,
    discountedTotal: discountedTotal,
    thumbnail: thumbnail,
  );
}
