import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/core/domain/usecases/usecase.dart';
import 'package:store_app/core/error/failure.dart';
import 'package:store_app/features/cart/domain/entity/cart_entity.dart';
import 'package:store_app/features/cart/domain/repository/carts_repository.dart';

@lazySingleton
class FetchCartUseCase implements UseCase<List<CartEntity>, FetchCartParams> {
  FetchCartUseCase(this._repository);

  final CartRepository _repository;

  @override
  Future<Either<Failure, List<CartEntity>>> call(FetchCartParams params) async {
    return await _repository.fetchCartByUserId(
      params.userId,
      limit: params.limit,
      offset: params.offset,
    );
  }
}

class FetchCartParams {
  FetchCartParams({required this.userId, this.limit, this.offset});

  final int userId;
  final int? limit;
  final int? offset;
}
