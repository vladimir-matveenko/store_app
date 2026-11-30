import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/core/error/failure.dart';
import 'package:store_app/core/error/mapper.dart';
import 'package:store_app/features/cart/data/data_sources/cart_remote_data_source.dart';
import 'package:store_app/features/cart/data/models/cart_model.dart';
import 'package:store_app/features/cart/domain/entity/cart_entity.dart';
import 'package:store_app/features/cart/domain/entity/product_in_cart_entity.dart';
import 'package:store_app/features/cart/domain/repository/carts_repository.dart';

@LazySingleton(as: CartRepository)
class CartRepositoryImpl implements CartRepository {
  CartRepositoryImpl(this._cartRemoteDataSource);

  final CartRemoteDataSource _cartRemoteDataSource;

  @override
  Future<Either<Failure, List<CartEntity>>> fetchCartByUserId(
    int userId, {
    int? offset,
    int? limit,
  }) async {
    try {
      final carts = await _cartRemoteDataSource.fetchCartByUserId(
        userId,
        offset: offset,
        limit: limit,
      );
      final list = carts?.map((e) => e.toEntity()).toList() ?? [];
      return Right(list);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }

  @override
  Future<Either<Failure, CartEntity>> updateCart({
    required int cartId,
    required List<ProductInCartEntity> products,
  }) async {
    try {
      final cart = await _cartRemoteDataSource.updateCart(
        cartId: cartId,
        products: products.map((e) => e.toModel()).toList(),
      );
      return Right(cart!.toEntity());
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }
}
