import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/features/users/presentation/bloc/users_event.dart';
import 'package:store_app/features/users/presentation/bloc/users_state.dart';

import '../../../../core/error/failure.dart';
import '../../../profile/domain/entity/user_entity.dart';
import '../../domain/usecases/fetch_user_usecase.dart';
import '../../domain/usecases/fetch_users_usecase.dart';

@lazySingleton
class UsersBloc extends Bloc<UsersEvent, UsersState> {
  UsersBloc(this._fetchUsersUseCase, this._fetchUserUseCase)
    : super(const UsersState()) {
    on<UsersEvent>((event, emit) async {
      await event.map(
        usersFetched: (e) => _onUsersFetched(e, emit),
        userFetched: (e) => _onUserFetched(e, emit),
        nextUsersFetched: (e) => _onNextUsersFetched(e, emit),
        usersSearchStarted: (e) => _onUsersSearchStarted(e, emit),
        usersSortingChanged: (e) => _onUsersSortingChanged(e, emit),
      );
    });
  }

  final FetchUsersUseCase _fetchUsersUseCase;
  final FetchUserUseCase _fetchUserUseCase;

  final int defaultLimit = 10;

  Future<void> _onUsersFetched(
    UsersFetched event,
    Emitter<UsersState> emit,
  ) async {
    emit(state.copyWith(isLoading: !(event.loadSilent ?? false)));

    final result = await _fetchUsersUseCase(
      FetchUsersParams(
        search: state.search,
        sorting: state.sorting,
        offset: 0,
        limit: defaultLimit,
      ),
    );

    result.fold(
      (l) {
        String message = 'errors.serverError'.tr();
        if (l is InvalidCredentialsFailure) {
          message = 'errors.wrongEmailOrPassword'.tr();
        } else if (l is UnknownFailure && l.message?.isNotEmpty == true) {
          message = l.message!;
        }
        emit(
          state.copyWith(error: message, isLoading: false, isInitialized: true),
        );
      },
      (r) {
        emit(state.copyWith(users: r, isLoading: false, isInitialized: true));
      },
    );
  }

  /// Load more users
  Future<void> _onNextUsersFetched(
    NextUsersFetched event,
    Emitter<UsersState> emit,
  ) async {
    if (state.isLoading) return;
    if (state.hasReachedMaxUsers) {
      emit(state.copyWith(isShowUsersLoader: false));
      return;
    }
    emit(state.copyWith(isShowUsersLoader: true));

    final result = await _fetchUsersUseCase(
      FetchUsersParams(
        search: state.search,
        sorting: state.sorting,
        offset: state.users.length,
        limit: defaultLimit,
      ),
    );

    result.fold(
      (l) {
        String message = 'errors.serverError'.tr();
        if (l is InvalidCredentialsFailure) {
          message = 'errors.wrongEmailOrPassword'.tr();
        } else if (l is UnknownFailure && l.message?.isNotEmpty == true) {
          message = l.message!;
        }
        emit(state.copyWith(error: message, isShowUsersLoader: false));
      },
      (r) {
        final isLastPage = r.length < defaultLimit;

        // remove duplicates
        final newUsers = r
            .where(
              (newUser) =>
                  !state.users.any((oldUser) => oldUser.id == newUser.id),
            )
            .toList();

        final users = <UserEntity>[...state.users, ...newUsers];
        emit(
          state.copyWith(
            users: users,
            isShowUsersLoader: false,
            hasReachedMaxUsers: isLastPage,
          ),
        );
      },
    );
  }

  /// Change users sorting
  Future<void> _onUsersSortingChanged(
    UsersSortingChanged event,
    Emitter<UsersState> emit,
  ) async {
    emit(state.copyWith(sorting: event.sorting));
    add(const UsersFetched(loadSilent: true));
  }

  /// Search products
  Future<void> _onUsersSearchStarted(
    UsersSearchStarted event,
    Emitter<UsersState> emit,
  ) async {
    emit(state.copyWith(search: event.search, hasReachedMaxUsers: false));
    add(const UsersFetched(loadSilent: true));
  }

  /// Single user
  Future<void> _onUserFetched(
    UserFetched event,
    Emitter<UsersState> emit,
  ) async {
    emit(state.copyWith(isUserLoading: true));

    final result = await _fetchUserUseCase(FetchUserParams(id: event.id));

    result.fold(
      (l) {
        String message = 'errors.serverError'.tr();
        if (l is InvalidCredentialsFailure) {
          message = 'errors.wrongEmailOrPassword'.tr();
        }
        emit(state.copyWith(error: message, isUserLoading: false));
      },
      (r) {
        emit(state.copyWith(user: r, isUserLoading: false));
      },
    );
  }
}
