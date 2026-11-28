import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/app/constants/app_enums.dart';
import 'package:store_app/core/network/base_remote_data_source.dart';

import '../../../profile/data/models/user_model.dart';

abstract class UsersRemoteDataSource {
  Future<UserModel?> createUser({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String password,
    required String role,
    required String avatarUrl,
  });

  Future<List<UserModel>?> fetchUsers({
    String? search,
    Sorting? sorting,
    int? offset,
    int? limit,
  });

  Future<UserModel?> fetchUser({String? id});
}

@LazySingleton(as: UsersRemoteDataSource)
class UsersRemoteDataSourceImpl extends BaseRemoteDataSource
    implements UsersRemoteDataSource {
  UsersRemoteDataSourceImpl(this.dio);

  final Dio dio;

  @override
  Future<List<UserModel>?> fetchUsers({
    String? search,
    Sorting? sorting,
    int? offset,
    int? limit,
  }) async {
    return makeRequest<List<UserModel>?>(() async {
      var suffix = '';
      final Map<String, dynamic> data = {};
      if (search?.isNotEmpty == true) {
        suffix = '/search';
        data.addAll({'q': search});
      }
      if (sorting != null) {
        switch (sorting) {
          case Sorting.standard:
            break;
          case Sorting.ascending:
            data.addAll({'sortBy': 'firstName'});
            data.addAll({'order': 'asc'});
            break;
          case Sorting.descending:
            data.addAll({'sortBy': 'firstName'});
            data.addAll({'order': 'desc'});
            break;
        }
      }
      if (offset != null && limit != null) {
        data.addAll({'skip': offset, 'limit': limit});
      }
      final response = await dio.get(
        'users/$suffix',
        queryParameters: data,

        /// to use separated tread for data parsing
        options: Options(responseType: ResponseType.plain),
      );
      if (response.data != null) {
        final users = await compute(userModelFromList, response.data as String);
        return users;
      }
      return null;
    });
  }

  @override
  Future<UserModel?> fetchUser({String? id}) async {
    return makeRequest<UserModel?>(() async {
      final response = await dio.get('users/$id');
      if (response.data != null) {
        return UserModel.fromJson(response.data);
      }
      return null;
    });
  }

  @override
  Future<UserModel?> createUser({
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String password,
    required String role,
    required String avatarUrl,
  }) async {
    return makeRequest<UserModel?>(() async {
      final response = await dio.post(
        'users/add',
        data: {
          'firstname': firstName,
          'lastname': lastName,
          'username': username,
          'email': email,
          'password': password,
          'role': role,
          'image': avatarUrl,
        },
        options: Options(extra: {'skipAuth': true}),
      );
      if (response.data != null) {
        return UserModel.fromJson(response.data);
      }
      return null;
    });
  }
}
