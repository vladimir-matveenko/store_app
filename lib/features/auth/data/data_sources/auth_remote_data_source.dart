import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/core/network/base_remote_data_source.dart';
import 'package:store_app/features/auth/data/models/auth_token_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthTokenModel?> login(String username, String password);

  Future<void> logout();
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl extends BaseRemoteDataSource
    implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this.dio);

  final Dio dio;

  @override
  Future<AuthTokenModel?> login(String username, String password) async {
    return makeRequest<AuthTokenModel?>(() async {
      final response = await dio.post(
        'auth/login',
        data: {'username': username, 'password': password},
        options: Options(extra: {'skipAuth': true}),
      );
      if (response.data != null) {
        return AuthTokenModel.fromJson(response.data);
      }
      return null;
    });
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
