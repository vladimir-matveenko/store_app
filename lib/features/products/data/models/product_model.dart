import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_app/features/products/domain/entity/product_entity.dart';

import '../../../../app/utils/utils.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
abstract class ProductModel with _$ProductModel {
  const ProductModel._();

  const factory ProductModel({
    @JsonKey(includeToJson: false, includeFromJson: true) int? id,
    required String title,
    @JsonKey(includeToJson: false, includeFromJson: true) String? slug,
    required double price,
    required String description,
    double? discountPercentage,
    @JsonKey(includeToJson: false, includeFromJson: true) String? category,
    @JsonKey(includeToJson: true, includeFromJson: false) int? categoryId,
    @JsonKey(defaultValue: []) required List<String> images,
    DateTime? creationAt,
    DateTime? updatedAt,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  static List<ProductModel> fromList(List<dynamic> list) {
    return AppUtils.parseList<ProductModel>(list, ProductModel.fromJson);
  }
}

extension ProductModelExt on ProductModel {
  ProductEntity toEntity() => ProductEntity(
    id: id.toString(),
    title: title,
    slug: slug ?? '',
    price: price,
    discountPercentage: discountPercentage,
    description: description,
    category: category ?? '',
    images: images,
    creationAt: creationAt,
    updatedAt: updatedAt,
  );
}
