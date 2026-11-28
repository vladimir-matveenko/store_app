import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  const ProductEntity({
    required this.id,
    required this.title,
    required this.slug,
    required this.price,
    this.discountPercentage,
    required this.description,
    required this.category,
    required this.images,
    this.creationAt,
    this.updatedAt,
  });

  final String id;
  final String title;
  final String slug;
  final double price;
  final double? discountPercentage;
  final String description;
  final String category;
  final List<String> images;
  final DateTime? creationAt;
  final DateTime? updatedAt;

  @override
  List<Object?> get props => [
    id,
    title,
    slug,
    price,
    discountPercentage,
    description,
    category,
    images,
    creationAt,
    updatedAt,
  ];
}
