import 'package:equatable/equatable.dart';
import 'package:store_app/features/products/domain/entity/dimensions_entity.dart';
import 'package:store_app/features/products/domain/entity/meta_entity.dart';
import 'package:store_app/features/products/domain/entity/reviews_entity.dart';

class ProductEntity extends Equatable {
  const ProductEntity({
    this.id,
    required this.title,
    this.description,
    required this.category,
    required this.price,
    this.discountPercentage,
    this.rating,
    this.stock,
    this.tags,
    this.brand,
    this.sku,
    this.weight,
    this.dimensions,
    this.warrantyInformation,
    this.shippingInformation,
    this.availabilityStatus,
    this.reviews,
    this.returnPolicy,
    this.minimumOrderQuantity,
    this.meta,
    this.images,
    this.thumbnail,
  });

  final int? id;
  final String title;
  final String? description;
  final String category;
  final double price;
  final double? discountPercentage;
  final double? rating;
  final int? stock;
  final List<String>? tags;
  final String? brand;
  final String? sku;
  final int? weight;
  final DimensionsEntity? dimensions;
  final String? warrantyInformation;
  final String? shippingInformation;
  final String? availabilityStatus;
  final List<ReviewsEntity>? reviews;
  final String? returnPolicy;
  final int? minimumOrderQuantity;
  final MetaEntity? meta;
  final List<String>? images;
  final String? thumbnail;

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    category,
    price,
    discountPercentage,
    rating,
    stock,
    tags,
    brand,
    sku,
    weight,
    dimensions,
    warrantyInformation,
    shippingInformation,
    availabilityStatus,
    reviews,
    returnPolicy,
    minimumOrderQuantity,
    meta,
    images,
    thumbnail,
  ];
}
