import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_app/app/constants/app_enums.dart';

import '../../../profile/domain/entity/user_entity.dart';

part 'users_state.freezed.dart';

@freezed
abstract class UsersState with _$UsersState {
  const factory UsersState({
    @Default(false) bool isInitialized,
    @Default(false) bool isLoading,
    @Default(false) bool isUserLoading,

    /// pagination
    @Default(false) bool isShowUsersLoader,
    @Default(false) bool hasReachedMaxUsers,

    String? error,
    String? search,
    Sorting? sorting,
    @Default([]) List<UserEntity> users,
    UserEntity? user,
  }) = _UsersState;
}
