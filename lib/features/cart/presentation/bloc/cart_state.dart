import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_app/app/constants/app_enums.dart';
import 'package:store_app/features/cart/domain/entity/cart_entity.dart';

part 'cart_state.freezed.dart';

@freezed
abstract class CartState with _$CartState {
  const factory CartState({
    @Default(false) bool isLoading,
    @Default(false) bool updatedSuccessful,
    String? error,
    CartEntity? cart,
  }) = _CartState;
}
