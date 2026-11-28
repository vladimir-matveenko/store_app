import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/app/utils/utils.dart';

import '../../domain/usecases/login_usecase.dart';
import 'login_event.dart';
import 'login_state.dart';

@injectable
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc(this._loginUseCase) : super(const LoginState()) {
    on<LoginEvent>((event, emit) async {
      await event.map(loginRequested: (e) => _onLoginRequested(e, emit));
    });
  }

  final LoginUseCase _loginUseCase;

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(status: LoginStatus.inProgress));

    final result = await _loginUseCase(
      LoginParams(username: event.username, password: event.password),
    );
    result.fold(
      (l) {
        final message = AppUtils.gerFailureMessage(l);
        emit(state.copyWith(error: message, status: LoginStatus.failure));
      },
      (r) {
        emit(state.copyWith(status: LoginStatus.success));
      },
    );
  }
}
