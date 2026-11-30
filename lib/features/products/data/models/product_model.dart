import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_app/features/products/data/models/dimensions_model.dart';
import 'package:store_app/features/products/data/models/meta_model.dart';
import 'package:store_app/features/products/data/models/reviews_model.dart';
import 'package:store_app/features/products/domain/entity/product_entity.dart';

import '../../../../app/utils/utils.dart';

part 'product_model.freezed.dart';

part 'product_model.g.dart';

@freezed
abstract class ProductModel with _$ProductModel {
  const ProductModel._();

  const factory ProductModel({
    int? id,
    String? title,
    String? description,
    String? category,
    double? price,
    double? discountPercentage,
    double? rating,
    int? stock,
    List<String>? tags,
    String? brand,
    String? sku,
    int? weight,
    DimensionsModel? dimensions,
    String? warrantyInformation,
    String? shippingInformation,
    String? availabilityStatus,
    List<ReviewsModel>? reviews,
    String? returnPolicy,
    int? minimumOrderQuantity,
    MetaModel? meta,
    List<String>? images,
    String? thumbnail,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  static List<ProductModel> fromList(List<dynamic> list) {
    return AppUtils.parseList<ProductModel>(list, ProductModel.fromJson);
  }
}

extension ProductModelExt on ProductModel {
  ProductEntity toEntity() => ProductEntity(
    id: id,
    title: title ?? '',
    description: description,
    category: category ?? '',
    price: price ?? 0,
    discountPercentage: discountPercentage,
    rating: rating,
    stock: stock,
    tags: tags,
    brand: brand,
    sku: sku,
    weight: weight,
    dimensions: dimensions?.toEntity(),
    warrantyInformation: warrantyInformation,
    shippingInformation: shippingInformation,
    availabilityStatus: availabilityStatus,
    reviews: reviews?.map((e) => e.toEntity()).toList(),
    returnPolicy: returnPolicy,
    minimumOrderQuantity: minimumOrderQuantity,
    meta: meta?.toEntity(),
    images: images,
    thumbnail: thumbnail,
  );
}
