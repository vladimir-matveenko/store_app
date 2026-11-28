import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/app/constants/app_enums.dart';
import 'package:store_app/core/domain/usecases/usecase.dart';
import 'package:store_app/core/error/failure.dart';

import '../../../profile/domain/entity/user_entity.dart';
import '../repository/users_repository.dart';

@lazySingleton
class FetchUsersUseCase implements UseCase<List<UserEntity>, FetchUsersParams> {
  FetchUsersUseCase(this.repository);

  final UsersRepository repository;

  @override
  Future<Either<Failure, List<UserEntity>>> call(
    FetchUsersParams params,
  ) async {
    return await repository.fetchUsers(
      search: params.search,
      sorting: params.sorting,
      offset: params.offset,
      limit: params.limit,
    );
  }
}

class FetchUsersParams {
  FetchUsersParams({this.search, this.sorting, this.offset, this.limit});

  final String? search;
  final Sorting? sorting;
  final int? offset;
  final int? limit;
}
