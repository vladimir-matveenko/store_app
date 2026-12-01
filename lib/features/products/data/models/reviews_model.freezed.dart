// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reviews_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReviewsModel {

 int? get rating; String? get comment; DateTime? get date; String? get reviewerName; String? get reviewerEmail;
/// Create a copy of ReviewsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewsModelCopyWith<ReviewsModel> get copyWith => _$ReviewsModelCopyWithImpl<ReviewsModel>(this as ReviewsModel, _$identity);

  /// Serializes this ReviewsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReviewsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewsModel&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.comment, _this.comment) || other.comment == _this.comment)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.reviewerName, _this.reviewerName) || other.reviewerName == _this.reviewerName)&&(identical(other.reviewerEmail, _this.reviewerEmail) || other.reviewerEmail == _this.reviewerEmail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReviewsModel;
  return Object.hash(runtimeType,_this.rating,_this.comment,_this.date,_this.reviewerName,_this.reviewerEmail);
}

@override
String toString() {
  final _this = this as ReviewsModel;
  return 'ReviewsModel(rating: ${_this.rating}, comment: ${_this.comment}, date: ${_this.date}, reviewerName: ${_this.reviewerName}, reviewerEmail: ${_this.reviewerEmail})';
}


}

/// @nodoc
abstract mixin class $ReviewsModelCopyWith<$Res>  {
  factory $ReviewsModelCopyWith(ReviewsModel value, $Res Function(ReviewsModel) _then) = _$ReviewsModelCopyWithImpl;
@useResult
$Res call({
 int? rating, String? comment, DateTime? date, String? reviewerName, String? reviewerEmail
});




}
/// @nodoc
class _$ReviewsModelCopyWithImpl<$Res>
    implements $ReviewsModelCopyWith<$Res> {
  _$ReviewsModelCopyWithImpl(this._self, this._then);

  final ReviewsModel _self;
  final $Res Function(ReviewsModel) _then;

/// Create a copy of ReviewsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rating = freezed,Object? comment = freezed,Object? date = freezed,Object? reviewerName = freezed,Object? reviewerEmail = freezed,}) {
  return _then(ReviewsModel(
rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,reviewerName: freezed == reviewerName ? _self.reviewerName : reviewerName // ignore: cast_nullable_to_non_nullable
as String?,reviewerEmail: freezed == reviewerEmail ? _self.reviewerEmail : reviewerEmail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewsModel].
extension ReviewsModelPatterns on ReviewsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewsModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewsModel value)  $default,){
final _that = this;
switch (_that) {
case _ReviewsModel():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewsModel value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewsModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? rating,  String? comment,  DateTime? date,  String? reviewerName,  String? reviewerEmail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewsModel() when $default != null:
return $default(_that.rating,_that.comment,_that.date,_that.reviewerName,_that.reviewerEmail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? rating,  String? comment,  DateTime? date,  String? reviewerName,  String? reviewerEmail)  $default,) {final _that = this;
switch (_that) {
case _ReviewsModel():
return $default(_that.rating,_that.comment,_that.date,_that.reviewerName,_that.reviewerEmail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? rating,  String? comment,  DateTime? date,  String? reviewerName,  String? reviewerEmail)?  $default,) {final _that = this;
switch (_that) {
case _ReviewsModel() when $default != null:
return $default(_that.rating,_that.comment,_that.date,_that.reviewerName,_that.reviewerEmail);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReviewsModel implements ReviewsModel {
  const _ReviewsModel({this.rating, this.comment, this.date, this.reviewerName, this.reviewerEmail});
  factory _ReviewsModel.fromJson(Map<String, dynamic> json) => _$ReviewsModelFromJson(json);

@override final  int? rating;
@override final  String? comment;
@override final  DateTime? date;
@override final  String? reviewerName;
@override final  String? reviewerEmail;

/// Create a copy of ReviewsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewsModelCopyWith<_ReviewsModel> get copyWith => __$ReviewsModelCopyWithImpl<_ReviewsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReviewsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewsModel&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.comment, comment) || other.comment == comment)&&(identical(other.date, date) || other.date == date)&&(identical(other.reviewerName, reviewerName) || other.reviewerName == reviewerName)&&(identical(other.reviewerEmail, reviewerEmail) || other.reviewerEmail == reviewerEmail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,rating,comment,date,reviewerName,reviewerEmail);
}

@override
String toString() {
    return 'ReviewsModel(rating: $rating, comment: $comment, date: $date, reviewerName: $reviewerName, reviewerEmail: $reviewerEmail)';
}


}

/// @nodoc
abstract mixin class _$ReviewsModelCopyWith<$Res> implements $ReviewsModelCopyWith<$Res> {
  factory _$ReviewsModelCopyWith(_ReviewsModel value, $Res Function(_ReviewsModel) _then) = __$ReviewsModelCopyWithImpl;
@override @useResult
$Res call({
 int? rating, String? comment, DateTime? date, String? reviewerName, String? reviewerEmail
});




}
/// @nodoc
class __$ReviewsModelCopyWithImpl<$Res>
    implements _$ReviewsModelCopyWith<$Res> {
  __$ReviewsModelCopyWithImpl(this._self, this._then);

  final _ReviewsModel _self;
  final $Res Function(_ReviewsModel) _then;

/// Create a copy of ReviewsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rating = freezed,Object? comment = freezed,Object? date = freezed,Object? reviewerName = freezed,Object? reviewerEmail = freezed,}) {
  return _then(_ReviewsModel(
rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,reviewerName: freezed == reviewerName ? _self.reviewerName : reviewerName // ignore: cast_nullable_to_non_nullable
as String?,reviewerEmail: freezed == reviewerEmail ? _self.reviewerEmail : reviewerEmail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
