import 'package:dartz/dartz.dart';
import 'package:store_app/app/constants/app_enums.dart';
import 'package:store_app/core/error/failure.dart';

import '../../../profile/domain/entity/user_entity.dart';

abstract class UsersRepository {
  Future<Either<Failure, bool>> createUser({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String password,
    required String role,
    required String avatarUrl,
  });

  Future<Either<Failure, List<UserEntity>>> fetchUsers({
    String? search,
    Sorting? sorting,
    int? offset,
    int? limit,
  });

  Future<Either<Failure, UserEntity>> fetchUser({String? id});
}
