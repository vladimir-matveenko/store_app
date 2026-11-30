import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:store_app/app/utils/utils.dart';
import 'package:store_app/features/cart/domain/usecases/fetch_cart_usecase.dart';
import 'package:store_app/features/cart/domain/usecases/update_cart_usecase.dart';
import 'package:store_app/features/cart/presentation/bloc/cart_event.dart';
import 'package:store_app/features/cart/presentation/bloc/cart_state.dart';
import 'package:store_app/features/profile/domain/repository/profile_repository.dart';

@lazySingleton
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc(
    this._fetchCartUseCase,
    this._updateCartUseCase,
    this._profileRepository,
  ) : super(const CartState()) {
    on<CartEvent>((event, emit) async {
      await event.map(
        cartFetched: (e) => _onCartFetched(e, emit),
        cartUpdated: (e) => _onCartUpdated(e, emit),
      );
    });
  }

  final FetchCartUseCase _fetchCartUseCase;
  final ProfileRepository _profileRepository;
  final UpdateCartUseCase _updateCartUseCase;

  Future<void> _onCartFetched(
    CartFetched event,
    Emitter<CartState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    final result = await _fetchCartUseCase(
      FetchCartParams(
        userId: _profileRepository.profile?.id ?? 0,
        offset: 0,
        limit: 1,
      ),
    );

    result.fold(
      (l) {
        final message = AppUtils.gerFailureMessage(l);
        emit(state.copyWith(error: message, isLoading: false));
      },
      (r) {
        if (r.isNotEmpty) {
          emit(state.copyWith(cart: r.first, isLoading: false));
        }
      },
    );
  }

  Future<void> _onCartUpdated(
    CartUpdated event,
    Emitter<CartState> emit,
  ) async {
    final result = await _updateCartUseCase(
      UpdateCartParams(cartId: event.cartId, products: event.products),
    );

    result.fold(
      (l) {
        final message = AppUtils.gerFailureMessage(l);
        emit(state.copyWith(error: message));
      },
      (r) {
        emit(state.copyWith(cart: r));
      },
    );
  }
}
