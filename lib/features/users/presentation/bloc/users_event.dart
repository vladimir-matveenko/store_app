import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_app/app/constants/app_enums.dart';

part 'users_event.freezed.dart';

@freezed
class UsersEvent with _$UsersEvent {
  const factory UsersEvent.usersFetched({bool? loadSilent}) = UsersFetched;

  const factory UsersEvent.nextUsersFetched() = NextUsersFetched;

  const factory UsersEvent.usersSortingChanged({Sorting? sorting}) =
      UsersSortingChanged;

  const factory UsersEvent.usersSearchStarted({String? search}) =
      UsersSearchStarted;

  const factory UsersEvent.userFetched(String id) = UserFetched;
}
