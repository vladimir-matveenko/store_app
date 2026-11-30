import 'package:equatable/equatable.dart';
import 'package:store_app/features/cart/domain/entity/product_in_cart_entity.dart';

class CartEntity extends Equatable {
  const CartEntity({
    required this.id,
    required this.products,
    required this.total,
    this.discountedTotal,
    required this.userId,
    required this.totalProducts,
    required this.totalQuantity,
  });

  final int id;
  final List<ProductInCartEntity> products;
  final double total;
  final double? discountedTotal;
  final int userId;
  final int totalProducts;
  final int totalQuantity;

  @override
  List<Object?> get props => [
    id,
    products,
    total,
    discountedTotal,
    userId,
    totalProducts,
    totalQuantity,
  ];
}
