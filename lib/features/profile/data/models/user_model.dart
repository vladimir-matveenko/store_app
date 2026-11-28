import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../app/constants/app_enums.dart';
import '../../../../app/utils/utils.dart';
import '../../domain/entity/user_entity.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    required int id,
    required String firstName,
    required String lastName,
    required String username,
    required String email,
    required String password,
    required UserRole role,
    String? image,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

extension UserModelExt on UserModel {
  UserEntity toEntity() => UserEntity(
    id: id,
    firstName: firstName,
    lastName: lastName,
    username: username,
    email: email,
    password: password,
    role: role,
    image: image ?? '',
  );
}

List<UserModel> userModelFromList(String body) {
  final decoded = (jsonDecode(body)['users']) as List<dynamic>;
  return AppUtils.parseList<UserModel>(decoded, UserModel.fromJson);
}
