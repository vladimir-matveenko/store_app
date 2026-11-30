// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CartEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CartEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CartEvent()';
}


}

/// @nodoc
class $CartEventCopyWith<$Res>  {
$CartEventCopyWith(CartEvent _, $Res Function(CartEvent) __);
}


/// Adds pattern-matching-related methods to [CartEvent].
extension CartEventPatterns on CartEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CartFetched value)?  cartFetched,TResult Function( CartUpdated value)?  cartUpdated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CartFetched() when cartFetched != null:
return cartFetched(_that);case CartUpdated() when cartUpdated != null:
return cartUpdated(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CartFetched value)  cartFetched,required TResult Function( CartUpdated value)  cartUpdated,}){
final _that = this;
switch (_that) {
case CartFetched():
return cartFetched(_that);case CartUpdated():
return cartUpdated(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CartFetched value)?  cartFetched,TResult? Function( CartUpdated value)?  cartUpdated,}){
final _that = this;
switch (_that) {
case CartFetched() when cartFetched != null:
return cartFetched(_that);case CartUpdated() when cartUpdated != null:
return cartUpdated(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  cartFetched,TResult Function( int cartId,  List<ProductInCartEntity> products)?  cartUpdated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CartFetched() when cartFetched != null:
return cartFetched();case CartUpdated() when cartUpdated != null:
return cartUpdated(_that.cartId,_that.products);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  cartFetched,required TResult Function( int cartId,  List<ProductInCartEntity> products)  cartUpdated,}) {final _that = this;
switch (_that) {
case CartFetched():
return cartFetched();case CartUpdated():
return cartUpdated(_that.cartId,_that.products);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  cartFetched,TResult? Function( int cartId,  List<ProductInCartEntity> products)?  cartUpdated,}) {final _that = this;
switch (_that) {
case CartFetched() when cartFetched != null:
return cartFetched();case CartUpdated() when cartUpdated != null:
return cartUpdated(_that.cartId,_that.products);case _:
  return null;

}
}

}

/// @nodoc


class CartFetched implements CartEvent {
  const CartFetched();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CartFetched);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CartEvent.cartFetched()';
}


}

/// @nodoc
class $CartFetchedCopyWith<$Res> implements $CartEventCopyWith<$Res> {
$CartFetchedCopyWith(CartFetched _, $Res Function(CartFetched) __);
}
/// @nodoc
class _$CartFetchedCopyWithImpl<$Res>
    implements $CartFetchedCopyWith<$Res> {
  _$CartFetchedCopyWithImpl(this._self, this._then);

  final CartFetched _self;
  final $Res Function(CartFetched) _then;




}

/// @nodoc


class CartUpdated implements CartEvent {
  const CartUpdated({required this.cartId, required  List<ProductInCartEntity> products}): _products = products;
  

 final  int cartId;
 final  List<ProductInCartEntity> _products;
 List<ProductInCartEntity> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}


/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartUpdatedCopyWith<CartUpdated> get copyWith => _$CartUpdatedCopyWithImpl<CartUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CartUpdated&&(identical(other.cartId, cartId) || other.cartId == cartId)&&const DeepCollectionEquality().equals(other.products, _products));
}


@override
int get hashCode {
    return Object.hash(runtimeType,cartId,const DeepCollectionEquality().hash(_products));
}

@override
String toString() {
    return 'CartEvent.cartUpdated(cartId: $cartId, products: $products)';
}


}

/// @nodoc
abstract mixin class $CartUpdatedCopyWith<$Res> implements $CartEventCopyWith<$Res> {
  factory $CartUpdatedCopyWith(CartUpdated value, $Res Function(CartUpdated) _then) = _$CartUpdatedCopyWithImpl;
@useResult
$Res call({
 int cartId, List<ProductInCartEntity> products
});




}
/// @nodoc
class _$CartUpdatedCopyWithImpl<$Res>
    implements $CartUpdatedCopyWith<$Res> {
  _$CartUpdatedCopyWithImpl(this._self, this._then);

  final CartUpdated _self;
  final $Res Function(CartUpdated) _then;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? cartId = null,Object? products = null,}) {
  return _then(CartUpdated(
cartId: null == cartId ? _self.cartId : cartId // ignore: cast_nullable_to_non_nullable
as int,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductInCartEntity>,
  ));
}


}

// dart format on
