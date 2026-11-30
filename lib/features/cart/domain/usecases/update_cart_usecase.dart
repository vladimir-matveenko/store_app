import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/core/domain/usecases/usecase.dart';
import 'package:store_app/core/error/failure.dart';
import 'package:store_app/features/cart/domain/entity/cart_entity.dart';
import 'package:store_app/features/cart/domain/entity/product_in_cart_entity.dart';
import 'package:store_app/features/cart/domain/repository/carts_repository.dart';

@lazySingleton
class UpdateCartUseCase implements UseCase<CartEntity, UpdateCartParams> {
  UpdateCartUseCase(this._repository);

  final CartRepository _repository;

  @override
  Future<Either<Failure, CartEntity>> call(UpdateCartParams params) async {
    return await _repository.updateCart(
      cartId: params.cartId,
      products: params.products,
    );
  }
}

class UpdateCartParams {
  UpdateCartParams({required this.cartId, required this.products});

  final int cartId;
  final List<ProductInCartEntity> products;
}
