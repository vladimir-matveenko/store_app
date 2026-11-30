import 'package:equatable/equatable.dart';
import 'package:store_app/features/cart/data/models/product_in_cart_model.dart';

class ProductInCartEntity extends Equatable {
  const ProductInCartEntity({
    this.id,
    this.title,
    this.price,
    this.quantity,
    this.total,
    this.discountPercentage,
    this.discountedTotal,
    this.thumbnail,
  });

  final int? id;
  final String? title;
  final double? price;
  final int? quantity;
  final double? total;
  final double? discountPercentage;
  final double? discountedTotal;
  final String? thumbnail;

  @override
  List<Object?> get props =>
      [
        id,
        title,
        price,
        quantity,
        total,
        discountPercentage,
        discountedTotal,
        thumbnail,
      ];
}

extension ProductInCartEntityExt on ProductInCartEntity {
  ProductInCartModel toModel() =>
      ProductInCartModel(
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
