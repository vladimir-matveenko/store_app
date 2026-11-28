import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/app/constants/app_enums.dart';
import 'package:store_app/core/domain/usecases/usecase.dart';
import 'package:store_app/core/error/failure.dart';
import 'package:store_app/features/products/domain/entity/product_entity.dart';
import 'package:store_app/features/products/domain/repository/products_repository.dart';

@lazySingleton
class FetchProductsUseCase
    implements UseCase<List<ProductEntity>, FetchProductsParams> {
  FetchProductsUseCase(this.repository);

  final ProductsRepository repository;

  @override
  Future<Either<Failure, List<ProductEntity>>> call(
    FetchProductsParams params,
  ) async {
    return await repository.fetchProducts(
      categoryId: params.categoryId,
      search: params.search,
      sorting: params.sorting,
      offset: params.offset,
      limit: params.limit,
    );
  }
}

class FetchProductsParams {
  FetchProductsParams({
    this.categoryId,
    this.search,
    this.sorting,
    this.offset,
    this.limit,
  });

  final String? categoryId;
  final String? search;
  final ProductsSorting? sorting;
  final int? offset;
  final int? limit;
}
