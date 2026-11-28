import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/core/domain/usecases/usecase.dart';
import 'package:store_app/core/error/failure.dart';
import 'package:store_app/features/auth/domain/entity/auth_token_entity.dart';
import 'package:store_app/features/auth/domain/repository/auth_repository.dart';

@lazySingleton
class LoginUseCase implements UseCase<AuthTokenEntity, LoginParams> {
  LoginUseCase(this.repository);

  final AuthRepository repository;

  @override
  Future<Either<Failure, AuthTokenEntity>> call(params) async {
    return await repository.login(
      username: params.username,
      password: params.password,
    );
  }
}

class LoginParams {
  LoginParams({required this.username, required this.password});

  final String username;
  final String password;
}
