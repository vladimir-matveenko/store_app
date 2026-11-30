import 'package:dartz/dartz.dart';
import 'package:store_app/core/error/failure.dart';
import 'package:store_app/features/cart/domain/entity/cart_entity.dart';
import 'package:store_app/features/cart/domain/entity/product_in_cart_entity.dart';

abstract class CartRepository {
  Future<Either<Failure, List<CartEntity>>> fetchCartByUserId(
    int userId, {
    int? offset,
    int? limit,
  });

  Future<Either<Failure, CartEntity>> updateCart({
    required int cartId,
    required List<ProductInCartEntity> products,
  });
}
